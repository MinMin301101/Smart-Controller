/**
* @file       modbus_rtu.c
* @version    1.0.0
* @date       2025-08-11
* @author     MinhLCN
* @brief      
*/

/* Includes ----------------------------------------------------------- */
#include "modbus_rtu.h"
#include "modbus_defs.h"
#include "tmr2.h"

/* Private defines ---------------------------------------------------- */
/* Private macros ----------------------------------------------------- */
/* Private enumerate/structure ---------------------------------------- */
/* Private function prototypes ---------------------------------------- */
static void Modbus_TxISRWrapper_UART(void);
static void Modbus_RxISRWrapper_UART(void);
static uint16_t Modbus_CRC16(uint8_t *buf, uint8_t len);
static uint16_t Modbus_GetFrameLength(uint8_t *buf, uint16_t received_len);
static ModbusStatus_t Modbus_SendFrame(ModbusRTU *ctx, uint8_t *frame, uint8_t length, uint16_t timeout);
static ModbusStatus_t Wait_RX_Complete(ModbusRTU *ctx, uint16_t timeout);
static ModbusStatus_t Modbus_ParseResponse(ModbusRTU *ctx, uint8_t *buffer, uint8_t len, void *out_data, uint16_t *quantity);
static uint8_t Modbus_BuildRequest( uint8_t *frame, uint8_t slave_id, uint8_t function,
                                    uint16_t address, uint16_t quantity, const uint8_t *data);
static ModbusStatus_t Modbus_ExchangeReadBits(  ModbusRTU *ctx, uint8_t slaveID, uint8_t function,
                                                uint16_t addr, uint16_t quantity, uint8_t *pData, uint16_t *quantityActual);
static ModbusStatus_t Modbus_ExchangeReadWords( ModbusRTU *ctx, uint8_t slaveID, uint8_t function,
                                                uint16_t addr, uint16_t quantity, uint16_t *pData, uint16_t *quantityActual);
static ModbusStatus_t Modbus_ExchangeWrite( ModbusRTU *ctx, uint8_t slaveID, uint8_t function, uint16_t addr,
                                            uint16_t quantity, const uint8_t *pWriteData, uint16_t *quantityActual, void *out_data);

/* Private variables -------------------------------------------------- */

// =======================
// Modbus context & buffers
// =======================
// TX/RX buffers for Modbus channel 1
static ModbusRTU modbus_ctx;                ///< Modbus context storage
static uint8_t modbus_tx_buf[64];           ///< TX buffer
static uint8_t modbus_rx_buf[64];           ///< RX buffer

// =======================
// UART interface for Modbus
// =======================
// UART1 hardware interface mapping to MCC generated functions
static const ModbusUartInterface uart1_if = {
    .IsTxReady = UART1_IsTxReady,                         ///< Check if TX is ready (MCC generated)
    .WriteByte = UART1_Write,                             ///< Write a byte (MCC generated)
    .IsRxReady = UART1_IsRxReady,                         ///< Check if RX is ready (MCC generated)
    .ReadByte = UART1_Read,                               ///< Read a byte (MCC generated)
    .SetRxInterruptHandler = UART1_SetRxInterruptHandler, ///< Set RX ISR (MCC generated)
    .SetTxInterruptHandler = UART1_SetTxInterruptHandler  ///< Set TX ISR (MCC generated)
};

/** 
 * @brief Modbus hardware configurations
 */
static const ModbusHwConfig modbus_hw_cfg = {
        &modbus_ctx,                ///< Pointer to context for UART1
        &uart1_if,                  ///< UART1 interface
        modbus_tx_buf,              ///< TX buffer
        modbus_rx_buf,              ///< RX buffer
        Modbus_RxISRWrapper_UART,   ///< RX ISR wrapper
        Modbus_TxISRWrapper_UART    ///< TX ISR wrapper
};

/* Public variables --------------------------------------------------- */
/* Private function definitions --------------------------------------- */

/**
 * @brief UART TX interrupt wrapper for Modbus.
 *
 * This ISR wrapper redirects the UART TX interrupt
 * to the Modbus transmit handler with the correct context.
 */
static void Modbus_TxISRWrapper_UART(void) 
{ 
    Modbus_TxHandler(modbus_hw_cfg.ctx); 
}

/**
 * @brief UART RX interrupt wrapper for Modbus.
 *
 * This ISR wrapper redirects the UART RX interrupt
 * to the Modbus receive handler with the correct context.
 */
static void Modbus_RxISRWrapper_UART(void) 
{ 
    Modbus_RxHandler(modbus_hw_cfg.ctx); 
}

/**
 * @brief Compute CRC16 checksum for a Modbus frame.
 *
 * @param buf   Pointer to buffer containing frame data
 * @param len   Length of the buffer in bytes
 *
 * @return 16-bit CRC value
 */
static uint16_t Modbus_CRC16(uint8_t *buf, uint8_t len)
{
    uint16_t crc = 0xFFFF;
    uint8_t pos;
    uint8_t i;

    for (pos = 0; pos < len; pos++) {
        crc ^= (uint16_t)buf[pos];
        for (i = 0; i < 8; i++) {
            if (crc & 0x0001) {
                crc >>= 1;
                crc ^= 0xA001;
            } else {
                crc >>= 1;
            }
        }
    }

    return crc;
}

/**
 * @brief Determine the full expected length of a Modbus RTU frame.
 *
 * This function inspects the received buffer to decide how many bytes 
 * a complete Modbus frame should have, based on the function code and 
 * the content of the PDU.
 *
 * @param buf           Pointer to received Modbus frame buffer
 * @param received_len  Number of bytes currently received
 *
 * @return 
 * - 0 if not enough data is available or function code is unsupported
 * - Expected frame length (in bytes) if valid
 *
 * @note 
 * This function helps the receiver decide whether it has already 
 * received a complete Modbus RTU frame before processing.
 */
static uint16_t Modbus_GetFrameLength(uint8_t *buf, uint16_t received_len)
{
    if (received_len < MODBUS_MINLEN_FUNC_CODE)
        return 0; // Not enough to read Function Code

    uint8_t function_code = buf[MODBUS_POS_FUNCTION_CODE];

    switch (function_code)
    {
        case MODBUS_FC_READ_COILS:              /* Unsupported */
        case MODBUS_FC_READ_DISCRETE_INPUTS:    /* Unsupported */
            /* TBD */
            break;

        case MODBUS_FC_READ_HOLDING_REGS:
        case MODBUS_FC_READ_INPUT_REGS:
            if (received_len < MODBUS_MINLEN_BYTE_COUNT)
                return 0;
            return MODBUS_LEN_READ_REGS(buf[MODBUS_POS_BYTE_COUNT]);

        case MODBUS_FC_WRITE_SINGLE_COIL:       /* Unsupported */
            /* TBD */
            break;

        case MODBUS_FC_WRITE_SINGLE_REG:
            return MODBUS_LEN_WRITE_SINGLE();

        case MODBUS_FC_WRITE_MULTIPLE_COILS:    /* Unsupported */
            /* TBD */
            break;

        case MODBUS_FC_WRITE_MULTIPLE_REGS:
            return MODBUS_LEN_WRITE_MULTIPLE();

        default:
            break; // Unsupported
    }
    return 0;
}

/**
 * @brief Build a Modbus RTU request frame.
 *
 * This function builds request frames for standard Modbus function codes:
 * - FC 0x01 (Read Coils)
 * - FC 0x02 (Read Discrete Inputs)
 * - FC 0x03 (Read Holding Registers)
 * - FC 0x04 (Read Input Registers)
 * - FC 0x05 (Write Single Coil)
 * - FC 0x06 (Write Single Register)
 * - FC 0x0F (Write Multiple Coils)
 * - FC 0x10 (Write Multiple Registers)
 *
 * @param frame     Output buffer to store the request frame
 * @param slave_id  Modbus slave address (1..247)
 * @param function  Modbus function code
 * @param address   Starting register/coil address
 * @param quantity  Number of items (coils or registers)
 * @param data      Pointer to data (used in write operations, NULL otherwise)
 * @return Length of the generated frame in bytes
 */
static uint8_t Modbus_BuildRequest(uint8_t *frame, uint8_t slave_id, uint8_t function, uint16_t address, uint16_t quantity, const uint8_t *data)
{
    uint8_t byteCount;
    uint16_t crc;
    uint8_t i;

    frame[MODBUS_REQ_SLAVE_ID] = slave_id;
    frame[MODBUS_REQ_FUNCTION] = function;
    frame[MODBUS_REQ_ADDR_HI]  = (uint8_t)(address >> 8U);
    frame[MODBUS_REQ_ADDR_LO]  = (uint8_t)(address & 0xFF);

    switch (function)
    {
    /* ==== Read Functions (0x01,0x02,0x03,0x04) ==== */
    case MODBUS_FC_READ_COILS:
    case MODBUS_FC_READ_DISCRETE_INPUTS:
    case MODBUS_FC_READ_HOLDING_REGS:
    case MODBUS_FC_READ_INPUT_REGS:
        frame[MODBUS_REQ_COUNT_HI]  = (uint8_t)(quantity >> 8U);
        frame[MODBUS_REQ_COUNT_LO]  = (uint8_t)(quantity & 0xFF);
        crc = Modbus_CRC16(frame, MODBUS_REQ_CRC_LO);
        frame[MODBUS_REQ_CRC_LO]    = (uint8_t)(crc & 0xFF);
        frame[MODBUS_REQ_CRC_HI]    = (uint8_t)(crc >> 8U);;
        return MODBUS_REQ_FRAME_LEN;

    /* ==== Write Single Coil (0x05) ==== */
    case MODBUS_FC_WRITE_SINGLE_COIL:
        frame[MODBUS_REQ_COUNT_HI]  = *(data + 1U);
        frame[MODBUS_REQ_COUNT_LO]  = *data;
        crc = Modbus_CRC16(frame, MODBUS_REQ_CRC_LO);
        frame[MODBUS_REQ_CRC_LO]    = (uint8_t)(crc & 0xFF);
        frame[MODBUS_REQ_CRC_HI]    = (uint8_t)(crc >> 8U);
        return MODBUS_REQ_FRAME_LEN;

    /* ==== Write Single Register (0x06) ==== */
    case MODBUS_FC_WRITE_SINGLE_REG:
        frame[MODBUS_REQ_VALUE_HI]  = *(data + 1U);
        frame[MODBUS_REQ_VALUE_LO]  = *data;
        crc = Modbus_CRC16(frame, MODBUS_REQ_CRC_LO);
        frame[MODBUS_REQ_CRC_LO]    = (uint8_t)(crc & 0xFF);
        frame[MODBUS_REQ_CRC_HI]    = (uint8_t)(crc >> 8U);
        return MODBUS_REQ_FRAME_LEN;
    
    /* ==== Write Multiple Coils / Registers (0x0F, 0x10) ==== */
    case MODBUS_FC_WRITE_MULTIPLE_COILS:
    case MODBUS_FC_WRITE_MULTIPLE_REGS:
        frame[MODBUS_REQ_COUNT_HI] = (uint8_t)(quantity >> 8U);
        frame[MODBUS_REQ_COUNT_LO] = (uint8_t)(quantity & 0xFF);

        /* Calculate ByteCount */
        if (function == MODBUS_FC_WRITE_MULTIPLE_COILS) {
            byteCount = (uint8_t)((quantity + 7U) / 8U);
        } else {
            byteCount = (uint8_t)(quantity * 2U);
        }

        frame[MODBUS_REQ_BYTECOUNT] = byteCount;
        for (i = 0; i < byteCount; i++) {
            frame[MODBUS_REQ_WRITE_MULTIPLE_VALUE_HI + i] = *(data + i);
        }

        crc = Modbus_CRC16(frame, MODBUS_REQ_WRITE_MULTIPLE_VALUE_HI + byteCount);
        frame[MODBUS_REQ_WRITE_MULTIPLE_VALUE_HI + byteCount] = (uint8_t)(crc & 0xFF);
        frame[MODBUS_REQ_WRITE_MULTIPLE_VALUE_LO + byteCount] = (uint8_t)(crc >> 8U);
        return MODBUS_REQ_WRITE_MULTIPLE_FRAME_LEN(byteCount);

    default:
        return 0U; /* Unsupported */
    }
}

/**
 * @brief Send a Modbus RTU frame.
 * 
 * @param ctx     Pointer to ModbusRTU context
 * @param frame   Pointer to frame buffer
 * @param length  Frame length in bytes
 * @param timeout Maximum time to wait for TX completion
 * @return true on success, false on timeout or error
 */
static ModbusStatus_t Modbus_SendFrame(ModbusRTU *ctx, uint8_t *frame, uint8_t length, uint16_t timeout)
{
    ModbusStatus_t result = MODBUS_OK;
    uint16_t startTime;
    uint16_t elapsed;
    uint8_t i;

    // Send each byte
    for (i = 0; i < length; i++) {
        while (!ctx->iface.IsTxReady());
        ctx->iface.WriteByte(frame[i]);
    }

    startTime = millis();
    // Wait until TX is complete
    while (ctx->tx_flag != TRUE)
    {
        elapsed = millis() - startTime;
        if (elapsed >= timeout)
        {
            result = MODBUS_ERR_BUSY;
            break;
        }
    }

    ctx->tx_flag = FALSE;

    return result;
}

/**
 * @brief Wait for Modbus RTU receive (RX) completion with timeout.
 *
 * This function continuously checks the Modbus RTU context flag @ref ModbusRTU::rx_flag
 * until it is set to TRUE (indicating that a frame reception is complete) or the specified 
 * timeout period has elapsed.
 *
 * @param[in]  ctx      Pointer to Modbus RTU context structure.
 * @param[in]  timeout  Timeout in milliseconds to wait for RX completion.
 *
 * @return MODBUS_OK if RX completed successfully before timeout,
 *         MODBUS_ERR_TIMEOUT if waiting exceeded the specified timeout.
 *
 * @note This function uses a busy-wait loop with @ref millis().
 */
static ModbusStatus_t Wait_RX_Complete(ModbusRTU *ctx, uint16_t timeout)
{
    ModbusStatus_t result = MODBUS_OK;
    uint16_t startTime;
    uint16_t elapsed;

    startTime = millis();
    // Wait until RX is complete
    while (ctx->rx_flag != TRUE)
    {
        elapsed = millis() - startTime;
        if (elapsed >= timeout)
        {
            result = MODBUS_ERR_TIMEOUT;
            break;
        }
    }

    ctx->rx_flag = FALSE;

    return result;
}

/**
 * @brief Parse a Modbus RTU response frame (supporting both word- and bit-based functions).
 * 
 * @param ctx       Pointer to Modbus RTU context (for accessing rx buffer).
 * @param buffer    Pointer to received frame buffer.
 * @param len       Length of the received frame.
 * @param out_data  Pointer to output buffer:
 *                  - For word-based (FC 0x03, 0x04, 0x06, 0x10): uint16_t* for register values.
 *                  - For bit-based (FC 0x01, 0x02): uint8_t* for packed bit data.
 * @param quantity  Pointer to store number of registers (words) or number of bytes (bits).
 * @return          MODBUS_OK if parsing is successful, otherwise error code.
 */
static ModbusStatus_t Modbus_ParseResponse(ModbusRTU *ctx, uint8_t *buffer, uint8_t len, void *out_data, uint16_t *quantity)
{
    uint16_t crc_calc;
    uint16_t crc_recv;
    uint8_t function_code;
    uint8_t byte_count;
    uint16_t words;
    uint8_t i;

    /* Frame too short to be valid → return immediately */
    if (len < (MODBUS_MIN_FRAME_LEN - MODBUS_CRC_LEN)) {
        return MODBUS_ERR_INVALID;
    }

    /* ==== 1. CRC check ==== */
    crc_calc = Modbus_CRC16(buffer, len - MODBUS_CRC_LEN);
    crc_recv = buffer[len - MODBUS_CRC_LEN] | (buffer[len - 1U] << 8U);
    if (crc_calc != crc_recv) {
        return MODBUS_ERR_CRC;
    }

    /* ==== 2. Parse based on function code ==== */
    function_code = buffer[MODBUS_POS_FUNCTION_CODE];

    switch (function_code) {
        case MODBUS_FC_READ_COILS:              /* Unsupported */
        case MODBUS_FC_READ_DISCRETE_INPUTS:    /* Unsupported */
            /* Response format: [Slave ID][Func][ByteCount][Data...][CRC] */
            byte_count = buffer[MODBUS_POS_BYTE_COUNT];
            if (len == MODBUS_LEN_READ_BITS(byte_count)) {
                memcpy((uint8_t*)out_data, &buffer[MODBUS_POS_BYTE_HI], byte_count);
                *quantity = byte_count;
            } else {
                return MODBUS_ERR_INVALID;
            }
            break;

        case MODBUS_FC_READ_HOLDING_REGS:
        case MODBUS_FC_READ_INPUT_REGS:
            /* Response format: [Slave ID][Func][ByteCount][Data...][CRC] */
            byte_count = buffer[MODBUS_POS_BYTE_COUNT];
            words = byte_count / 2U;

            if (len == MODBUS_LEN_READ_REGS(byte_count)) {
                for (i = 0U; i < words; i++) {
                    ((uint16_t*)out_data)[i] =
                        ((uint16_t)buffer[MODBUS_POS_BYTE_HI + MODBUS_EACH_DATA_LEN*i] << 8U) |
                                   buffer[MODBUS_POS_BYTE_LO + MODBUS_EACH_DATA_LEN*i];
                }
                *quantity = words;
            } else {
                return MODBUS_ERR_INVALID;
            }
            break;

        case MODBUS_FC_WRITE_SINGLE_COIL: /* Unsupported */
            /* TBD */
            break;

        case MODBUS_FC_WRITE_SINGLE_REG:
            /* Response format: [Slave ID][Func][AddrHi][AddrLo][ValueHi][ValueLo][CRC] */
            if (len == MODBUS_LEN_WRITE_SINGLE()) {
                ((uint16_t*)out_data)[0] = (buffer[MODBUS_BYTE_VALUE_HI] << 8U) |
                                            buffer[MODBUS_BYTE_VALUE_LO];
                *quantity = 1U;
            } else {
                return MODBUS_ERR_INVALID;
            }
            break;

        case MODBUS_FC_WRITE_MULTIPLE_COILS: /* Unsupported */
            /* TBD */
            break;

        case MODBUS_FC_WRITE_MULTIPLE_REGS:
            /* Response format: [Slave ID][Func][AddrHi][AddrLo][QtyHi][QtyLo][CRC] */
            if (len == MODBUS_LEN_WRITE_MULTIPLE()) {
                *quantity = (buffer[MODBUS_BYTE_QTY_HI] << 8U) |
                             buffer[MODBUS_BYTE_QTY_LO];
            } else {
                return MODBUS_ERR_INVALID;
            }
            break;

        default:
            /* Unsupported function code */
            return MODBUS_ERR_ILLEGAL_FUN;
            break;
    }

    return MODBUS_OK;
}

/**
 * @brief   Perform a Modbus read request for bit-based functions (0x01, 0x02).
 *
 * This is an internal helper function that handles reading coils or discrete inputs
 * from a Modbus slave device. It builds the request frame, sends it, waits for
 * the response, validates it, and copies the received bit data into the user buffer.
 *
 * @param[in]   ctx       Pointer to Modbus RTU context.
 * @param[in]   slaveID   Modbus slave address (1–247).
 * @param[in]   function  Function code:
 *                        - 0x01 = Read Coils
 *                        - 0x02 = Read Discrete Inputs
 * @param[in]   addr      Starting coil/input address.
 * @param[in]   quantity  Number of bits to read (1–2000).
 * @param[out]  pData     Pointer to buffer for storing received coil/input values (packed in bytes).
 *
 * @return  MODBUS_OK on success, or an error code of type ModbusStatus_t:
 *          - MODBUS_ERR_INVALID     : Invalid input parameters.
 *          - MODBUS_ERR_ILLEGAL_FUN : Unsupported function code.
 *          - MODBUS_ERR_BUSY        : Mutex could not be taken.
 *          - MODBUS_ERR_TIMEOUT     : No response from slave.
 *          - MODBUS_ERR_CRC         : CRC check failed.
 *          - Others as returned by Modbus_SendFrame().
 *
 * @note    This function is static and intended for internal use only.
 */
static ModbusStatus_t Modbus_ExchangeReadBits(  ModbusRTU *ctx, uint8_t slaveID, uint8_t function,
                                                uint16_t addr, uint16_t quantity, uint8_t *pData, uint16_t *quantityActual)
{
    ModbusStatus_t result;
    uint8_t  frame[MODBUS_MAX_FRAME];
    uint8_t  len;

    /* === Input validation === */
    if ((ctx == NULL) || (pData == NULL)) {
        return MODBUS_ERR_INVALID;
    }
    if ((slaveID < 1U) || (slaveID > 247U)) {
        return MODBUS_ERR_INVALID;
    }
    if (!((function == MODBUS_FC_READ_COILS) || (function == MODBUS_FC_READ_DISCRETE_INPUTS))) {
        return MODBUS_ERR_ILLEGAL_FUN;
    }
    if ((quantity < 1U) || (quantity > 2000U)) {
        return MODBUS_ERR_INVALID;
    }

    /* === Build request === */
    len = Modbus_BuildRequest(frame, slaveID, function, addr, quantity, NULL);
    if (len == 0U)
    {
        return MODBUS_ERR_ILLEGAL_FUN;
    }

    /* === Send frame === */
    result = Modbus_SendFrame(ctx, frame, len, TIME_OUT);
    if (result != MODBUS_OK) {
        return result;
    }

    /* === Wait for response === */
    result = Wait_RX_Complete(ctx, TIME_OUT);
    if (result != MODBUS_OK) {
        return result;
    }

    /* === Parse response === */
    result = Modbus_ParseResponse(ctx, ctx->rx_buffer, ctx->rx_index, pData, quantityActual);
    if (result != MODBUS_OK) {
        return result;
    }

    return result;
}

/**
 * @brief   Perform a Modbus read request for word-based functions (0x03, 0x04).
 *
 * This is an internal helper function that handles reading registers
 * from a Modbus slave (Holding Registers or Input Registers).
 * It builds the request frame, sends it, waits for the response,
 * and parses the received data.
 *
 * @param[in]   ctx         Pointer to Modbus RTU context.
 * @param[in]   slaveID     Modbus slave address (1–247).
 * @param[in]   function    Function code (0x03 = Read Holding Registers,
 *                          0x04 = Read Input Registers).
 * @param[in]   addr        Starting register address.
 * @param[in]   quantity    Number of registers to read (1–125).
 * @param[out]  pData       Pointer to buffer for storing received register values.
 * @param[out]  quantityActual   Pointer to variable receiving the actual number of registers read.
 *
 * @return  MODBUS_OK on success, or an error code of type ModbusStatus_t:
 *          - MODBUS_ERR_INVALID    : Invalid input parameters.
 *          - MODBUS_ERR_ILLEGAL_FUN: Unsupported function code.
 *          - MODBUS_ERR_BUSY       : Mutex could not be taken.
 *          - MODBUS_ERR_TIMEOUT    : No response from slave.
 *          - Others as returned by Modbus_SendFrame() or Modbus_ParseResponse().
 *
 * @note    This function is static and intended for internal use only.
 */
static ModbusStatus_t Modbus_ExchangeReadWords( ModbusRTU *ctx, uint8_t slaveID, uint8_t function,
                                                uint16_t addr, uint16_t quantity, uint16_t *pData, uint16_t *quantityActual)
{
    ModbusStatus_t result;
    uint8_t  frame[MODBUS_MAX_FRAME];
    uint8_t  len;

    /* === Input validation === */
    if ((ctx == NULL) || (pData == NULL) || (quantityActual == NULL)) {
        return MODBUS_ERR_INVALID;
    }
    if ((slaveID < 1U) || (slaveID > 247U)) {
        return MODBUS_ERR_INVALID;
    }
    if (!((function == MODBUS_FC_READ_HOLDING_REGS) || (function == MODBUS_FC_READ_INPUT_REGS))) {
        return MODBUS_ERR_ILLEGAL_FUN;
    }
    if ((quantity < 1U) || (quantity > 125U)) {
        return MODBUS_ERR_INVALID;
    }

    /* === Build request === */
    len = Modbus_BuildRequest(frame, slaveID, function, addr, quantity, NULL);
    if (len == 0U)
    {
        return MODBUS_ERR_ILLEGAL_FUN;
    }

    /* === Send frame === */
    result = Modbus_SendFrame(ctx, frame, len, TIME_OUT);
    if (result != MODBUS_OK) {
        return result;
    }

    /* === Wait for response === */
    result = Wait_RX_Complete(ctx, TIME_OUT);
    if (result != MODBUS_OK) {
        return result;
    }
    /* === Parse response === */
    result = Modbus_ParseResponse(ctx, ctx->rx_buffer, ctx->rx_index, pData, quantityActual);
    if (result != MODBUS_OK) {
        return result;
    }

    return result;
}

/**
 * @brief   Perform a Modbus write request (0x05, 0x06, 0x0F, 0x10).
 *
 * This is an internal helper function used to handle all Modbus
 * write operations (single/multiple coils and registers).
 * It builds the request frame, transmits it, waits for the response,
 * and parses the result.
 *
 * @param[in]  ctx         Pointer to Modbus RTU context.
 * @param[in]  slaveID     Modbus slave address.
 * @param[in]  function    Function code (0x05, 0x06, 0x0F, 0x10).
 * @param[in]  addr        Start address of coil/register.
 * @param[in]  quantity    Number of coils/registers (used for multiple write).
 * @param[in]  pWriteData  Pointer to data buffer to be written.
 * @param[out] quantityActual  Actual number of words written (used for 0x10).
 * @param[out] outData     Pointer to output data.
 *
 * @return  MODBUS_OK on success, or an error code of type ModbusStatus_t:
 *          - MODBUS_ERR_INVALID : Invalid input parameters.
 *          - MODBUS_ERR_BUSY    : Mutex could not be taken.
 *          - MODBUS_ERR_TIMEOUT : No response from slave.
 *          - Others as returned by Modbus_SendFrame() or Modbus_ParseResponse().
 *
 * @note    This function is static and intended for internal use only.
 */
static ModbusStatus_t Modbus_ExchangeWrite( ModbusRTU *ctx, uint8_t slaveID, uint8_t function, uint16_t addr,
                                            uint16_t quantity, const uint8_t *pWriteData, uint16_t *quantityActual, void *outData)
{
    ModbusStatus_t result;
    uint8_t  frame[MODBUS_MAX_FRAME];
    uint8_t  len;

    /* === Input validation === */
    if ((ctx == NULL) || (pWriteData == NULL)) {
        return MODBUS_ERR_INVALID;
    }
    if ((slaveID < 1U) || (slaveID > 247U)) {
        return MODBUS_ERR_INVALID;
    }
    if (!(   (function == MODBUS_FC_WRITE_SINGLE_COIL)    || (function == MODBUS_FC_WRITE_SINGLE_REG)
          || (function == MODBUS_FC_WRITE_MULTIPLE_COILS) || (function == MODBUS_FC_WRITE_MULTIPLE_REGS))) {
        return MODBUS_ERR_ILLEGAL_FUN;
    }
    if ((quantity < 1U) || (quantity > 125U)) {
        return MODBUS_ERR_INVALID;
    }

    /* === Build request frame === */
    len = Modbus_BuildRequest(frame, slaveID, function, addr, quantity, pWriteData);
    if (len == 0U)
    {
        return MODBUS_ERR_ILLEGAL_FUN;
    }

    /* === Send frame === */
    result = Modbus_SendFrame(ctx, frame, len, TIME_OUT);
    if (result != MODBUS_OK) {
        return result;
    }

    /* === Wait for response === */
    result = Wait_RX_Complete(ctx, TIME_OUT);
    if (result != MODBUS_OK) {
        return result;
    }

    /* === Parse response === */
    result = Modbus_ParseResponse(ctx, ctx->rx_buffer, ctx->rx_index, outData, quantityActual);
    if (result != MODBUS_OK) {
        return result;
    }

    return result;
}

/* Function definitions ----------------------------------------------- */

/**
 * @brief TX ISR handler function (should be called from the registered TX ISR).
 * 
 * @param ctx Pointer to the ModbusRTU context associated with the UART
 */
void Modbus_TxHandler(ModbusRTU *ctx)
{
    /* Flag is set to true when TX completes */
    ctx->tx_flag = TRUE;
}

/**
 * @brief RX ISR handler function (should be called from the registered RX ISR).
 * 
 * @param ctx Pointer to the ModbusRTU context associated with the UART
 */
void Modbus_RxHandler(ModbusRTU *ctx)
{
    uint8_t frame_length = 0U;

    if (ctx->iface.IsRxReady()) {
        ctx->rx_buffer[ctx->rx_index++] = ctx->iface.ReadByte();
    }

    frame_length = Modbus_GetFrameLength(ctx->rx_buffer, ctx->rx_index);

    if ((ctx->rx_index >= frame_length) && (frame_length != 0U)) { 
        /* Flag is set to true when RX completes */
        ctx->rx_flag = TRUE;
        ctx->rx_index = 0U;
    }
}

/**
 * @brief Initialize a Modbus RTU instance for a specified UART channel.
 */
void Modbus_Init(void)
{
    const ModbusHwConfig *cfg;

    // Select configuration (only UART1 for now)
    cfg = &modbus_hw_cfg;

    // ==== Initialize context ====
    cfg->ctx->iface        = *(cfg->uart_if);
    cfg->ctx->tx_buffer    = cfg->tx_buf;
    cfg->ctx->rx_buffer    = cfg->rx_buf;
    cfg->ctx->rx_index     = 0U;
    cfg->ctx->rx_flag      = FALSE;
    cfg->ctx->tx_flag      = FALSE;

    // ==== Register interrupt handlers ====
    cfg->uart_if->SetRxInterruptHandler(cfg->RxISRWrapper);
    cfg->uart_if->SetTxInterruptHandler(cfg->TxISRWrapper);
}

/**
 * @brief Read the status of coils (0x01).
 *
 * @param slaveID   Target slave device address.
 * @param address   Starting coil address.
 * @param quantity  Number of coils to read.
 * @param pData     Pointer to buffer for coil status (packed bits).
 *
 * @return Modbus status code.
 */
ModbusStatus_t Modbus_RTU_read_Coils(uint8_t slaveID, uint16_t address, uint16_t quantity, uint8_t *pData)
{
    ModbusStatus_t  status;
    uint16_t        quantityActual;

    status = Modbus_ExchangeReadBits(   modbus_hw_cfg.ctx, slaveID, MODBUS_FC_READ_COILS,
                                        address, quantity, pData, &quantityActual);

    if ((status == MODBUS_OK) && (quantityActual != quantity)) {
        return MODBUS_ERR_RESPONSE;
    }

    return status;
}

/**
 * @brief Read the status of discrete inputs (0x02).
 *
 * @param slaveID   Target slave device address.
 * @param address   Starting input address.
 * @param quantity  Number of inputs to read.
 * @param pData     Pointer to buffer for input status (packed bits).
 *
 * @return Modbus status code.
 */
ModbusStatus_t Modbus_RTU_read_Discrete_Input(uint8_t slaveID, uint16_t address, uint16_t quantity, uint8_t *pData)
{
    ModbusStatus_t  status;
    uint16_t        quantityActual;

    status = Modbus_ExchangeReadBits(   modbus_hw_cfg.ctx, slaveID, MODBUS_FC_READ_DISCRETE_INPUTS,
                                        address, quantity, pData, &quantityActual);

    if ((status == MODBUS_OK) && (quantityActual != quantity)) {
        return MODBUS_ERR_RESPONSE;
    }

    return status;
}

/**
 * @brief Read values from holding registers (0x03).
 *
 * @param slaveID   Target slave device address.
 * @param address   Starting register address.
 * @param quantity  Number of registers to read.
 * @param pData     Pointer to buffer for register values (16-bit).
 *
 * @return Modbus status code.
 */
ModbusStatus_t Modbus_RTU_read_Holding_Registers(uint8_t slaveID, uint16_t address, uint16_t quantity, uint16_t *pData)
{
    ModbusStatus_t  status;
    uint16_t        quantityActual;

    status = Modbus_ExchangeReadWords(  modbus_hw_cfg.ctx, slaveID, MODBUS_FC_READ_HOLDING_REGS,
                                        address, quantity, pData, &quantityActual);

    if ((status == MODBUS_OK) && (quantityActual != quantity)) {
        return MODBUS_ERR_RESPONSE;
    }

    return status;
}

/**
 * @brief Read values from input registers (0x04).
 *
 * @param slaveID   Target slave device address.
 * @param address   Starting register address.
 * @param quantity  Number of registers to read.
 * @param pData     Pointer to buffer for register values (16-bit).
 *
 * @return Modbus status code.
 */
ModbusStatus_t Modbus_RTU_read_Input_Registers(uint8_t slaveID, uint16_t address, uint16_t quantity, uint16_t *pData)
{
    ModbusStatus_t  status;
    uint16_t        quantityActual;

    status = Modbus_ExchangeReadWords(  modbus_hw_cfg.ctx, slaveID, MODBUS_FC_READ_INPUT_REGS,
                                        address, quantity, pData, &quantityActual);

    if ((status == MODBUS_OK) && (quantityActual != quantity)) {
        return MODBUS_ERR_RESPONSE;
    }

    return status;
}

/**
 * @brief Write a single coil (0x05).
 *
 * @param slaveID   Target slave device address.
 * @param coilAddr  Coil address.
 * @param pData     Pointer to Coil data: 0 = OFF, non-zero = ON.
 *
 * @return Modbus status code.
 */
ModbusStatus_t Modbus_RTU_write_Single_Coil(uint8_t slaveID, uint16_t coilAddr, uint8_t *pData)
{
    uint16_t val = (*pData != 0U) ? 0xFF00U : 0x0000U;
    uint16_t        quantityActual = 0U;

    return Modbus_ExchangeWrite(modbus_hw_cfg.ctx, slaveID, MODBUS_FC_WRITE_SINGLE_COIL,
                                coilAddr, 0U, (const uint8_t*)&val, &quantityActual, NULL);
}

/**
 * @brief Write a single holding register (0x06).
 *
 * @param slaveID   Target slave device address.
 * @param regAddr   Register address.
 * @param pData     Pointer to Register data.
 *
 * @return Modbus status code.
 */
ModbusStatus_t Modbus_RTU_write_Single_Holding_Register(uint8_t slaveID, uint16_t regAddr, uint8_t *pData)
{
    ModbusStatus_t  status;
    uint16_t        data;
    uint16_t        quantityActual = 0U;

    status = Modbus_ExchangeWrite(  modbus_hw_cfg.ctx, slaveID, MODBUS_FC_WRITE_SINGLE_REG,
                                    regAddr, 1U, pData, &quantityActual, (void*)&data);

    if ((status == MODBUS_OK) && (data != *pData) && (quantityActual != 1U)) {
        return MODBUS_ERR_RESPONSE;
    }

    return status;
}

/**
 * @brief Write multiple coils (0x0F).
 *
 * @param slaveID   Target slave device address.
 * @param address   Starting coil address.
 * @param quantity  Number of coils to write.
 * @param pData     Pointer to buffer containing coil values (packed bits).
 *
 * @return Modbus status code.
 */
ModbusStatus_t Modbus_RTU_write_Multiple_Coils(uint8_t slaveID, uint16_t address, uint16_t quantity, const uint8_t *pData)
{
    ModbusStatus_t  status;
    uint16_t        quantityActual = 0U;

    status = Modbus_ExchangeWrite(  modbus_hw_cfg.ctx, slaveID, MODBUS_FC_WRITE_MULTIPLE_COILS,
                                    address, quantity, pData, &quantityActual, NULL);

    if ((status == MODBUS_OK) && (quantityActual != quantity)) {
        return MODBUS_ERR_RESPONSE;
    }

    return status;
}

/**
 * @brief Write multiple holding registers (0x10).
 *
 * @param slaveID   Target slave device address.
 * @param address   Starting register address.
 * @param quantity  Number of registers to write.
 * @param pData     Pointer to buffer containing register values (8-bit).
 *
 * @return Modbus status code.
 */
ModbusStatus_t Modbus_RTU_write_Multiple_Holding_Registers(uint8_t slaveID, uint16_t address, uint16_t quantity, const uint8_t *pData)
{
    ModbusStatus_t  status;
    uint16_t        quantityActual = 0U;

    status = Modbus_ExchangeWrite(  modbus_hw_cfg.ctx, slaveID, MODBUS_FC_WRITE_MULTIPLE_REGS,
                                    address, quantity, pData, &quantityActual, NULL);

    if ((status == MODBUS_OK) && (quantityActual != quantity)) {
        return MODBUS_ERR_RESPONSE;
    }

    return status;
}

/* End of file -------------------------------------------------------- */