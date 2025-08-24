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
#include "segment_led.h"
#include "debug_print.h"
#include "FreeRTOS.h"
#include "task.h"
#include "semphr.h"
#include "modbus_rtu.h"
#include "eeprom.h"
#define FCY 40000000UL
#include <libpic30.h>
#include "GPIO_Wrapper.h"
#include "wdt.h"

TaskHandle_t xHandleTaskClockDisplay;
TaskHandle_t xHandleTaskTempDisplay;
TaskHandle_t xHandleTaskModbus_03_06;
TaskHandle_t xHandleTaskModbus_06;
TaskHandle_t xHandleTaskModbus_0x10;
TaskHandle_t xHandleTaskEEPROM_TestTask;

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
        segment_led_digit(row_1[col], row_2[col], col);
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

volatile uint16_t temp = 0;
void vTaskTempDisplay(void *pvParameters) {
    uint8_t row_1[4] = {0};
    uint8_t row_2[4] = {0};
    uint8_t col = 0;
    TickType_t lastWake = xTaskGetTickCount();

    for (;;) {
        row_2[0] = temp / 1000;
        row_2[1] = (temp % 1000) / 100 ;
        row_2[2] = (temp % 100) / 10;
        row_2[3] = (temp % 100) % 10;
        segment_led_digit(row_1[col], row_2[col], col);
        col = (col + 1) % 4;
        vTaskDelayUntil(&lastWake, pdMS_TO_TICKS(1));
    }
}


// =======================
// Task: Modbus Master test function 03
// =======================
void vTaskModbus_03_06(void *pvParameters)
{
    ModbusStatus_t result;
    uint16_t quantity = 1;
    uint16_t data;
    int val = 1000;
    uint16_t val_array[5] = { 0, 1, 2, 3, 4};
    uint8_t count = 0;

    for (;;) {

        // if (count == sizeof(val_array)/sizeof(uint16_t))
        // {
        //     count = 0;
        // }
        // val = val_array[count++];
        // temp = val;
        // printf("\r\nWrite = %d\r\n", val);
        // result = Modbus_RTU_write_Single_Holding_Register(1, 0x0001, &val);
        // vTaskDelay(pdMS_TO_TICKS(10));

        result = Modbus_RTU_read_Holding_Registers(1, 0x0000, quantity, &data);
        temp = data;
        // printf("\r\nRead = %d\r\n", data);
        vTaskDelay(pdMS_TO_TICKS(1000));
    }
}

// =======================
// Task: Modbus Master test function 06
// =======================
void vTaskModbus_06(void *pvParameters)
{
    ModbusStatus_t result;
    uint16_t val;
    uint16_t val_array[5] = { 0, 1, 2, 3, 4};
    uint8_t count = 0;

    for (;;) {
        if (count == sizeof(val_array)/sizeof(uint16_t))
        {
            count = 0;
        }
        val = val_array[count++];
        temp = val;
        printf("\r\nWrite = %d\r\n", val);
        result = Modbus_RTU_write_Single_Holding_Register(1, 0x0004, &val);
        vTaskDelay(pdMS_TO_TICKS(1000));
    }
}

// =======================
// Task: Modbus Master test function 0x10
// =======================
void vTaskModbus_0x10(void *pvParameters)
{
    ModbusStatus_t result;
    uint8_t quantity = 2;
    uint16_t *val;
    uint16_t val_array[5][5] = { {0 , 0}, {1 , 1}, {2 , 2}, {3 , 3}, {4, 4}};
    uint16_t data[2];
    uint8_t count = 0;

    for (;;) {
        if (count == 5)
        {
            count = 0;
        }
        val = val_array[count++];
        for (int i = 0; i < quantity; i++)
        {
            printf("\r\nWrite[%d] = %d\t", i, *(val + i));
        }
        result = Modbus_RTU_write_Multiple_Holding_Registers(1, 0x0004, quantity, val);
        vTaskDelay(pdMS_TO_TICKS(10));

        result = Modbus_RTU_read_Holding_Registers(1, 0x0004, quantity, data);
        temp = data[0];
        for (int j = 0; j < quantity; j++)
        {
            printf("\r\nRead[%d] = %d \t", j, data[j]);
        }
        vTaskDelay(pdMS_TO_TICKS(1000));
    }
}

#define TEST_ADDR  0x0010

static void vEEPROM_TestTask(void *pvParameters)
{
    const char test_str[] = "Hello EEPROM!";
    char read_buf[sizeof(test_str)];
    EEPROM_Status_t res;
    uint16_t len;
    
    (void) pvParameters;

    for (;;)
    {
        // printf("\r\n=== EEPROM TEST START ===\r\n");

        /* --- Write data --- */
        len = (uint16_t)strlen(test_str) + 1;
        res = EEPROM_WriteBytes(TEST_ADDR, (const uint8_t *)test_str, len, 1000);
        // res = EEPROM_EraseAll(1000);
        if (res != EEPROM_SUCCESS)
        {
            // printf("EEPROM write failed!\r\n");
        }
        else
        {
            // printf("EEPROM write OK\r\n");
        }

        /* --- Read data --- */
        memset(read_buf, 0, sizeof(read_buf));
        res = EEPROM_ReadBytes(TEST_ADDR, (uint8_t *)read_buf, len, 1000);
        if (res != EEPROM_SUCCESS)
        {
            // printf("EEPROM read failed!\r\n");
        }
        else
        {
            // printf("EEPROM read OK: %s\r\n", read_buf);
        }

        vTaskDelay(pdMS_TO_TICKS(1000));
    }
}

void vMonitorTask(void *pvParameters)
{
    for(;;)
    {
        UBaseType_t idleWatermark = uxTaskGetStackHighWaterMark(xTaskGetIdleTaskHandle());
        // UBaseType_t taskClockDisplayWatermark = uxTaskGetStackHighWaterMark(xHandleTaskClockDisplay);
        UBaseType_t taskTempDisplayWatermark = uxTaskGetStackHighWaterMark(xHandleTaskTempDisplay);
        UBaseType_t taskModbus_03_06Watermark = uxTaskGetStackHighWaterMark(xHandleTaskModbus_03_06);
        UBaseType_t taskEEPROM_TestTaskWatermark = uxTaskGetStackHighWaterMark(xHandleTaskEEPROM_TestTask);

        printf("Idle stack left: %u words\r\n", idleWatermark);
        // printf("taskClockDisplay stack left: %u words\r\n", taskClockDisplayWatermark);
        printf("taskTempDisplay stack left: %u words\r\n", taskTempDisplayWatermark);
        printf("taskModbus_03_06 stack left: %u words\r\n", taskModbus_03_06Watermark);
        printf("taskEEPROM_TestTask stack left: %u words\r\n", taskEEPROM_TestTaskWatermark);

        vTaskDelay(pdMS_TO_TICKS(5000));
    }
}

/*
                         Main application
 */
int main(void)
{
    uint16_t value[4] = {0};
    SYSTEM_Initialize();
    WDT_Init(WDT_REFRESH_PERIOD_MS);
    Modbus_Init();
    EEPROM_Init();

    // Create task
    // xTaskCreate(vTaskClockDisplay, "Display", configMINIMAL_STACK_SIZE, NULL, 1, &xHandleTaskClockDisplay);
    xTaskCreate(vTaskTempDisplay, "Display", configMINIMAL_STACK_SIZE, NULL, 1, &xHandleTaskTempDisplay);
    xTaskCreate(vTaskModbus_03_06, "Test_func_03_06", configMINIMAL_STACK_SIZE, NULL, 1, &xHandleTaskModbus_03_06);
    // xTaskCreate(vTaskModbus_06, "Test_func_06", 512, NULL, 1, &xHandleTaskModbus_06);
    // xTaskCreate(vTaskModbus_0x10, "Test_func_0x10", 512, NULL, 1, &xHandleTaskModbus_0x10);
    xTaskCreate(vEEPROM_TestTask, "EEPROM_Test", configMINIMAL_STACK_SIZE, NULL, 1, &xHandleTaskEEPROM_TestTask);
    xTaskCreate(vMonitorTask, "Monitor", 512, NULL, 1, NULL);
    vTaskStartScheduler();

    // Should never reach here
    while (1) {
    }
    return 1; 
}
/**
 End of File
*/
