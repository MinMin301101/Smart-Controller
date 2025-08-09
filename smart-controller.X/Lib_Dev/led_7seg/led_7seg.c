/**
* @file       led_7seg.c
* @version    1.0.0
* @date       2025-08-07
* @author     MinhLCN
* @brief      
*/

/* Includes ----------------------------------------------------------- */
#define FCY 40000000UL
#include <libpic30.h>
#include <string.h>
#include "led_7seg.h"
/* Private defines ---------------------------------------------------- */
/* Private macros ----------------------------------------------------- */
/* Private enumerate/structure ---------------------------------------- */
/* Private variables -------------------------------------------------- */
/* Private function prototypes ---------------------------------------- */
static void shiftOut16bit(uint16_t data);
static void enable_column(uint8_t col);
static void disable_column(uint8_t col);
static void disable_All_LEDs(void);
/* Public variables --------------------------------------------------- */
/* Private function definitions --------------------------------------- */
/* Function definitions ----------------------------------------------- */
/* Main function  ----------------------------------------------- */

const uint8_t digit7seg[10] = {
    0b00111111, // 0
    0b00000110, // 1
    0b01011011, // 2
    0b01001111, // 3
    0b01100110, // 4
    0b01101101, // 5
    0b01111101, // 6
    0b00000111, // 7
    0b01111111, // 8
    0b01101111  // 9
};

static void shiftOut16bit(uint16_t data) {
    for (int i = NUM_SHIFT_BIT; i >= 0; i--) {
        SHCP_LAT = 0;
        DS_LAT = (data >> i) & 0x01;
        SHCP_LAT = 1;
    }

    STCP_LAT = 1;
    STCP_LAT = 0;
}

static void enable_column(uint8_t col) {
    switch (col) {
        case 0: LED1_LAT = 1; break;
        case 1: LED2_LAT = 1; break;
        case 2: LED3_LAT = 1; break;
        case 3: LED4_LAT = 1; break;
    }
}

static void disable_column(uint8_t col) {
    switch (col) {
        case 0: LED1_LAT = 0; break;
        case 1: LED2_LAT = 0; break;
        case 2: LED3_LAT = 0; break;
        case 3: LED4_LAT = 0; break;
    }
}

static void disable_All_LEDs(void) {
    LED1_LAT = 0;
    LED2_LAT = 0;
    LED3_LAT = 0;
    LED4_LAT = 0;
}

void led7seg_init(void)
{
    disable_All_LEDs();
}

void led_7seg_digit(uint8_t digit_row_1, uint8_t digit_row_2, uint8_t col) {
    uint16_t data;
    disable_All_LEDs();
    data = (uint16_t)(digit7seg[digit_row_1] << 8) | (digit7seg[digit_row_2]);
    shiftOut16bit(data);
    enable_column(col);
}
/* End of file -------------------------------------------------------- */