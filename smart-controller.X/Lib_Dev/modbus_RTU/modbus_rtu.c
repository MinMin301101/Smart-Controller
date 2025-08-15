/**
* @file       modbus_rtu.c
* @version    1.0.0
* @date       2025-08-11
* @author     MinhLCN
* @brief      
*/

/* Includes ----------------------------------------------------------- */
#include "modbus_rtu.h"

/* Private defines ---------------------------------------------------- */
/* Private macros ----------------------------------------------------- */

// =======================
// Modbus Function Codes
// =======================
#define MODBUS_FC_READ_HOLDING_REGS    0x03
#define MODBUS_FC_READ_INPUT_REGS      0x04
#define MODBUS_FC_WRITE_SINGLE_REG     0x06
#define MODBUS_FC_WRITE_MULTIPLE_REGS  0x10

// =======================
// Byte positions in Modbus RTU frames
// =======================
#define MODBUS_POS_SLAVE_ID             0   // Slave Address
#define MODBUS_POS_FUNCTION_CODE        1   // Function Code
#define MODBUS_POS_BYTE_COUNT           2   // Byte count in Read response
#define MODBUS_POS_WRITE_BYTECOUNT      6   // Byte count in Write Multiple Registers request

// =======================
// Minimum lengths to read certain fields
// =======================
#define MODBUS_MINLEN_FUNC_CODE         2   // Need at least Slave ID + Function Code
#define MODBUS_MINLEN_BYTE_COUNT        3   // Need at least Slave ID + Function Code + Byte Count
#define MODBUS_MINLEN_WRITE_MULTI       7   // Need at least Slave ID + Func + Addr Hi/Lo + Qty Hi/Lo + ByteCount

#define MODBUS_CRC_LEN                  2
#define MODBUS_MIN_FRAME_LEN            7

#define MODBUS_FC_READ_HOLDING_REGS     0x03
#define MODBUS_FC_READ_INPUT_REGS       0x04
#define MODBUS_FC_WRITE_SINGLE_REG      0x06
#define MODBUS_FC_WRITE_MULTIPLE_REGS   0x10

// Byte positions in Modbus responses
#define MODBUS_BYTE_ADDR_HI             2
#define MODBUS_BYTE_ADDR_LO             3
#define MODBUS_BYTE_VALUE_HI            4
#define MODBUS_BYTE_VALUE_LO            5
#define MODBUS_BYTE_QTY_HI              4
#define MODBUS_BYTE_QTY_LO              5

// =======================
// Frame length calculation macros
// =======================
// For Read Holding/Input Registers:
#define MODBUS_LEN_READ_REGS(byte_count)   (MODBUS_MINLEN_BYTE_COUNT + (byte_count) + MODBUS_CRC_LEN)

// For Write Single Register: Always 8 bytes
#define MODBUS_LEN_WRITE_SINGLE()          (8)
// For Write Multiple Register: Always 8 bytes
#define MODBUS_LEN_WRITE_MULTIPLE_FIXED()  (8)

// For Write Multiple Registers:
#define MODBUS_LEN_WRITE_MULTIPLE(byte_count)  (MODBUS_MINLEN_WRITE_MULTI + (byte_count) + MODBUS_CRC_LEN)

/* Private enumerate/structure ---------------------------------------- */
/**
 * @brief Supported UART channels for Modbus RTU.
 */
typedef enum {
    MODBUS_UART1 = 0,
    MODBUS_UART2 = 1
} ModbusChannel;

/* Private variables -------------------------------------------------- */

// ==========================
// Private module variables
// ==========================
static ModbusRTU *modbus_ctx_uart1 = NULL;
static ModbusRTU *modbus_ctx_uart2 = NULL;

// =======================
// Modbus context & buffers
// =======================
static uint8_t modbus1_tx_buf[64];
static uint8_t modbus1_rx_buf[64];
static StaticSemaphore_t modbus1_tx_sem;
static StaticSemaphore_t modbus1_rx_sem;

static uint8_t modbus2_tx_buf[64];
static uint8_t modbus2_rx_buf[64];
static StaticSemaphore_t modbus2_tx_sem;
static StaticSemaphore_t modbus2_rx_sem;

// =======================
// UART interface cho Modbus
// =======================
static const ModbusUartInterface uart1_if = {
    .IsTxReady = UART1_IsTxReady,                       // MCC gen
    .WriteByte = UART1_Write,                           // MCC gen
    .IsRxReady = UART1_IsRxReady,                       // MCC gen
    .ReadByte = UART1_Read,                             // MCC gen
    .SetRxInterruptHandler = UART1_SetRxInterruptHandler, // MCC gen
    .SetTxInterruptHandler = UART1_SetTxInterruptHandler  // MCC gen
};

static const ModbusUartInterface uart2_if = {
    .IsTxReady = UART2_IsTxReady,                       // MCC gen
    .WriteByte = UART2_Write,                           // MCC gen
    .IsRxReady = UART2_IsRxReady,                       // MCC gen
    .ReadByte = UART2_Read,                             // MCC gen
    .SetRxInterruptHandler = UART2_SetRxInterruptHandler, // MCC gen
    .SetTxInterruptHandler = UART2_SetTxInterruptHandler  // MCC gen
};

/* Private function prototypes ---------------------------------------- */
// ==== UART1 Wrappers ====
static void Modbus_TxISRWrapper_UART1(void);
static void Modbus_RxISRWrapper_UART1(void);

// ==== UART2 Wrappers ====
static void Modbus_TxISRWrapper_UART2(void);
static void Modbus_RxISRWrapper_UART2(void);

static uint16_t Modbus_CRC16(uint8_t *buf, uint8_t len);
static uint16_t Modbus_GetFrameLength(uint8_t *buf, uint16_t received_len);
static void s_modbus_init(  ModbusChannel channel, ModbusRTU *ctx,
                            ModbusUartInterface uart_if, uint8_t *tx_buf, uint8_t *rx_buf,
                            StaticSemaphore_t *rx_sem_buf, StaticSemaphore_t *tx_sem_buf) ;

/* Public variables --------------------------------------------------- */
/* Private function definitions --------------------------------------- */
static void Modbus_TxISRWrapper_UART1(void) { Modbus_TxHandler(modbus_ctx_uart1); }
static void Modbus_RxISRWrapper_UART1(void) { Modbus_RxHandler(modbus_ctx_uart1); }
static void Modbus_TxISRWrapper_UART2(void) { Modbus_TxHandler(modbus_ctx_uart2); }
static void Modbus_RxISRWrapper_UART2(void) { Modbus_RxHandler(modbus_ctx_uart2); }

static void s_modbus_init(  ModbusChannel channel, ModbusRTU *ctx,
                            ModbusUartInterface uart_if, uint8_t *tx_buf, uint8_t *rx_buf,
                            StaticSemaphore_t *rx_sem_buf, StaticSemaphore_t *tx_sem_buf) 
{
    // Assign interface and buffers
    ctx->iface = uart_if;
    ctx->tx_buffer = tx_buf;
    ctx->rx_buffer = rx_buf;
    ctx->rx_index = 0;

    // Create static semaphores
    ctx->rx_semaphore = xSemaphoreCreateBinaryStatic(rx_sem_buf);
    ctx->tx_semaphore = xSemaphoreCreateBinaryStatic(tx_sem_buf);

    // Attach context and register ISR
    if (channel == MODBUS_UART1) {
        modbus_ctx_uart1 = ctx;
        uart_if.SetRxInterruptHandler(Modbus_RxISRWrapper_UART1);
        uart_if.SetTxInterruptHandler(Modbus_TxISRWrapper_UART1);
    } 
    else if (channel == MODBUS_UART2) {
        modbus_ctx_uart2 = ctx;
        uart_if.SetRxInterruptHandler(Modbus_RxISRWrapper_UART2);
        uart_if.SetTxInterruptHandler(Modbus_TxISRWrapper_UART2);
    }
}

static uint16_t Modbus_CRC16(uint8_t *buf, uint8_t len)
{
    uint16_t crc = 0xFFFF;

    for (uint8_t pos = 0; pos < len; pos++) {
        crc ^= (uint16_t)buf[pos];
        for (uint8_t i = 0; i < 8; i++) {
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

// Returns full Modbus RTU frame length (including CRC) if determinable,
// Returns 0 if not enough data to determine yet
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

void Modbus_Init(uint8_t channel, ModbusRTU *ctx)
{
    switch (channel)
    {
    case READ_SENSOR:
        s_modbus_init(  MODBUS_UART1, ctx, uart1_if,
                        modbus1_tx_buf, modbus1_rx_buf,
                        &modbus1_rx_sem, &modbus1_tx_sem);
        break;

    case DEBUG_SER_PORT:
        s_modbus_init(  MODBUS_UART2, ctx, uart2_if,
                        modbus2_tx_buf, modbus2_rx_buf,
                        &modbus2_rx_sem, &modbus2_tx_sem);
        break;

    default:
        break;
    }
}

uint8_t Modbus_BuildRequest(uint8_t *frame, uint8_t slave_id, uint8_t function,
                            uint16_t address, uint16_t count)
{
    frame[0] = slave_id;
    frame[1] = function;
    frame[2] = address >> 8;
    frame[3] = address & 0xFF;
    frame[4] = count >> 8;
    frame[5] = count & 0xFF;

    uint16_t crc = Modbus_CRC16(frame, 6);
    frame[6] = crc & 0xFF;
    frame[7] = crc >> 8;

    return 8; // Standard Modbus request frame length
}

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

bool Modbus_ParseResponse(uint8_t *buffer, uint8_t len, uint16_t *out_data)
{
    if (len < (MODBUS_MIN_FRAME_LEN - MODBUS_CRC_LEN))
        return false; // Too short to be valid

    // ==== 1. Check CRC ====
    uint16_t crc_calc = Modbus_CRC16(buffer, len - MODBUS_CRC_LEN);
    uint16_t crc_recv = buffer[len - MODBUS_CRC_LEN] | (buffer[len - 1] << 8);
    if (crc_calc != crc_recv) 
        return false; // CRC mismatch

    // ==== 2. Parse based on Function Code ====
    uint8_t function_code = buffer[MODBUS_POS_FUNCTION_CODE];

    switch (function_code)
    {
        case MODBUS_FC_READ_HOLDING_REGS:
        case MODBUS_FC_READ_INPUT_REGS:
        {
            // Response: [Slave ID][Func][ByteCount][Data...][CRC]
            uint8_t byte_count = buffer[MODBUS_POS_BYTE_COUNT];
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

void Modbus_TxHandler(ModbusRTU *ctx)
{
    BaseType_t xHigherPriorityTaskWoken = pdFALSE;
    xSemaphoreGiveFromISR(ctx->tx_semaphore, &xHigherPriorityTaskWoken);
    portYIELD_FROM_ISR(xHigherPriorityTaskWoken);
}

void Modbus_RxHandler(ModbusRTU *ctx)
{
    uint8_t frame_length = 0;

    if (ctx->iface.IsRxReady()) {
        ctx->rx_buffer[ctx->rx_index++] = ctx->iface.ReadByte();
    }

    frame_length = Modbus_GetFrameLength(ctx->rx_buffer, ctx->rx_index);

    if ((ctx->rx_index >= frame_length) && (frame_length != 0)) { 
        BaseType_t xHigherPriorityTaskWoken = pdFALSE;
        xSemaphoreGiveFromISR(ctx->rx_semaphore, &xHigherPriorityTaskWoken);
        portYIELD_FROM_ISR(xHigherPriorityTaskWoken);
        ctx->rx_index = 0;
    }
}
/* Main function  ----------------------------------------------- */

/* End of file -------------------------------------------------------- */