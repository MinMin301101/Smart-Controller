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

/* Private defines ---------------------------------------------------- */
#define ARRAY_SIZE(x) (sizeof(x) / sizeof((x)[0]))

/* Private macros ----------------------------------------------------- */
/* Private enumerate/structure ---------------------------------------- */
/* Private function prototypes ---------------------------------------- */

static uint16_t Modbus_CRC16(           uint8_t *buf, uint8_t len);

static uint16_t Modbus_GetFrameLength(  uint8_t *buf, uint16_t received_len);

static void     s_modbus_init(          ModbusChannel channel,          ModbusRTU *ctx,
                                        ModbusUartInterface uart_if,    uint8_t *tx_buf, uint8_t *rx_buf,
                                        StaticSemaphore_t *rx_sem_buf,  StaticSemaphore_t *tx_sem_buf);

static void Modbus_TxISRWrapper_UART1(void);
static void Modbus_RxISRWrapper_UART1(void);
static void Modbus_TxISRWrapper_UART2(void);
static void Modbus_RxISRWrapper_UART2(void);

/* Private variables -------------------------------------------------- */

// ==========================
// Private module variables
// ==========================
static ModbusRTU *modbus_ctx_uart1 = NULL;  ///< Modbus context pointer for UART1
static ModbusRTU *modbus_ctx_uart2 = NULL;  ///< Modbus context pointer for UART2

// =======================
// Modbus context & buffers
// =======================
// TX/RX buffers and semaphores for Modbus channel 1
static uint8_t modbus1_tx_buf[64];          ///< TX buffer for UART1
static uint8_t modbus1_rx_buf[64];          ///< RX buffer for UART1
static StaticSemaphore_t modbus1_tx_sem;    ///< TX semaphore buffer for UART1
static StaticSemaphore_t modbus1_rx_sem;    ///< RX semaphore buffer for UART1

// TX/RX buffers and semaphores for Modbus channel 2
static uint8_t modbus2_tx_buf[64];          ///< TX buffer for UART2
static uint8_t modbus2_rx_buf[64];          ///< RX buffer for UART2
static StaticSemaphore_t modbus2_tx_sem;    ///< TX semaphore buffer for UART2
static StaticSemaphore_t modbus2_rx_sem;    ///< RX semaphore buffer for UART2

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

// UART2 hardware interface mapping to MCC generated functions
static const ModbusUartInterface uart2_if = {
    .IsTxReady = UART2_IsTxReady,                         ///< Check if TX is ready (MCC generated)
    .WriteByte = UART2_Write,                             ///< Write a byte (MCC generated)
    .IsRxReady = UART2_IsRxReady,                         ///< Check if RX is ready (MCC generated)
    .ReadByte = UART2_Read,                               ///< Read a byte (MCC generated)
    .SetRxInterruptHandler = UART2_SetRxInterruptHandler, ///< Set RX ISR (MCC generated)
    .SetTxInterruptHandler = UART2_SetTxInterruptHandler  ///< Set TX ISR (MCC generated)
};

/** 
 * @brief Modbus hardware configurations
 */
static const ModbusHwConfig modbus_hw_cfg[] = {
    {   MODBUS_SENSOR,            ///< UART1 channel
        &modbus_ctx_uart1,       ///< Pointer to context for UART1
        &uart1_if,               ///< UART1 interface
        modbus1_tx_buf,          ///< TX buffer
        modbus1_rx_buf,          ///< RX buffer
        &modbus1_tx_sem,         ///< TX semaphore
        &modbus1_rx_sem,         ///< RX semaphore
        Modbus_RxISRWrapper_UART1, ///< RX ISR wrapper
        Modbus_TxISRWrapper_UART1  ///< TX ISR wrapper
    },

    {   MODBUS_DEBUG,            ///< UART2 channel
        &modbus_ctx_uart2,       ///< Pointer to context for UART2
        &uart2_if,               ///< UART2 interface
        modbus2_tx_buf,          ///< TX buffer
        modbus2_rx_buf,          ///< RX buffer
        &modbus2_tx_sem,         ///< TX semaphore
        &modbus2_rx_sem,         ///< RX semaphore
        Modbus_RxISRWrapper_UART2, ///< RX ISR wrapper
        Modbus_TxISRWrapper_UART2  ///< TX ISR wrapper
    }
};

/* Public variables --------------------------------------------------- */
/* Private function definitions --------------------------------------- */

/**
 * @brief UART1 TX interrupt wrapper for Modbus.
 *
 * This ISR wrapper redirects the UART1 TX interrupt
 * to the Modbus transmit handler with the correct context.
 */
static void Modbus_TxISRWrapper_UART1(void) 
{ 
    Modbus_TxHandler(modbus_ctx_uart1); 
}

/**
 * @brief UART1 RX interrupt wrapper for Modbus.
 *
 * This ISR wrapper redirects the UART1 RX interrupt
 * to the Modbus receive handler with the correct context.
 */
static void Modbus_RxISRWrapper_UART1(void) 
{ 
    Modbus_RxHandler(modbus_ctx_uart1); 
}

/**
 * @brief UART2 TX interrupt wrapper for Modbus.
 *
 * This ISR wrapper redirects the UART2 TX interrupt
 * to the Modbus transmit handler with the correct context.
 */
static void Modbus_TxISRWrapper_UART2(void) 
{ 
    Modbus_TxHandler(modbus_ctx_uart2); 
}

/**
 * @brief UART2 RX interrupt wrapper for Modbus.
 *
 * This ISR wrapper redirects the UART2 RX interrupt
 * to the Modbus receive handler with the correct context.
 */
static void Modbus_RxISRWrapper_UART2(void) 
{ 
    Modbus_RxHandler(modbus_ctx_uart2); 
}

/**
 * @brief Initialize a Modbus context with buffers, interface, and semaphores.
 *
 * @param channel       Modbus channel (e.g., MODBUS_SENSOR, MODBUS_DEBUG)
 * @param ctx           Pointer to ModbusRTU context structure
 * @param uart_if       UART interface for Modbus (read, write, ISR handlers)
 * @param tx_buf        Pointer to transmit buffer
 * @param rx_buf        Pointer to receive buffer
 * @param rx_sem_buf    Pointer to static memory for RX semaphore
 * @param tx_sem_buf    Pointer to static memory for TX semaphore
 */
static void s_modbus_init(ModbusChannel channel, ModbusRTU *ctx,
                          ModbusUartInterface uart_if,
                          uint8_t *tx_buf, uint8_t *rx_buf,
                          StaticSemaphore_t *rx_sem_buf, StaticSemaphore_t *tx_sem_buf) 
{
    ctx->iface       = uart_if;
    ctx->tx_buffer   = tx_buf;
    ctx->rx_buffer   = rx_buf;
    ctx->rx_index    = 0;
    ctx->rx_semaphore = xSemaphoreCreateBinaryStatic(rx_sem_buf);
    ctx->tx_semaphore = xSemaphoreCreateBinaryStatic(tx_sem_buf);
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
        case MODBUS_FC_READ_HOLDING_REGS:
        case MODBUS_FC_READ_INPUT_REGS:
            if (received_len < MODBUS_MINLEN_BYTE_COUNT)
                return 0;
            return MODBUS_LEN_READ_REGS(buf[MODBUS_POS_BYTE_COUNT]);

        case MODBUS_FC_WRITE_SINGLE_REG:
            return MODBUS_LEN_WRITE_SINGLE();

        case MODBUS_FC_WRITE_MULTIPLE_REGS:
            if (received_len < MODBUS_MINLEN_WRITE_MULTI)
                return 0;
            return MODBUS_LEN_WRITE_MULTIPLE(buf[MODBUS_POS_WRITE_BYTECOUNT]);

        default:
            return 0; // Unsupported
    }
}

/* Function definitions ----------------------------------------------- */

/**
 * @brief Initialize a Modbus RTU instance for a specified UART channel.
 * 
 * @param channel    UART channel (UART1 or UART2)
 * @param ctx        Pointer to ModbusRTU context structure
 */
void Modbus_Init(ModbusChannel channel, ModbusRTU *ctx)
{
    uint8_t i;
    const ModbusHwConfig *cfg;

    for (i = 0; i < ARRAY_SIZE(modbus_hw_cfg); i++) {
        cfg = &modbus_hw_cfg[i];
        if (cfg->channel == channel) {
            s_modbus_init(channel, ctx, *(cfg->uart_if),
                          cfg->tx_buf, cfg->rx_buf,
                          cfg->rx_sem, cfg->tx_sem);

            *(cfg->ctx_ptr) = ctx;
            cfg->uart_if->SetRxInterruptHandler(cfg->RxISRWrapper);
            cfg->uart_if->SetTxInterruptHandler(cfg->TxISRWrapper);
            break;
        }
    }
}

/**
 * @brief Build a Modbus RTU request frame.
 * 
 * @param frame     Output buffer to store the request frame
 * @param slave_id  Modbus slave address
 * @param function  Modbus function code
 * @param address   Start register address
 * @param count     Number of registers
 * @return Number of bytes written to the frame
 */
uint8_t Modbus_BuildRequest(uint8_t *frame, uint8_t slave_id, uint8_t function,
                            uint16_t address, uint16_t count)
{
    uint16_t crc;

    frame[MODBUS_REQ_SLAVE_ID] = slave_id;
    frame[MODBUS_REQ_FUNCTION] = function;
    frame[MODBUS_REQ_ADDR_HI]  = address >> 8;
    frame[MODBUS_REQ_ADDR_LO]  = address & 0xFF;
    frame[MODBUS_REQ_COUNT_HI] = count >> 8;
    frame[MODBUS_REQ_COUNT_LO] = count & 0xFF;

    crc = Modbus_CRC16(frame, MODBUS_REQ_COUNT_LO + 1);
    frame[MODBUS_REQ_CRC_LO] = crc & 0xFF;
    frame[MODBUS_REQ_CRC_HI] = crc >> 8;

    return MODBUS_REQ_FRAME_LEN; // Standard Modbus request frame length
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
bool Modbus_SendFrame(ModbusRTU *ctx, uint8_t *frame, uint8_t length, TickType_t timeout)
{
    // Send each byte
    for (uint8_t i = 0; i < length; i++) {
        while (!ctx->iface.IsTxReady());
        ctx->iface.WriteByte(frame[i]);
    }
    // Wait until TX is complete
    if (xSemaphoreTake(ctx->tx_semaphore, timeout) == pdTRUE) {
        return true;
    }
    return false;
}

/**
 * @brief Parse a Modbus RTU response frame and extract one register value.
 * 
 * @param buffer    Pointer to received frame buffer
 * @param len       Length of the received frame
 * @param out_data  Pointer to store extracted 16-bit register value
 * @return true if parsing is successful and CRC is valid, false otherwise
 */
bool Modbus_ParseResponse(uint8_t *buffer, uint8_t len, uint16_t *out_data)
{
    uint16_t crc_calc;
    uint16_t crc_recv;
    uint8_t function_code;
    uint8_t byte_count;

    if (len < (MODBUS_MIN_FRAME_LEN - MODBUS_CRC_LEN))
        return false; // Too short to be valid

    // ==== 1. Check CRC ====
    crc_calc = Modbus_CRC16(buffer, len - MODBUS_CRC_LEN);
    crc_recv = buffer[len - MODBUS_CRC_LEN] | (buffer[len - 1] << 8);
    if (crc_calc != crc_recv) 
        return false; // CRC mismatch

    // ==== 2. Parse based on Function Code ====
    function_code = buffer[MODBUS_POS_FUNCTION_CODE];

    switch (function_code)
    {
        case MODBUS_FC_READ_HOLDING_REGS:
        case MODBUS_FC_READ_INPUT_REGS:
        {
            // Response: [Slave ID][Func][ByteCount][Data...][CRC]
            byte_count = buffer[MODBUS_POS_BYTE_COUNT];
            if (len != MODBUS_LEN_READ_REGS(byte_count))
                return false; // Length mismatch

            *out_data = (buffer[MODBUS_POS_BYTE_COUNT + 1U] << 8) | buffer[MODBUS_POS_BYTE_COUNT + 2U];
            break;
        }

        case MODBUS_FC_WRITE_SINGLE_REG:
        {
            // Response: [Slave ID][Func][Addr Hi][Addr Lo][Value Hi][Value Lo][CRC Lo][CRC Hi]
            if (len != MODBUS_LEN_WRITE_SINGLE())
                return false;

            *out_data = (buffer[MODBUS_BYTE_VALUE_HI] << 8) |
                        buffer[MODBUS_BYTE_VALUE_LO];
            break;
        }

        case MODBUS_FC_WRITE_MULTIPLE_REGS:
        {
            // Response: [Slave ID][Func][Addr Hi][Addr Lo][Qty Hi][Qty Lo][CRC Lo][CRC Hi]
            if (len != MODBUS_LEN_WRITE_MULTIPLE_FIXED())
                return false;

            *out_data = (buffer[MODBUS_BYTE_QTY_HI] << 8) |
                        buffer[MODBUS_BYTE_QTY_LO];
            break;
        }

        default:
            return false; // Unsupported function code
    }

    return true;
}

/**
 * @brief TX ISR handler function (should be called from the registered TX ISR).
 * 
 * @param ctx Pointer to the ModbusRTU context associated with the UART
 */
void Modbus_TxHandler(ModbusRTU *ctx)
{
    BaseType_t xHigherPriorityTaskWoken = pdFALSE;
    xSemaphoreGiveFromISR(ctx->tx_semaphore, &xHigherPriorityTaskWoken);
    portYIELD_FROM_ISR(xHigherPriorityTaskWoken);
}

/**
 * @brief RX ISR handler function (should be called from the registered RX ISR).
 * 
 * @param ctx Pointer to the ModbusRTU context associated with the UART
 */
void Modbus_RxHandler(ModbusRTU *ctx)
{
    BaseType_t xHigherPriorityTaskWoken;
    uint8_t frame_length = 0;

    if (ctx->iface.IsRxReady()) {
        ctx->rx_buffer[ctx->rx_index++] = ctx->iface.ReadByte();
    }

    frame_length = Modbus_GetFrameLength(ctx->rx_buffer, ctx->rx_index);

    if ((ctx->rx_index >= frame_length) && (frame_length != 0)) { 
        xHigherPriorityTaskWoken = pdFALSE;
        xSemaphoreGiveFromISR(ctx->rx_semaphore, &xHigherPriorityTaskWoken);
        portYIELD_FROM_ISR(xHigherPriorityTaskWoken);
        ctx->rx_index = 0;
    }
}

/* End of file -------------------------------------------------------- */