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

// ==========================
// Modbus RTU Return Codes
// ==========================
typedef enum {
    MODBUS_OK              = 0x00,  // No error
    MODBUS_ERR_ILLEGAL_FUN = 0x01,  // Function not supported
    MODBUS_ERR_ILLEGAL_ADDR= 0x02,  // Invalid address
    MODBUS_ERR_ILLEGAL_VAL = 0x03,  // Invalid value
    MODBUS_ERR_SLAVE_FAIL  = 0x04,  // Slave device failure
    MODBUS_ERR_ACK         = 0x05,  // Slave needs more time
    MODBUS_ERR_BUSY        = 0x06,  // Slave busy
    MODBUS_ERR_TIMEOUT     = 0x07,  // Timeout waiting for response
    MODBUS_ERR_CRC         = 0x08   // CRC check failed
} ModbusStatus_t;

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
    SemaphoreHandle_t mutex;        ///< Mutex for exclusive access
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
    StaticSemaphore_t *mutex_sem;           ///< Pointer to Mutex semaphore buffer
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


// ==========================
// Modbus RTU API Prototypes
// ==========================

// ---- Function Code 01: Read Coils ----
ModbusStatus_t Modbus_RTU_Read_Coils(uint8_t slaveID, uint16_t startAddr, uint16_t quantity, uint8_t *pData);

// ---- Function Code 02: Read Discrete Inputs ----
ModbusStatus_t Modbus_RTU_Read_DiscreteInputs(uint8_t slaveID, uint16_t startAddr, uint16_t quantity, uint8_t *pData);

// ---- Function Code 03: Read Holding Registers ----
ModbusStatus_t Modbus_RTU_Read_HoldingRegisters(uint8_t slaveID, uint16_t startAddr, uint16_t quantity, uint16_t *pData);

// ---- Function Code 04: Read Input Registers ----
ModbusStatus_t Modbus_RTU_Read_InputRegisters(uint8_t slaveID, uint16_t startAddr, uint16_t quantity, uint16_t *pData);

// ---- Function Code 05: Write Single Coil ----
ModbusStatus_t Modbus_RTU_Write_SingleCoil(uint8_t slaveID, uint16_t coilAddr, uint8_t value);

// ---- Function Code 06: Write Single Register ----
ModbusStatus_t Modbus_RTU_Write_SingleRegister(uint8_t slaveID, uint16_t regAddr, uint16_t value);

// ---- Function Code 15: Write Multiple Coils ----
ModbusStatus_t Modbus_RTU_Write_MultipleCoils(uint8_t slaveID, uint16_t startAddr, uint16_t quantity, const uint8_t *pData);

// ---- Function Code 16: Write Multiple Holding Registers ----
ModbusStatus_t Modbus_RTU_Write_MultipleRegisters(uint8_t slaveID, uint16_t startAddr, uint16_t quantity, const uint16_t *pData);

#ifdef __cplusplus
}
#endif /* __cplusplus */ 

#endif // MODBUS_RTU_H
/* End of file -------------------------------------------------------- */