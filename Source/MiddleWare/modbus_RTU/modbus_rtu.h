/**
* @file       modbus_rtu.h
* @version    1.0.0
* @date       2025-08-11
* @author     MinhLCN
*             
* @brief      
*/

/* Define to prevent recursive inclusion ------------------------------ */
#ifndef MODBUS_RTU_H
#define MODBUS_RTU_H

#ifdef __cplusplus
extern "C" {
#endif

/* Includes ----------------------------------------------------------- */
#include <stdint.h>
#include <stdbool.h>
#include <string.h>
#include "FreeRTOS.h"
#include "semphr.h"
#include "uart1.h"
#include "uart2.h"
#include "modbus_defs.h"

/* Public defines ----------------------------------------------------- */
/* Public macros ------------------------------------------------------ */
/* Public enumerate/structure ----------------------------------------- */

/**
 * @brief Supported UART channels for Modbus RTU.
 */
typedef enum {
    MODBUS_SENSOR = 0,
    MODBUS_DEBUG = 1
} ModbusChannel;

/**
 * @brief UART interface abstraction to decouple Modbus RTU from specific hardware.
 */
typedef struct {
    void     (*WriteByte)(uint8_t byte);                      ///< Send one byte via UART
    bool     (*IsTxReady)(void);                              ///< Check if UART TX is ready
    bool     (*IsTxDone)(void);                               ///< Check if TX transfer is complete
    uint8_t  (*ReadByte)(void);                               ///< Read one byte from UART
    bool     (*IsRxReady)(void);                              ///< Check if data is available in RX buffer
    void     (*SetRxInterruptHandler)(void (*handler)(void)); ///< Register RX interrupt handler
    void     (*SetTxInterruptHandler)(void (*handler)(void)); ///< Register TX interrupt handler
} ModbusUartInterface;

/**
 * @brief Modbus RTU runtime context storing buffers, semaphores, and UART interface.
 */
typedef struct {
    ModbusUartInterface iface;      ///< UART interface binding
    uint8_t *tx_buffer;             ///< TX data buffer
    uint8_t *rx_buffer;             ///< RX data buffer
    volatile uint8_t rx_index;      ///< Current index in RX buffer
    SemaphoreHandle_t rx_semaphore; ///< Semaphore released when RX is complete
    SemaphoreHandle_t tx_semaphore; ///< Semaphore released when TX is complete
} ModbusRTU;

/**
 * @brief Hardware configuration entry for a Modbus channel.
 *
 * This structure maps one Modbus channel (e.g., UART1, UART2) to its
 * associated context pointer, UART interface, buffers, semaphores, and ISR handlers.
 * Each entry in the `modbus_hw_cfg[]` table represents one channel.
 */
typedef struct {
    ModbusChannel channel;                  ///< Logical Modbus channel identifier
    ModbusRTU   **ctx_ptr;                  ///< Pointer to context storage for this channel
    const ModbusUartInterface *uart_if;     ///< Pointer to UART interface functions
    uint8_t *tx_buf;                        ///< Pointer to TX buffer
    uint8_t *rx_buf;                        ///< Pointer to RX buffer
    StaticSemaphore_t *tx_sem;              ///< Pointer to TX semaphore buffer
    StaticSemaphore_t *rx_sem;              ///< Pointer to RX semaphore buffer
    void (*RxISRWrapper)(void);             ///< RX interrupt handler wrapper
    void (*TxISRWrapper)(void);             ///< TX interrupt handler wrapper
} ModbusHwConfig;

/* Public variables --------------------------------------------------- */
/* Public function prototypes ----------------------------------------- */

/**
 * @brief Initialize a Modbus RTU instance for a specified UART channel.
 * 
 * @param channel    UART channel (UART1 or UART2)
 * @param ctx        Pointer to ModbusRTU context structure
 */
void Modbus_Init(ModbusChannel channel, ModbusRTU *ctx);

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
                            uint16_t address, uint16_t count);

/**
 * @brief Send a Modbus RTU frame.
 * 
 * @param ctx     Pointer to ModbusRTU context
 * @param frame   Pointer to frame buffer
 * @param length  Frame length in bytes
 * @param timeout Maximum time to wait for TX completion
 * @return true on success, false on timeout or error
 */
bool Modbus_SendFrame(ModbusRTU *ctx, uint8_t *frame, uint8_t length, TickType_t timeout);

/**
 * @brief Parse a Modbus RTU response frame and extract one register value.
 * 
 * @param buffer    Pointer to received frame buffer
 * @param len       Length of the received frame
 * @param out_data  Pointer to store extracted 16-bit register value
 * @return true if parsing is successful and CRC is valid, false otherwise
 */
bool Modbus_ParseResponse(uint8_t *buffer, uint8_t len, uint16_t *out_data);

/**
 * @brief TX ISR handler function (should be called from the registered TX ISR).
 * 
 * @param ctx Pointer to the ModbusRTU context associated with the UART
 */
void Modbus_TxHandler(ModbusRTU *ctx);

/**
 * @brief RX ISR handler function (should be called from the registered RX ISR).
 * 
 * @param ctx Pointer to the ModbusRTU context associated with the UART
 */
void Modbus_RxHandler(ModbusRTU *ctx);

#ifdef __cplusplus
}
#endif /* __cplusplus */ 

#endif // MODBUS_RTU_H
/* End of file -------------------------------------------------------- */