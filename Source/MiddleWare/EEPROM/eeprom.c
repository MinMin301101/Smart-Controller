/**
* @file       eeprom.c
* @version    1.0.0
* @date       2025-08-11
* @author     MinhLCN
* @brief      EEPROM middleware (FreeRTOS-safe, I2C interrupt mode, ACK polling)
*/

/* Includes ----------------------------------------------------------- */
#include "eeprom.h"
#include "FreeRTOS.h"
#include "task.h"
#include "timers.h"
#include "semphr.h"
#include <string.h>

/* Private defines ---------------------------------------------------- */
/* Private macros ----------------------------------------------------- */

#define EEPROM_I2C_ADDRESS_7BIT     0x50
#define EEPROM_PAGE_SIZE            128U
#define EEPROM_SIZE_BYTES           65536   /* 24LC512 = 64KB */
#define EEPROM_FILL_VALUE           0xFF
#define EEPROM_CHUNK_SIZE           128     /* write size per chunk, must be <= page size */


/* Private enumerate/structure ---------------------------------------- */
/* Private variables -------------------------------------------------- */
static uint8_t eeprom_txBuf[EEPROM_PAGE_SIZE + 2];      /* static TX buffer: [addr_hi][addr_lo][data...] */

static SemaphoreHandle_t eeprom_mutex = NULL;           /* Mutex to protect the I2C EEPROM access */

static SemaphoreHandle_t eeprom_done_sem = NULL;        /* Semaphore used to signal EEPROM operation completion */

static volatile I2C1_MESSAGE_STATUS eeprom_last_status; /* Last status set by I2C ISR (volatile because updated in ISR) */

static uint8_t buffer[EEPROM_CHUNK_SIZE];               /* One-page buffer used to erase eeprom */

/* Private function prototypes ---------------------------------------- */

static void i2c1_completion_notify_cb(I2C1_MESSAGE_STATUS status);
static void build_memaddr(uint32_t memAddress, uint8_t *addrBuf);
static I2C1_MESSAGE_STATUS eeprom_wait_for_completion(uint32_t timeoutMs);


/* Public variables --------------------------------------------------- */
/* Private function definitions --------------------------------------- */

/**
 * @brief Build a 2-byte EEPROM memory address from a 32-bit address.
 *
 * @param memAddress  EEPROM memory address
 * @param addrBuf     Pointer to 2-byte buffer where the address will be stored
 */
static void build_memaddr(uint32_t memAddress, uint8_t *addrBuf)
{
    addrBuf[0] = (uint8_t)((memAddress >> 8) & 0xFF);
    addrBuf[1] = (uint8_t)(memAddress & 0xFF);
}

/**
 * @brief Wait for I2C transaction completion using a semaphore.
 *
 * This function blocks until the transaction is complete or the timeout expires.
 *
 * @param timeoutMs   Timeout in milliseconds
 * @return            Transaction result status (success/fail/timeout)
 */
static I2C1_MESSAGE_STATUS eeprom_wait_for_completion(uint32_t timeoutMs)
{
    if (xSemaphoreTake(eeprom_done_sem, pdMS_TO_TICKS(timeoutMs)) == pdTRUE) {
        return eeprom_last_status; // updated by ISR
    }
    return I2C1_MESSAGE_FAIL; // timeout
}

/**
 * @brief ISR callback invoked when I2C1 transaction completes.
 *
 * This function is called from I2C driver ISR context and must be registered
 * via I2C1_SetCompletionCallback(). It updates the transaction status and
 * releases the semaphore to unblock the waiting task.
 *
 * @param status  Transaction completion status provided by the I2C driver
 */
static void i2c1_completion_notify_cb(I2C1_MESSAGE_STATUS status)
{
    BaseType_t xHigherPriorityTaskWoken;

    xHigherPriorityTaskWoken = pdFALSE;

    eeprom_last_status = status;

    // Give the semaphore to unblock the waiting task
    // The semaphore will stay "available" until a task takes it
    xSemaphoreGiveFromISR(eeprom_done_sem, &xHigherPriorityTaskWoken);

    // If giving the semaphore caused a higher-priority task to unblock,
    // request a context switch immediately after ISR
    portYIELD_FROM_ISR(xHigherPriorityTaskWoken);
}

/* Public functions --------------------------------------------------- */

/**
 * @brief Initialize the EEPROM driver and synchronization primitives.
 */
void EEPROM_Init(void)
{
    /* Initialize state variable and register I2C driver completion callback */
    eeprom_last_status = I2C1_MESSAGE_FAIL;

    /* I2C1 driver is already initialized in SYSTEM_Initialize()
       so we don't call I2C1_Initialize() here */

    /* Register completion callback (driver must support this function) */
    I2C1_SetCompletionCallback(i2c1_completion_notify_cb);

    /* Create a binary semaphore for "transfer complete" signaling.
       This is used for task <-> ISR synchronization.
       Initial state: empty (0) => task must wait until ISR 'gives' it. */
    eeprom_done_sem = xSemaphoreCreateBinary();
    configASSERT(eeprom_done_sem != NULL);   // Ensure creation succeeded

    /* Create a mutex for EEPROM access protection.
       This ensures only one task can access the EEPROM at a time,
       avoiding concurrent I2C transactions on the same bus. */
    if (eeprom_mutex == NULL)
    {
        eeprom_mutex = xSemaphoreCreateMutex();
        configASSERT(eeprom_mutex != NULL);  // Ensure creation succeeded
    }
}

/**
 * @brief Read bytes from EEPROM (blocking until completion).
 *
 * @param memAddress EEPROM memory start address
 * @param pBuf       Pointer to buffer for storing read data
 * @param len        Number of bytes to read
 * @param timeoutMs  Timeout in milliseconds
 * @return           EEPROM_SUCCESS on success, EEPROM_FAIL or EEPROM_TIMEOUT otherwise
 */
EEPROM_Status_t EEPROM_ReadBytes(uint32_t memAddress, uint8_t *pBuf, uint16_t len, uint32_t timeoutMs)
{
    uint8_t addrBuf[2];                             /* Buffer for the 2-byte memory address */
    I2C1_TRANSACTION_REQUEST_BLOCK trb[2];          /* TRB array: [0] = Write addr, [1] = Read data */
    I2C1_MESSAGE_STATUS wait_status;                /* Result of the transaction after waiting */

    /* Parameter checks */
    if (pBuf == NULL) return EEPROM_FAIL;
    if (len == 0) return EEPROM_FAIL;
    if (eeprom_mutex == NULL) return EEPROM_FAIL;

    /* Take the mutex to protect I2C access */
    if (xSemaphoreTake(eeprom_mutex, pdMS_TO_TICKS(timeoutMs)) != pdTRUE)
    {
        return EEPROM_FAIL;
    }

    /* Build 2-byte memory address */
    build_memaddr(memAddress, addrBuf);

    /* Build TRB[0]: Write the memory address (no stop condition yet) */
    I2C1_MasterWriteTRBBuild(&trb[0], addrBuf, 2, EEPROM_I2C_ADDRESS_7BIT);

    /* Build TRB[1]: Read the data from EEPROM */
    I2C1_MasterReadTRBBuild(&trb[1], pBuf, (uint8_t)len, EEPROM_I2C_ADDRESS_7BIT);

    /* Queue both TRBs to perform a combined transaction (Repeated Start) */
    I2C1_MasterTRBInsert(2, trb, &eeprom_last_status);

    /* Wait for transaction to complete (semaphore released in ISR callback) */
    wait_status = eeprom_wait_for_completion(timeoutMs);
    if (wait_status != I2C1_MESSAGE_COMPLETE)
    {
        xSemaphoreGive(eeprom_mutex); /* Release the mutex before returning */
        return EEPROM_FAIL;
    }

    /* Release the mutex after successful completion */
    xSemaphoreGive(eeprom_mutex);
    return EEPROM_SUCCESS;
}

/**
 * @brief Write a single EEPROM page (len <= page size).
 *
 * @param memAddress EEPROM memory start address (page-aligned)
 * @param pBuf       Pointer to data buffer to write
 * @param len        Number of bytes to write (must be <= page size)
 * @param timeoutMs  Timeout in milliseconds
 * @return           EEPROM_SUCCESS on success, EEPROM_FAIL or EEPROM_TIMEOUT otherwise
 */
EEPROM_Status_t EEPROM_WritePage(uint32_t memAddress, const uint8_t *pBuf, uint16_t len, uint32_t timeoutMs)
{
    I2C1_MESSAGE_STATUS status;
    I2C1_MESSAGE_STATUS status_wait;
    uint16_t i;

    if (pBuf == NULL) return EEPROM_FAIL;
    else if (len == 0) return EEPROM_FAIL;
    else if (len > EEPROM_PAGE_SIZE) return EEPROM_FAIL;
    else if (eeprom_mutex == NULL) return EEPROM_FAIL; /* not initialized */

    /* take mutex */
    if (xSemaphoreTake(eeprom_mutex, pdMS_TO_TICKS(timeoutMs)) != pdTRUE)
    {
        return EEPROM_FAIL;
    }

    /* prepare buffer: address + data */
    build_memaddr(memAddress, eeprom_txBuf);
    for (i = 0; i < len; ++i)
    {
        eeprom_txBuf[2 + i] = pBuf[i];
    }

    /* start write (address + data) */
    status = I2C1_MESSAGE_PENDING;
    I2C1_MasterWrite(eeprom_txBuf, (uint8_t)(len + 2), EEPROM_I2C_ADDRESS_7BIT, &status);

    /* wait for the write command to be transmitted */
    status_wait = eeprom_wait_for_completion(timeoutMs);
    if (status_wait != I2C1_MESSAGE_COMPLETE)
    {
        xSemaphoreGive(eeprom_mutex);
        return EEPROM_FAIL;
    }

    /* wait until device stops NAKing after internal write */
    vTaskDelay(pdMS_TO_TICKS(5));

    xSemaphoreGive(eeprom_mutex);
    return EEPROM_SUCCESS;
}

/**
 * @brief Write bytes to EEPROM (blocking until completion).
 *
 * @param memAddress EEPROM memory start address
 * @param pBuf       Pointer to data buffer to write
 * @param len        Number of bytes to write
 * @param timeoutMs  Timeout in milliseconds
 * @return           EEPROM_SUCCESS on success, EEPROM_FAIL or EEPROM_TIMEOUT otherwise
 */
EEPROM_Status_t EEPROM_WriteBytes(uint32_t memAddress, const uint8_t *pBuf, uint16_t len, uint32_t timeoutMs)
{
    EEPROM_Status_t result = EEPROM_SUCCESS;
    uint16_t page_offset;
    uint16_t space_in_page;
    uint16_t to_write;
    uint16_t remaining;

    if (pBuf == NULL) return EEPROM_FAIL;
    else if (len == 0U) return EEPROM_FAIL;

    remaining = len;

    while (remaining != 0U)
    {
        page_offset = (uint16_t)(memAddress % EEPROM_PAGE_SIZE);
        space_in_page = (uint16_t)(EEPROM_PAGE_SIZE - page_offset);

        if (remaining < space_in_page) to_write = remaining;
        else to_write = space_in_page;

        if (EEPROM_WritePage(memAddress, pBuf, to_write, timeoutMs) != EEPROM_SUCCESS)
        {
            result = EEPROM_FAIL;
            break;
        }

        /* next chunk */
        memAddress += to_write;
        pBuf += to_write;
        remaining -= to_write;
    }

    return result;
}

/**
 * @brief  Erase the entire EEPROM by writing 0xFF to all addresses.
 * @param  timeoutMs: Maximum time to wait for each write operation (in milliseconds)
 * @retval EEPROM_SUCCESS if the erase operation succeeds
 *         EEPROM_FAIL if any write fails
 *
 * This function writes the default value 0xFF to the entire EEPROM in chunks.
 * It uses EEPROM_WriteBytes(), which handles page boundaries automatically.
 * @note  When using EEPROM_EraseAll in a freeRTOS task,
 * you should set the priority of the task containing EEPROM_EraseAll lower than other tasks such as mobus,...
 */
EEPROM_Status_t EEPROM_EraseAll(uint32_t timeoutMs)
{
    EEPROM_Status_t status;
    uint32_t addr;
    uint16_t i;
    uint16_t len;

    status = EEPROM_SUCCESS;

    /* Fill the buffer with default value 0xFF */
    for (i = 0; i < EEPROM_CHUNK_SIZE; i++)
    {
        buffer[i] = EEPROM_FILL_VALUE;
    }

    addr = 0;

    /* Loop through the entire EEPROM */
    while (addr < EEPROM_SIZE_BYTES)
    {
        len = EEPROM_CHUNK_SIZE;

        /* Ensure we do not write beyond EEPROM size */
        if ((addr + len) > EEPROM_SIZE_BYTES)
        {
            len = (uint16_t)(EEPROM_SIZE_BYTES - addr);
        }

        /* Write a chunk of data */
        status = EEPROM_WriteBytes(addr, buffer, len, timeoutMs);
        if (status != EEPROM_SUCCESS)
        {
            return EEPROM_FAIL; /* Return immediately on failure */
        }

        /* Move to the next chunk */
        addr += len;
    }

    return EEPROM_SUCCESS;
}

/* -------------------------------------------------------------------------- */
/* -------------- High-level wrappers (byte/block APIs) --------------------- */
/* -------------------------------------------------------------------------- */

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
EEPROM_Status_t EEPROM_byte_read(uint16_t address, uint8_t *data)
{
    if (data == NULL) return EEPROM_FAIL;
    if (address >= EEPROM_SIZE_BYTES) return EEPROM_FAIL;

    return EEPROM_ReadBytes(address, data, 1, 100);
}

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
EEPROM_Status_t EEPROM_byte_write(uint16_t address, uint8_t data)
{
    if (address >= EEPROM_SIZE_BYTES) return EEPROM_FAIL;

    return EEPROM_WriteBytes(address, &data, 1, 100);
}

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
EEPROM_Status_t EEPROM_byte_erase(uint16_t address)
{
    uint8_t value = 0xFF;

    if (address >= EEPROM_SIZE_BYTES) return EEPROM_FAIL;

    return EEPROM_WriteBytes(address, &value, 1, 100);
}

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
EEPROM_Status_t EEPROM_block_read(uint16_t start_address, uint16_t end_address, uint8_t *data)
{
    EEPROM_Status_t result;
    uint16_t len;

    if (data == NULL) return EEPROM_FAIL;
    if (start_address >= EEPROM_SIZE_BYTES) return EEPROM_FAIL;
    if (end_address >= EEPROM_SIZE_BYTES) return EEPROM_FAIL;
    if (end_address < start_address) return EEPROM_FAIL;

    len = end_address - start_address + 1;
    result = EEPROM_ReadBytes(start_address, data, len, 500);

    return result;
}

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
EEPROM_Status_t EEPROM_block_write(uint16_t start_address, uint16_t end_address, const uint8_t *data)
{
    EEPROM_Status_t result;
    uint16_t len;

    if (data == NULL) return EEPROM_FAIL;
    if (start_address >= EEPROM_SIZE_BYTES) return EEPROM_FAIL;
    if (end_address >= EEPROM_SIZE_BYTES) return EEPROM_FAIL;
    if (end_address < start_address) return EEPROM_FAIL;

    len = end_address - start_address + 1;
    result = EEPROM_WriteBytes(start_address, data, len, 500);

    return result;
}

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
EEPROM_Status_t EEPROM_block_erase(uint16_t start_address, uint16_t end_address)
{
    EEPROM_Status_t result;
    uint16_t len;
    uint16_t i;
    uint16_t chunk;

    if (start_address >= EEPROM_SIZE_BYTES) return EEPROM_FAIL;
    if (end_address >= EEPROM_SIZE_BYTES) return EEPROM_FAIL;
    if (end_address < start_address) return EEPROM_FAIL;

    /* Fill buffer with 0xFF */
    for (i = 0; i < EEPROM_PAGE_SIZE; i++)
    {
        buffer[i] = EEPROM_FILL_VALUE;
    }

    len = end_address - start_address + 1;

    /* Erase in chunks (each <= EEPROM_PAGE_SIZE) */
    while (len > 0)
    {
        chunk = (len > EEPROM_PAGE_SIZE) ? EEPROM_PAGE_SIZE : len;

        result = EEPROM_WriteBytes(start_address, buffer, chunk, 500);
        if (result != EEPROM_SUCCESS)
        {
            return result;
        }

        start_address += chunk;
        len -= chunk;
    }

    return EEPROM_SUCCESS;
}

/* End of file */
