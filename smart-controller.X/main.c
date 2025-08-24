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
#include "GPIO_Wrapper.h"
#include "wdt.h"

TaskHandle_t xHandleTaskClockDisplay;
TaskHandle_t xHandleTaskTempDisplay;
TaskHandle_t xHandleTaskModbus_03_06;
TaskHandle_t xHandleTaskModbus_06;
TaskHandle_t xHandleTaskModbus_0x10;
TaskHandle_t xHandleTaskEEPROM_TestTask;

volatile uint16_t temp = 0;
void TMR5_CallBack(void)
{
    static uint8_t row_1[4] = {0};
    static uint8_t row_2[4] = {0};
    static uint8_t col = 0;
    // Code chạy mỗi 1ms
    row_2[0] = temp / 1000;
    row_2[1] = (temp % 1000) / 100 ;
    row_2[2] = (temp % 100) / 10;
    row_2[3] = (temp % 100) % 10;
    segment_led_digit(row_1[col], row_2[col], col);
    col = (col + 1) % 4;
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
    TickType_t xLastWakeTime;
    const TickType_t xFrequency = pdMS_TO_TICKS(10);
    xLastWakeTime = xTaskGetTickCount();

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
        vTaskDelayUntil(&xLastWakeTime, xFrequency);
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
    uint8_t *val;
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
    TickType_t xLastWakeTime;
    const TickType_t xFrequency = pdMS_TO_TICKS(10);
    xLastWakeTime = xTaskGetTickCount();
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
        vTaskDelayUntil(&xLastWakeTime, xFrequency);
    }
}

void vMonitorTask(void *pvParameters)
{
    TickType_t xLastWakeTime;
    const TickType_t xFrequency = pdMS_TO_TICKS(10);
    xLastWakeTime = xTaskGetTickCount();

    for(;;)
    {
        
        UBaseType_t idleWatermark = uxTaskGetStackHighWaterMark(xTaskGetIdleTaskHandle());
        UBaseType_t taskModbus_03_06Watermark = uxTaskGetStackHighWaterMark(xHandleTaskModbus_03_06);
        UBaseType_t taskEEPROM_TestTaskWatermark = uxTaskGetStackHighWaterMark(xHandleTaskEEPROM_TestTask);

        // printf("Idle stack left: %u words\r\n", idleWatermark);
        // printf("taskModbus_03_06 stack left: %u words\r\n", taskModbus_03_06Watermark);
        // printf("taskEEPROM_TestTask stack left: %u words\r\n", taskEEPROM_TestTaskWatermark);

        vTaskDelayUntil(&xLastWakeTime, xFrequency);
    }
}

typedef struct 
{
    uint16_t speed;
    uint8_t  temperature;
    uint8_t  light_status;
} DisplayInformations_T;

QueueHandle_t queue_handle_1;

/*******************************************************************************************************************//**
 * @brief   Sender Task – sends data to queue every 10 ms
 **********************************************************************************************************************/
void Sender_Task(void *pvParameters)
{
    TickType_t xLastWakeTime;
    const TickType_t xFrequency = pdMS_TO_TICKS(10);
    DisplayInformations_T txData = {0};

    xLastWakeTime = xTaskGetTickCount();

    for(;;)
    {
        txData.speed++;
        txData.temperature = (uint8_t)(txData.speed % 100);
        txData.light_status = (txData.speed % 2);

        xQueueSend(queue_handle_1, &txData, 0);

        vTaskDelayUntil(&xLastWakeTime, xFrequency);
    }
}

/*******************************************************************************************************************//**
 * @brief   Receiver Task – receives data from queue every 10 ms
 **********************************************************************************************************************/
void Receiver_Task(void *pvParameters)
{
    TickType_t xLastWakeTime;
    const TickType_t xFrequency = pdMS_TO_TICKS(10);
    DisplayInformations_T rxData;

    xLastWakeTime = xTaskGetTickCount();

    for(;;)
    {
        if (xQueueReceive(queue_handle_1, &rxData, 0) == pdPASS)
        {
            // printf("Receiver: speed=%d, temp=%d, light=%d\n",
            //        rxData.speed, rxData.temperature, rxData.light_status);
        }

        vTaskDelayUntil(&xLastWakeTime, xFrequency);
    }
}

QueueHandle_t queue_handle_2;

/*******************************************************************************************************************//**
 * @brief   Sender Task – sends data to queue every 10 ms
 **********************************************************************************************************************/
void Sender_Task_2(void *pvParameters)
{
    TickType_t xLastWakeTime;
    const TickType_t xFrequency = pdMS_TO_TICKS(10);
    DisplayInformations_T txData = {0};

    xLastWakeTime = xTaskGetTickCount();

    for(;;)
    {
        txData.speed++;
        txData.temperature = (uint8_t)(txData.speed % 100);
        txData.light_status = (txData.speed % 2);

        xQueueSend(queue_handle_2, &txData, 0);

        vTaskDelayUntil(&xLastWakeTime, xFrequency);
    }
}

/*******************************************************************************************************************//**
 * @brief   Receiver Task – receives data from queue every 10 ms
 **********************************************************************************************************************/
void Receiver_Task_2(void *pvParameters)
{
    TickType_t xLastWakeTime;
    const TickType_t xFrequency = pdMS_TO_TICKS(10);
    DisplayInformations_T rxData;

    xLastWakeTime = xTaskGetTickCount();

    for(;;)
    {
        if (xQueueReceive(queue_handle_2, &rxData, 0) == pdPASS)
        {
            // printf("Receiver: speed=%d, temp=%d, light=%d\n",
            //        rxData.speed, rxData.temperature, rxData.light_status);
        }

        vTaskDelayUntil(&xLastWakeTime, xFrequency);
    }
}

/*******************************************************************************************************************//**
 * @brief   Kernel object initialization (tasks, queues, semaphores…)
 * @param   None
 * @retval  None
 **********************************************************************************************************************/
void Kernel_Object_init (void)
{
    BaseType_t ret;

    /************** task creation ****************************/

    ret = xTaskCreate(Sender_Task, "Sender_Task", 512, NULL, 1, NULL);
    if (pdPASS != ret)
    {
        /* WAIT_LOOP */
        while (1)
        {
            /* Failed! Task cannot be created. */
        }
    }

    ret = xTaskCreate(Receiver_Task, "Receiver_Task", 512, NULL, 1, NULL);
    if (pdPASS != ret)
    {
        /* WAIT_LOOP */
        while (1)
        {
            /* Failed! Task cannot be created. */
        }
    }

    ret = xTaskCreate(Sender_Task_2, "Sender_Task_2", 512, NULL, 1, NULL);
    if (pdPASS != ret)
    {
        /* WAIT_LOOP */
        while (1)
        {
            /* Failed! Task cannot be created. */
        }
    }

    ret = xTaskCreate(Receiver_Task_2, "Receiver_Task_2", 512, NULL, 1, NULL);
    if (pdPASS != ret)
    {
        /* WAIT_LOOP */
        while (1)
        {
            /* Failed! Task cannot be created. */
        }
    }

    /************** semaphore creation ***********************/
    /* (Not used) */

    /************** queue creation ***************************/
    queue_handle_1 = xQueueCreate(5, sizeof(DisplayInformations_T));
    if (queue_handle_1 == NULL)
    {
        /* Failed! Queue cannot be created. */
        while (1);
    }

    queue_handle_2 = xQueueCreate(5, sizeof(DisplayInformations_T));
    if (queue_handle_2 == NULL)
    {
        /* Failed! Queue cannot be created. */
        while (1);
    }

    /************** software timer creation ******************/
    /* (Not used) */

    /************** event groups creation ********************/
    /* (Not used) */

    /************** stream buffer creation *******************/
    /* (Not used) */

    /************** message buffer creation ******************/
    /* (Not used) */

} /* End of function Kernel_Object_init() */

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
    Kernel_Object_init();

    // Create task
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
