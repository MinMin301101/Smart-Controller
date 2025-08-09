/**
* @file       led_7seg.h
* @version    1.0.0
* @date       2025-08-07
* @author     MinhLCN
*             
* @brief      
*/

/* Define to prevent recursive inclusion ------------------------------ */
#ifndef __LED_7SEG_H
#define __LED_7SEG_H

#ifdef __cplusplus
extern "C" {
#endif

/* Includes ----------------------------------------------------------- */
#include <stdint.h>
#include <xc.h>
/* Public defines ----------------------------------------------------- */
/* Public macros ------------------------------------------------------ */
#define ROW 2
#define COL 4
#define NUM_SHIFT_BIT (ROW*8 - 1)

// Định nghĩa chân điều khiển 74HC595
#define DS_LAT     LATGbits.LATG6
#define STCP_LAT   LATGbits.LATG7
#define SHCP_LAT   LATGbits.LATG8

#define DS_TRIS    TRISGbits.TRISG6
#define STCP_TRIS  TRISGbits.TRISG7
#define SHCP_TRIS  TRISGbits.TRISG8

// Định nghĩa GPIO điều khiển cột (4 cột)
#define LED1_LAT LATBbits.LATB15
#define LED2_LAT LATBbits.LATB14
#define LED3_LAT LATAbits.LATA7
#define LED4_LAT LATAbits.LATA10

#define LED1_TRIS TRISBbits.TRISB15
#define LED2_TRIS TRISBbits.TRISB14
#define LED3_TRIS TRISAbits.TRISA7
#define LED4_TRIS TRISAbits.TRISA10

/* Public enumerate/structure ----------------------------------------- */
/* Public variables --------------------------------------------------- */
/* Public function prototypes ----------------------------------------- */
void led7seg_init(void);
void led7seg_update(uint8_t row1[COL], uint8_t row2[COL]);
void led7seg_scan(void);

#ifdef __cplusplus
}
#endif /* __cplusplus */ 

#endif // __LED_7SEG_H
/* End of file -------------------------------------------------------- */