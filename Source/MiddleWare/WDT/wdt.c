/**
* @file       wdt.c
* @version    1.0.0
* @date       2025-08-23
* @author     MinhLCN
* @brief      Watchdog refresh using Timer2 ISR
*/

/* Includes ----------------------------------------------------------- */
#include "wdt.h"
#include "tmr2.h"
#include "watchdog.h"

/* Private variables -------------------------------------------------- */
static uint16_t wdt_refresh_period_ms = 100;   // default refresh every 100ms
static uint16_t wdt_counter = 0;

/* Private function prototypes ---------------------------------------- */
static void WDT_Timer2Callback(void);

/* Function definitions ----------------------------------------------- */

/**
 * @brief Initialize watchdog refresh using Timer2
 *
 * Configure Timer2 to generate periodic interrupts.
 * In each interrupt, the hardware watchdog (WDT) is cleared
 * before the timeout expires.
 *
 * @param refresh_ms Refresh interval in milliseconds
 *                   (must be < WDT timeout, e.g., < 8000 ms).
 */
void WDT_Init(uint16_t refresh_ms)
{
    if (refresh_ms == 0 || refresh_ms >= 8000)
    {
        refresh_ms = 100; // safe default
    }

    wdt_refresh_period_ms = refresh_ms;
    wdt_counter = 0;

    // Set Timer2 interrupt callback
    TMR2_SetInterruptHandler(WDT_Timer2Callback);

    // Start Timer2
    TMR2_Start();
}

/**
 * @brief Timer2 ISR callback for WDT refresh
 *
 * This function is called every 1 ms (Timer2 period).
 * It counts elapsed ms and refreshes watchdog when
 * wdt_refresh_period_ms is reached.
 */
static void WDT_Timer2Callback(void)
{
    wdt_counter++;

    if (wdt_counter >= wdt_refresh_period_ms)
    {
        wdt_counter = 0;
        WATCHDOG_TimerClear();   // Refresh hardware WDT
        // printf("WDT refreshed!\r\n");
    }
}

/* End of file -------------------------------------------------------- */
