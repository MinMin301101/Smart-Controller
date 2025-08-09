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
uint8_t s_row1[COL] = {0};
uint8_t s_row2[COL] = {0};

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

void led7seg_update(uint8_t row1[COL], uint8_t row2[COL])
{
   memcpy(s_row1, row1, COL);
   memcpy(s_row2, row2, COL);
}

void led7seg_scan() {
    uint8_t digit_1 = 0;
    uint8_t digit_2 = 0;
    uint16_t data = 0;
    
    for (uint8_t col = 0; col < COL; col++) {
        digit_1 = s_row1[col];
        digit_2 = s_row2[col];
        data = (uint16_t)(digit7seg[digit_1] << 8) | (digit7seg[digit_2]);
        shiftOut16bit(data);
        enable_column(col);
        __delay_us(100);
        disable_column(col);
    }
}
/* End of file -------------------------------------------------------- */