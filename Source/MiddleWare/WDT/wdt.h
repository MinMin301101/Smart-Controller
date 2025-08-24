/**
* @file       wdt.h
* @version    1.0.0
* @date       2025-08-23
* @author     MinhLCN
*             
* @brief      
*/

/* Define to prevent recursive inclusion ------------------------------ */
#ifndef __WDT_H
#define __WDT_H

#ifdef __cplusplus
extern "C" {
#endif

/* Includes ----------------------------------------------------------- */\
#include <stdint.h>

/* Public defines ----------------------------------------------------- */
/* Public macros ------------------------------------------------------ */

#define WDT_REFRESH_PERIOD_MS   7000

/* Public enumerate/structure ----------------------------------------- */
/* Public variables --------------------------------------------------- */
/* Public function prototypes ----------------------------------------- */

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
void WDT_Init(uint32_t refresh_ms);

/**
 * @brief Change the watchdog refresh period at runtime.
 *
 * This function updates the FreeRTOS software timer period
 * without deleting and recreating the timer.
 *
 * @param refresh_ms New refresh interval in milliseconds.
 *                   Must be less than the hardware WDT timeout.
 */
void WDT_ChangePeriod(uint32_t refresh_ms);

#ifdef __cplusplus
}
#endif /* __cplusplus */ 

#endif // __WDT_H
/* End of file -------------------------------------------------------- */