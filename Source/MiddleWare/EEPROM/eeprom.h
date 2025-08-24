/**
 * @file       eeprom.h
 * @version    1.0.0
 * @date       2025-08-11
 * @author     MinhLCN
 *
 * @brief      EEPROM driver interface using I2C1 and FreeRTOS synchronization.
 */

/* Define to prevent recursive inclusion ------------------------------ */
#ifndef EEPROM_H
#define EEPROM_H

#ifdef __cplusplus
extern "C" {
#endif

/* Includes ----------------------------------------------------------- */
#include <stdint.h>
#include "i2c1.h"

/* Public defines ----------------------------------------------------- */
/* Public macros ------------------------------------------------------ */

/* Public enumerate/structure ----------------------------------------- */
/**
 * @brief EEPROM driver status codes.
 */
typedef enum
{
    EEPROM_SUCCESS = 0,     ///< Operation successful
    EEPROM_FAIL,            ///< Operation failed
    EEPROM_TIMEOUT          ///< Operation timed out
} EEPROM_Status_t;

/* Public variables --------------------------------------------------- */

/* Public function prototypes ----------------------------------------- */

/**
 * @brief Initialize the EEPROM driver and synchronization primitives.
 */
void EEPROM_Init(void);

/**
 * @brief Read bytes from EEPROM (blocking until completion).
 *
 * @param memAddress EEPROM memory start address
 * @param pBuf       Pointer to buffer for storing read data
 * @param len        Number of bytes to read
 * @param timeoutMs  Timeout in milliseconds
 * @return           EEPROM_SUCCESS on success, EEPROM_FAIL or EEPROM_TIMEOUT otherwise
 */
EEPROM_Status_t EEPROM_ReadBytes(uint32_t memAddress, uint8_t *pBuf,
                                 uint16_t len, uint32_t timeoutMs);

/**
 * @brief Write bytes to EEPROM (blocking until completion).
 *
 * @param memAddress EEPROM memory start address
 * @param pBuf       Pointer to data buffer to write
 * @param len        Number of bytes to write
 * @param timeoutMs  Timeout in milliseconds
 * @return           EEPROM_SUCCESS on success, EEPROM_FAIL or EEPROM_TIMEOUT otherwise
 */
EEPROM_Status_t EEPROM_WriteBytes(uint32_t memAddress, const uint8_t *pBuf,
                                  uint16_t len, uint32_t timeoutMs);

/**
 * @brief Write a single EEPROM page (len <= page size).
 *
 * @param memAddress EEPROM memory start address (page-aligned)
 * @param pBuf       Pointer to data buffer to write
 * @param len        Number of bytes to write (must be <= page size)
 * @param timeoutMs  Timeout in milliseconds
 * @return           EEPROM_SUCCESS on success, EEPROM_FAIL or EEPROM_TIMEOUT otherwise
 */
EEPROM_Status_t EEPROM_WritePage(uint32_t memAddress, const uint8_t *pBuf,
                                 uint16_t len, uint32_t timeoutMs);

/**
 * @brief  Erase the entire EEPROM by writing 0xFF to all addresses.
 * @param  timeoutMs: Maximum time to wait for each write operation (in milliseconds)
 * @retval EEPROM_SUCCESS if the erase operation succeeds
 *         EEPROM_FAIL if any write fails
 *
 * This function writes the default value 0xFF to the entire EEPROM in chunks.
 * It uses EEPROM_WriteBytes(), which handles page boundaries automatically.
 */
EEPROM_Status_t EEPROM_EraseAll(uint32_t timeoutMs);

#ifdef __cplusplus
}
#endif /* __cplusplus */

#endif // EEPROM_H
/* End of file -------------------------------------------------------- */
