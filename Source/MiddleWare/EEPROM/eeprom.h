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

/* -------- High-level wrappers (byte/block APIs) --------------------- */

/**
 * @brief Read a single byte from EEPROM.
 *
 * This is a convenience wrapper of EEPROM_ReadBytes() for reading exactly one byte.
 *
 * @param address  EEPROM memory address
 * @param data     Pointer to variable for storing the read byte
 * @return         EEPROM_SUCCESS on success,
 *                 EEPROM_FAIL if parameters are invalid,
 *                 EEPROM_TIMEOUT if operation timed out
 */
EEPROM_Status_t EEPROM_byte_read(uint16_t address, uint8_t *data);

/**
 * @brief Write a single byte to EEPROM.
 *
 * This is a convenience wrapper of EEPROM_WriteBytes() for writing exactly one byte.
 *
 * @param address  EEPROM memory address
 * @param data     Byte value to be written
 * @return         EEPROM_SUCCESS on success,
 *                 EEPROM_FAIL if parameters are invalid,
 *                 EEPROM_TIMEOUT if operation timed out
 */
EEPROM_Status_t EEPROM_byte_write(uint16_t address, uint8_t data);

/**
 * @brief Erase a single byte in EEPROM.
 *
 * The erase is implemented by writing 0xFF to the specified address.
 *
 * @param address  EEPROM memory address
 * @return         EEPROM_SUCCESS on success,
 *                 EEPROM_FAIL if parameters are invalid,
 *                 EEPROM_TIMEOUT if operation timed out
 */
EEPROM_Status_t EEPROM_byte_erase(uint16_t address);

/**
 * @brief Read a block of bytes from EEPROM.
 *
 * This is a wrapper of EEPROM_ReadBytes() that reads a continuous block of memory.
 *
 * @param start_address  Start address of EEPROM block
 * @param end_address    End address of EEPROM block (inclusive)
 * @param data           Pointer to buffer for storing the read data
 * @return               EEPROM_SUCCESS on success,
 *                       EEPROM_FAIL if parameters are invalid,
 *                       EEPROM_TIMEOUT if operation timed out
 */
EEPROM_Status_t EEPROM_block_read(uint16_t start_address, uint16_t end_address, uint8_t *data);

/**
 * @brief Write a block of bytes to EEPROM.
 *
 * This is a wrapper of EEPROM_WriteBytes() that writes a continuous block of memory.
 *
 * @param start_address  Start address of EEPROM block
 * @param end_address    End address of EEPROM block (inclusive)
 * @param data           Pointer to buffer with data to write
 * @return               EEPROM_SUCCESS on success,
 *                       EEPROM_FAIL if parameters are invalid,
 *                       EEPROM_TIMEOUT if operation timed out
 */
EEPROM_Status_t EEPROM_block_write(uint16_t start_address, uint16_t end_address, const uint8_t *data);

/**
 * @brief Erase a block of EEPROM memory by writing 0xFF.
 *
 * This function erases all bytes in the given address range by repeatedly
 * writing a page-sized buffer filled with 0xFF. The function reuses a 
 * fixed buffer (`EEPROM_PAGE_SIZE`), and writes in chunks if the block 
 * length is larger than one page. This avoids having to allocate a large 
 * temporary buffer equal to the erase size.
 *
 * @param[in] start_address  Starting EEPROM address (0 .. EEPROM_SIZE_BYTES-1).
 * @param[in] end_address    Ending EEPROM address (must be >= start_address).
 *
 * @return
 * - EEPROM_SUCCESS : Block erased successfully  
 * - EEPROM_FAIL    : Invalid parameters or write operation failed  
 *
 * @note
 * - The erase operation is implemented as "write 0xFF" to each byte.  
 * - Internally, the function uses `EEPROM_WriteBytes()` which already handles 
 *   page boundaries, so each chunk write is guaranteed to align correctly.
 * - The function processes the erase request in multiple chunks of size 
 *   `EEPROM_PAGE_SIZE` until the entire block is erased.
 */
EEPROM_Status_t EEPROM_block_erase(uint16_t start_address, uint16_t end_address);

#ifdef __cplusplus
}
#endif /* __cplusplus */

#endif // EEPROM_H
/* End of file -------------------------------------------------------- */
