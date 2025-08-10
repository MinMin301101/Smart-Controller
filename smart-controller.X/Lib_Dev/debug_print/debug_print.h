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
#include "uart2.h"
/* Public defines ----------------------------------------------------- */
/* Public macros ------------------------------------------------------ */
#define DEBUG_UART
#define LV_NO_LOG   99
#define LV_FATAL    4
#define LV_ERR      3
#define LV_WAR      2
#define LV_INFOR    1
#define LV_TRACE    0
#define LEVEL_LOG   LV_NO_LOG

#define LV_STR_FATAL    "FATAL"
#define LV_STR_ERR      "ERROR"
#define LV_STR_WAR      "WARNING"
#define LV_STR_INFOR    "INFO"
#define LV_STR_TRACE    "TRACE"

#define GET_LEVEL_STR(lv)((lv) == LV_FATAL ? LV_STR_FATAL : \
                          (lv) == LV_ERR ? LV_STR_ERR : \
                          (lv) == LV_WAR ? LV_STR_WAR : \
                          (lv) == LV_INFOR ? LV_STR_INFOR : \
                          (lv) == LV_TRACE ? LV_STR_TRACE : "UNKNOWN")
    
#ifdef DEBUG_UART
    #define DEBUG_PRINT(lv, fmt, ...) \
        do { \
            if ((lv) >= LEVEL_LOG) { \
                printf("[%s]: " fmt, GET_LEVEL_STR(lv), ##__VA_ARGS__); \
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