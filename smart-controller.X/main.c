/**
  Generated main.c file from MPLAB Code Configurator

  @Company
    Microchip Technology Inc.

  @File Name
    main.c

  @Summary
    This is the generated main.c using PIC24 / dsPIC33 / PIC32MM MCUs.

  @Description
    This source file provides main entry point for system initialization and application code development.
    Generation Information :
        Product Revision  :  PIC24 / dsPIC33 / PIC32MM MCUs - 1.171.5
        Device            :  dsPIC33EP64MC506
    The generated drivers are tested against the following:
        Compiler          :  XC16 v2.10
        MPLAB 	          :  MPLAB X v6.05
*/

/*
    (c) 2020 Microchip Technology Inc. and its subsidiaries. You may use this
    software and any derivatives exclusively with Microchip products.

    THIS SOFTWARE IS SUPPLIED BY MICROCHIP "AS IS". NO WARRANTIES, WHETHER
    EXPRESS, IMPLIED OR STATUTORY, APPLY TO THIS SOFTWARE, INCLUDING ANY IMPLIED
    WARRANTIES OF NON-INFRINGEMENT, MERCHANTABILITY, AND FITNESS FOR A
    PARTICULAR PURPOSE, OR ITS INTERACTION WITH MICROCHIP PRODUCTS, COMBINATION
    WITH ANY OTHER PRODUCTS, OR USE IN ANY APPLICATION.

    IN NO EVENT WILL MICROCHIP BE LIABLE FOR ANY INDIRECT, SPECIAL, PUNITIVE,
    INCIDENTAL OR CONSEQUENTIAL LOSS, DAMAGE, COST OR EXPENSE OF ANY KIND
    WHATSOEVER RELATED TO THE SOFTWARE, HOWEVER CAUSED, EVEN IF MICROCHIP HAS
    BEEN ADVISED OF THE POSSIBILITY OR THE DAMAGES ARE FORESEEABLE. TO THE
    FULLEST EXTENT ALLOWED BY LAW, MICROCHIP'S TOTAL LIABILITY ON ALL CLAIMS IN
    ANY WAY RELATED TO THIS SOFTWARE WILL NOT EXCEED THE AMOUNT OF FEES, IF ANY,
    THAT YOU HAVE PAID DIRECTLY TO MICROCHIP FOR THIS SOFTWARE.

    MICROCHIP PROVIDES THIS SOFTWARE CONDITIONALLY UPON YOUR ACCEPTANCE OF THESE
    TERMS.
*/

/**
  Section: Included Files
*/
#include "mcc_generated_files/system.h"
#include "mcc_generated_files/pin_manager.h"
#include "Lib_Dev/led_7seg/led_7seg.h"
#include "mcc_generated_files/uart2.h"
#include "Lib_Dev/debug_print/debug_print.h"
#define FCY 40000000UL
#include <libpic30.h>

volatile uint16_t count = 0;
volatile uint8_t tictac = 0;
volatile uint8_t seconds = 0;
volatile uint8_t minutes = 0;
volatile uint8_t hour = 0;

void __attribute__ ((weak)) TMR1_CallBack(void)
{
    // Add your custom callback code here
    count++;
    if(count >= 10)
    {
        count = 0;
        tictac++;
        if(tictac >= 100)
        {
            tictac = 0;
            seconds++;
            if (seconds >= 60)
            {
                seconds = 0;
                minutes++;
                if (minutes >= 60)
                {
                    minutes = 0;
                    hour++;
                    if (hour >= 24)
                    {
                        hour = 0;
                    }
                }
            }
        }
    }
}

/*
                         Main application
 */
int main(void)
{
    uint8_t row1[COL] = {0};
    uint8_t row2[COL] = {0};
    // initialize the device
    SYSTEM_Initialize();
    led7seg_init();
    while (1)
    {
        // Add your application code
//        DEBUG_PRINT(LV_FATAL ,"Hello Tran Van Ly!\n\r");
//        __delay_ms(1000);
        row1[0] = hour / 10;
        row1[1] = hour % 10;
        row1[2] = minutes / 10;
        row1[3] = minutes % 10;
        row2[0] = seconds / 10;
        row2[1] = seconds % 10;
        row2[2] = tictac / 10;
        row2[3] = tictac % 10;
        led7seg_update(row1,row2);
        led7seg_scan();
    }
    return 1; 
}
/**
 End of File
*/

