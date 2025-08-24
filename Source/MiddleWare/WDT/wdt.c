/**
* @file       wdt.c
* @version    1.0.0
* @date       2025-08-23
* @author     MinhLCN
* @brief      
*/

/* Includes ----------------------------------------------------------- */
#include "wdt.h"
#include "FreeRTOS.h"
#include "timers.h"
#include "watchdog.h"

/* Private defines ---------------------------------------------------- */
/* Private macros ----------------------------------------------------- */
/* Private enumerate/structure ---------------------------------------- */
/* Private variables -------------------------------------------------- */

static TimerHandle_t xWdtTimer = NULL;

/* Private function prototypes ---------------------------------------- */

static void vWDT_TimerCallback(TimerHandle_t xTimer);

/* Public variables --------------------------------------------------- */
/* Private function definitions --------------------------------------- */

static void vWDT_TimerCallback(TimerHandle_t xTimer)
{
    (void)xTimer;
    WATCHDOG_TimerClear();   // Refresh hardware watchdog
    // printf("WDT refreshed!\r\n");
}

/* Function definitions ----------------------------------------------- */

/**
 * @brief Initialize and start the Watchdog refresh timer.
 *
 * This function creates a FreeRTOS software timer that will
 * automatically refresh (clear) the hardware watchdog (WDT)
 * at the specified interval.
 *
 * @param refresh_ms Refresh interval in milliseconds.
 *                   Must be less than the hardware WDT timeout.
 */
void WDT_Init(uint32_t refresh_ms)
{
    // Delete previous timer if it exists
    if (xWdtTimer != NULL)
    {
        xTimerStop(xWdtTimer, 0);
        xTimerDelete(xWdtTimer, 0);
        xWdtTimer = NULL;
    }

    // Create a new software timer
    xWdtTimer = xTimerCreate(
        "WDT_Timer",
        pdMS_TO_TICKS(refresh_ms),
        pdTRUE,       // Auto-reload
        (void *)0,
        vWDT_TimerCallback
    );

    // Start the timer if creation was successful
    if (xWdtTimer != NULL)
    {
        xTimerStart(xWdtTimer, 0);
    }
}

/**
 * @brief Change the watchdog refresh period at runtime.
 *
 * This function updates the FreeRTOS software timer period
 * without deleting and recreating the timer.
 *
 * @param refresh_ms New refresh interval in milliseconds.
 *                   Must be less than the hardware WDT timeout.
 */
void WDT_ChangePeriod(uint32_t refresh_ms)
{
    if (xWdtTimer != NULL)
    {
        xTimerChangePeriod(xWdtTimer, pdMS_TO_TICKS(refresh_ms), 0);
    }
}

/* End of file -------------------------------------------------------- */