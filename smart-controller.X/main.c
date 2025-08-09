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
#include "system.h"
#include "pin_manager.h"
#include "led_7seg.h"
#include "uart2.h"
#include "debug_print.h"
#include "FreeRTOS.h"
#include "task.h"
#include "queue.h"
#include "croutine.h"

void vTask1(void *pvParameters) {
    while(1) {
        DEBUG_PRINT( LV_INFOR, "Task 1 is running!\n\r");
        vTaskDelay(1000);
    }
}

void vTask2(void *pvParameters) {
    while(1) {
        DEBUG_PRINT( LV_INFOR, "Task 2 is running!\n\r");
        vTaskDelay(1000);
    }
}

volatile uint8_t hours = 00, minutes = 0, seconds = 0, tick = 0;

void vTaskClockDisplay(void *pvParameters) {
    uint8_t row_1[4];
    uint8_t row_2[4];
    uint8_t col = 0;
    static uint16_t ms_count = 0;
    TickType_t lastWake = xTaskGetTickCount();

    for (;;) {
        row_1[0] = hours / 10;
        row_1[1] = hours % 10;
        row_1[2] = minutes / 10;
        row_1[3] = minutes % 10;
        row_2[0] = seconds / 10;
        row_2[1] = seconds % 10;
        row_2[2] = tick / 10;
        row_2[3] = tick % 10;
        led_7seg_digit(row_1[col], row_2[col], col);
        col = (col + 1) % 4;

        ms_count += 1;
        if (ms_count >= 10) {
          ms_count = 0;
          tick++;
          if (tick >= 100) {
              tick = 0;
              seconds++;
              if (seconds >= 60) { seconds = 0; minutes++; }
              if (minutes >= 60) { minutes = 0; hours++; }
              if (hours >= 24)   { hours = 0; }
          }
        }

        vTaskDelayUntil(&lastWake, pdMS_TO_TICKS(1));
    }
}

/*
                         Main application
 */
int main(void)
{
    SYSTEM_Initialize();
    // Create task
    xTaskCreate(vTask1, "T1", 256, NULL, 2, NULL);
    xTaskCreate(vTask2, "T2", 256, NULL, 1, NULL);
    xTaskCreate(vTaskClockDisplay, "Display", 256, NULL, 3, NULL);
    vTaskStartScheduler();
    
    // Should never reach here
    while (1) {
        
    }
    return 1; 
}
/**
 End of File
*/

