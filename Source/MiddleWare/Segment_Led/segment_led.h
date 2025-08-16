/**
* @file       segment_led.h
* @version    1.0.0
* @date       2025-08-07
* @author     MinhLCN
*             
* @brief      
*/

/* Define to prevent recursive inclusion ------------------------------ */
#ifndef __SEGMENT_LED_H
#define __SEGMENT_LED_H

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

#define DS_LAT     LATGbits.LATG6
#define STCP_LAT   LATGbits.LATG7
#define SHCP_LAT   LATGbits.LATG8

#define DS_TRIS    TRISGbits.TRISG6
#define STCP_TRIS  TRISGbits.TRISG7
#define SHCP_TRIS  TRISGbits.TRISG8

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
void segment_led_init(void);
void segment_led_digit(uint8_t digit_row_1, uint8_t digit_row_2, uint8_t col);

#ifdef __cplusplus
}
#endif /* __cplusplus */ 

#endif // __SEGMENT_LED_H
/* End of file -------------------------------------------------------- */