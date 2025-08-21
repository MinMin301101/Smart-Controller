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

// ==========================
// Modbus RTU Return Codes
// ==========================
typedef enum {
    MODBUS_OK                   = 0x00,  // No error
    MODBUS_ERR_ILLEGAL_FUN      = 0x01,  // Function not supported
    MODBUS_ERR_ILLEGAL_ADDR     = 0x02,  // Invalid address
    MODBUS_ERR_ILLEGAL_VAL      = 0x03,  // Invalid value
    MODBUS_ERR_SLAVE_FAIL       = 0x04,  // Slave device failure
    MODBUS_ERR_ACK              = 0x05,  // Slave needs more time
    MODBUS_ERR_BUSY             = 0x06,  // Slave busy
    MODBUS_ERR_TIMEOUT          = 0x07,  // Timeout waiting for response
    MODBUS_ERR_CRC              = 0x08,  // CRC check failed
    MODBUS_ERR_INVALID          = 0x09,  // Invalid parameter
    MODBUS_ERR_RESPONSE         = 0x0A   // Invalid parameter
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
 */
typedef struct {
    ModbusRTU *ctx;                         ///< Pointer to context storage for this channel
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
 */
void Modbus_Init();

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
ModbusStatus_t Modbus_RTU_read_Coils(uint8_t slaveID, uint16_t address , uint16_t quantity, uint8_t *pData);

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
ModbusStatus_t Modbus_RTU_read_Discrete_Input(uint8_t slaveID, uint16_t address , uint16_t quantity, uint8_t *pData);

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
ModbusStatus_t Modbus_RTU_read_Holding_Registers(uint8_t slaveID, uint16_t address , uint16_t quantity, uint16_t *pData);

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
ModbusStatus_t Modbus_RTU_read_Input_Registers(uint8_t slaveID, uint16_t address , uint16_t quantity, uint16_t *pData);

/**
 * @brief Write a single coil (0x05).
 *
 * @param slaveID   Target slave device address.
 * @param coilAddr  Coil address.
 * @param pData     Pointer to Coil data: 0 = OFF, non-zero = ON.
 *
 * @return Modbus status code.
 */
ModbusStatus_t Modbus_RTU_write_Single_Coil(uint8_t slaveID, uint16_t coilAddr, uint8_t *pData);

/**
 * @brief Write a single holding register (0x06).
 *
 * @param slaveID   Target slave device address.
 * @param regAddr   Register address.
 * @param pData     Pointer to Register data.
 *
 * @return Modbus status code.
 */
ModbusStatus_t Modbus_RTU_write_Single_Holding_Register(uint8_t slaveID, uint16_t regAddr, uint8_t *pData);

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
ModbusStatus_t Modbus_RTU_write_Multiple_Coils(uint8_t slaveID, uint16_t address , uint16_t quantity, const uint8_t *pData);

/**
 * @brief Write multiple holding registers (0x10).
 *
 * @param slaveID   Target slave device address.
 * @param address   Starting register address.
 * @param quantity  Number of registers to write.
 * @param pData     Pointer to buffer containing register values (16-bit).
 *
 * @return Modbus status code.
 */
ModbusStatus_t Modbus_RTU_write_Multiple_Holding_Registers(uint8_t slaveID, uint16_t address , uint16_t quantity, const uint16_t *pData);

#ifdef __cplusplus
}
#endif /* __cplusplus */ 

#endif // MODBUS_RTU_H
/* End of file -------------------------------------------------------- */