/**
* @file       debug_print.h
* @version    1.0.0
* @date       2025-08-08
* @author     MinhLCN
*             
* @brief      
*/

/* Define to prevent recursive inclusion ------------------------------ */
#ifndef __DEBUG_PRINT_H
#define __DEBUG_PRINT_H

#ifdef __cplusplus
extern "C" {
#endif

/* Includes ----------------------------------------------------------- */
#include <stdio.h>
#include "../../mcc_generated_files/uart2.h"
/* Public defines ----------------------------------------------------- */
/* Public macros ------------------------------------------------------ */
#define DEBUG_UART
#define LV_FATAL    4
#define LV_ERR      3
#define LV_WAR      2
#define LV_INFOR    1
#define LV_TRACE    0
#define LEVEL_LOG   LV_ERR

#ifdef DEBUG_UART
    #define DEBUG_PRINT(lv, fmt, ...) \
        do { \
            if ((lv) > LEVEL_LOG) { \
                printf("[%d]: " fmt, (lv), ##__VA_ARGS__); \
            } \
        } while(0)
#else
    #define DEBUG_PRINT(lv, fmt, ...) do {} while(0)
#endif
/* Public enumerate/structure ----------------------------------------- */
/* Public variables --------------------------------------------------- */
/* Public function prototypes ----------------------------------------- */

#ifdef __cplusplus
}
#endif /* __cplusplus */ 

#endif // __DEBUG_PRINT_H
/* End of file -------------------------------------------------------- */