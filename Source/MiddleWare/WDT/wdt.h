/**
* @file       wdt.h
* @version    1.0.0
* @date       2025-08-23
* @author     MinhLCN
* @brief      Watchdog refresh interface
*/

/* Define to prevent recursive inclusion ------------------------------ */
#ifndef WDT_H
#define WDT_H

#ifdef __cplusplus
extern "C" {
#endif

/* Includes ----------------------------------------------------------- */\
#include <stdint.h>

/* Public defines ----------------------------------------------------- */
/* Public macros ------------------------------------------------------ */

#define WDT_REFRESH_PERIOD_MS   1000

/* Public enumerate/structure ----------------------------------------- */
/* Public variables --------------------------------------------------- */
/* Public function prototypes ----------------------------------------- */

/**
 * @brief Initialize watchdog refresh
 * @param refresh_ms Refresh period (ms), must be < WDT timeout
 */
void WDT_Init(uint16_t refresh_ms);

#ifdef __cplusplus
}
#endif

#endif /* WDT_H */
