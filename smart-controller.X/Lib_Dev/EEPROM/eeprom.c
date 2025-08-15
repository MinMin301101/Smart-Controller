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

#define EEPROM_I2C_ADDRESS_7BIT   0x50
#define EEPROM_PAGE_SIZE          128U

/* Private enumerate/structure ---------------------------------------- */
/* Private variables -------------------------------------------------- */
static uint8_t eeprom_txBuf[EEPROM_PAGE_SIZE + 2];      /* static TX buffer: [addr_hi][addr_lo][data...] */

static SemaphoreHandle_t eeprom_mutex = NULL;           /* Mutex to protect the I2C EEPROM access */

static SemaphoreHandle_t eeprom_done_sem = NULL;        /* Semaphore used to signal EEPROM operation completion */

static volatile I2C1_MESSAGE_STATUS eeprom_last_status; /* Last status set by I2C ISR (volatile because updated in ISR) */

/* Private function prototypes ---------------------------------------- */
static void i2c1_completion_notify_cb(I2C1_MESSAGE_STATUS status);
static I2C1_MESSAGE_STATUS eeprom_wait_for_completion(uint32_t timeoutMs);
static void build_memaddr(uint32_t memAddress, uint8_t *addrBuf);

/* Public variables --------------------------------------------------- */
/* Private function definitions --------------------------------------- */

/* Build EEPROM 16-bit memory address */
static void build_memaddr(uint32_t memAddress, uint8_t *addrBuf)
{
    addrBuf[0] = (uint8_t)((memAddress >> 8) & 0xFF);
    addrBuf[1] = (uint8_t)(memAddress & 0xFF);
}

/* Wait for transaction completion using semaphore */
static I2C1_MESSAGE_STATUS eeprom_wait_for_completion(uint32_t timeoutMs)
{
    if (xSemaphoreTake(eeprom_done_sem, pdMS_TO_TICKS(timeoutMs)) == pdTRUE) {
        return eeprom_last_status; // updated by ISR
    }
    return I2C1_MESSAGE_FAIL; // timeout
}

/* ISR callback called from I2C driver (ISR-context)
   This must be registered via I2C1_SetCompletionCallback(). */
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
    return EEPROM_OK;
}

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
    return EEPROM_OK;
}

EEPROM_Status_t EEPROM_WriteBytes(uint32_t memAddress, const uint8_t *pBuf, uint16_t len, uint32_t timeoutMs)
{
    uint32_t addr;
    uint16_t remaining;
    const uint8_t *p;
    uint16_t pageOffset;
    uint16_t spaceInPage;
    uint16_t toWrite;
    EEPROM_Status_t result;

    if (pBuf == NULL) return EEPROM_FAIL;
    else if (len == 0) return EEPROM_FAIL;

    addr = memAddress;
    remaining = len;
    p = pBuf;
    result = EEPROM_OK;

    while (remaining)
    {
        pageOffset = (uint16_t)(addr % EEPROM_PAGE_SIZE);
        spaceInPage = (uint16_t)(EEPROM_PAGE_SIZE - pageOffset);
        if (remaining < spaceInPage) toWrite = remaining;
        else toWrite = spaceInPage;

        if (EEPROM_WritePage(addr, p, toWrite, timeoutMs) != EEPROM_OK)
        {
            result = EEPROM_FAIL;
            break;
        }

        /* next chunk */
        addr += toWrite;
        p += toWrite;
        remaining -= toWrite;
    }

    return result;
}

/* End of file */
