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
#include "debug_print.h"
#include "FreeRTOS.h"
#include "task.h"
#include "queue.h"
#include "croutine.h"
#include "semphr.h"
#include "modbus_rtu.h"
#include "eeprom.h"

volatile uint8_t hours = 00, minutes = 0, seconds = 0, tick = 0;
volatile uint16_t temp = 0;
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

void vTaskTempDisplay(void *pvParameters) {
    uint8_t row_1[4] = {0};
    uint8_t row_2[4] = {0};
    uint8_t col = 0;
    TickType_t lastWake = xTaskGetTickCount();

    for (;;) {
        row_2[0] = temp / 1000;
        row_2[1] = temp / 100;
        row_2[2] = (temp % 100) / 10;
        row_2[3] = (temp % 100) % 10;
        led_7seg_digit(row_1[col], row_2[col], col);
        col = (col + 1) % 4;
        vTaskDelayUntil(&lastWake, pdMS_TO_TICKS(1));
    }
}

// =======================
// Modbus context & buffers
// =======================
static ModbusRTU modbus1;

// =======================
// Task: Modbus Master test
// =======================
void vTaskModbusMaster(void *pvParameters)
{
    uint8_t frame[8];
    uint16_t data = 0;
    for (;;) {
        uint8_t len = Modbus_BuildRequest(frame, 1, 0x03, 0x0000, 1);
        // DEBUG_PRINT(LV_TRACE ,"Master: Sending request...\n\r");
        Modbus_SendFrame(&modbus1, frame, len, pdMS_TO_TICKS(1000));

        if (xSemaphoreTake(modbus1.rx_semaphore, pdMS_TO_TICKS(500)) == pdTRUE) {
             if (Modbus_ParseResponse(modbus1.rx_buffer, modbus1.rx_index, &data)) {
                temp = data;
                //  DEBUG_PRINT(LV_INFOR ,"Master: Received data = %d\n\r", data);
             }
             else {
                 DEBUG_PRINT(LV_ERR ,"Master: CRC error!\n\r");
             }
        }
        else {
            DEBUG_PRINT(LV_ERR ,"Master: Timeout waiting for response!\n\r");
        }
        vTaskDelay(pdMS_TO_TICKS(1000));
    }
}

// Địa chỉ bắt đầu trong EEPROM để test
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
        printf("\r\n=== EEPROM TEST START ===\r\n");

        // /* --- Ghi dữ liệu --- */
        len = (uint16_t)strlen(test_str) + 1; // +1 để lưu null terminator
        res = EEPROM_WritePage(TEST_ADDR, (const uint8_t *)test_str, len, 1000);
        if (res != EEPROM_OK)
        {
            printf("EEPROM write failed!\r\n");
        }
        else
        {
            printf("EEPROM write OK\r\n");
        }

        /* --- Delay cho EEPROM hoàn tất (nếu chưa ACK polling) --- */
        // vTaskDelay(pdMS_TO_TICKS(5));

        /* --- Đọc dữ liệu --- */
        memset(read_buf, 0, sizeof(read_buf));
        res = EEPROM_ReadBytes(TEST_ADDR, (uint8_t *)read_buf, len, 1000);
        if (res != EEPROM_OK)
        {
            printf("EEPROM read failed!\r\n");
        }
        else
        {
            printf("EEPROM read OK: %s\r\n", read_buf);
        }

        /* Test loop mỗi 2s */
        vTaskDelay(pdMS_TO_TICKS(2000));
    }
}

#define SLAVE_I2C_GENERIC_RETRY_MAX           100
#define SLAVE_I2C_GENERIC_DEVICE_TIMEOUT      50   // define slave timeout 

#define MCHP24AA512_RETRY_MAX       100  // define the retry count
#define MCHP24AA512_ADDRESS         0x50 // slave device address
#define MCHP24AA512_DEVICE_TIMEOUT  50   // define slave timeout 

uint8_t MCHP24AA512_Read(
                                uint16_t address,
                                uint8_t *pData,
                                uint16_t nCount)
{
    volatile I2C1_MESSAGE_STATUS status = I2C1_MESSAGE_PENDING;
    uint8_t     writeBuffer[3];
    uint16_t    retryTimeOut, slaveTimeOut;
    uint16_t    counter;
    uint8_t     *pD;

    pD = pData;
    DEBUG_PRINT(LV_TRACE ,"START READ\n\r");
    for (counter = 0; counter < nCount; counter++)
    {
        DEBUG_PRINT(LV_TRACE ,"START READ - for\n\r");
        // build the write buffer first
        // starting address of the EEPROM memory
        writeBuffer[0] = (address >> 8);                // high address
        writeBuffer[1] = (uint8_t)(address);            // low low address

        // Now it is possible that the slave device will be slow.
        // As a work around on these slaves, the application canIFS1bits.MI2C1IF = 0;
        // retry sending the transaction
        retryTimeOut = 0;
        slaveTimeOut = 0;

        while(status != I2C1_MESSAGE_FAIL)
        {
            DEBUG_PRINT(LV_TRACE ,"status != I2C1_MESSAGE_FAIL\n\r");
            // write one byte to EEPROM (2 is the count of bytes to write)
            I2C1_MasterWrite(    writeBuffer,
                                    2,
                                    MCHP24AA512_ADDRESS,
                                    &status);

            // wait for the message to be sent or status has changed.
            while(status == I2C1_MESSAGE_PENDING)
            {
                DEBUG_PRINT(LV_TRACE ,"status == I2C1_MESSAGE_PENDING\n\r");
                // add some delay here

                // timeout checking
                // check for max retry and skip this byte
                if (slaveTimeOut == MCHP24AA512_DEVICE_TIMEOUT)
                    return (0);
                else
                    slaveTimeOut++;
            }

            if (status == I2C1_MESSAGE_COMPLETE)
            {
                DEBUG_PRINT(LV_TRACE ,"status == I2C1_MESSAGE_COMPLETE\n\r");
                break;
            }

            // if status is  I2C1_MESSAGE_ADDRESS_NO_ACK,
            //               or I2C1_DATA_NO_ACK,
            // The device may be busy and needs more time for the last
            // write so we can retry writing the data, this is why we
            // use a while loop here

            // check for max retry and skip this byte
            if (retryTimeOut == MCHP24AA512_RETRY_MAX)
                break;
            else
                retryTimeOut++;
        }

        if (status == I2C1_MESSAGE_COMPLETE)
        {
            DEBUG_PRINT(LV_TRACE ,"status 2 == I2C1_MESSAGE_COMPLETE\n\r");
            // this portion will read the byte from the memory location.
            retryTimeOut = 0;
            slaveTimeOut = 0;

            while(status != I2C1_MESSAGE_FAIL)
            {
                DEBUG_PRINT(LV_TRACE ,"status 2 != I2C1_MESSAGE_FAIL\n\r");
                // write one byte to EEPROM (2 is the count of bytes to write)
                I2C1_MasterRead(     pD,
                                        1,
                                        MCHP24AA512_ADDRESS,
                                        &status);

                // wait for the message to be sent or status has changed.
                while(status == I2C1_MESSAGE_PENDING)
                {
                    DEBUG_PRINT(LV_TRACE ,"status 2 == I2C1_MESSAGE_PENDING\n\r");
                    // add some delay here

                    // timeout checking
                    // check for max retry and skip this byte
                    if (slaveTimeOut == MCHP24AA512_DEVICE_TIMEOUT)
                        return (0);
                    else
                        slaveTimeOut++;
                }

                if (status == I2C1_MESSAGE_COMPLETE)
                {
                    DEBUG_PRINT(LV_TRACE ,"status 3 == I2C1_MESSAGE_COMPLETE\n\r");
                    break;
                }

                // if status is  I2C1_MESSAGE_ADDRESS_NO_ACK,
                //               or I2C1_DATA_NO_ACK,
                // The device may be busy and needs more time for the last
                // write so we can retry writing the data, this is why we
                // use a while loop here

                // check for max retry and skip this byte
                if (retryTimeOut == MCHP24AA512_RETRY_MAX)
                    break;
                else
                    retryTimeOut++;
            }
        }

        // exit if the last transaction failed
        if (status == I2C1_MESSAGE_FAIL)
        {
            return(0);
            break;
        }

        pD++;
        address++;

    }
    return(1);

}

/*
                         Main application
 */
int main(void)
{
    uint8_t pData[13] = {0};

    SYSTEM_Initialize();

    // Init Modbus with static semaphore
    Modbus_Init(READ_SENSOR, &modbus1);

    /* Init EEPROM driver (tạo mutex bên trong) */
    EEPROM_Init();

    // Create task
    // xTaskCreate(vTaskClockDisplay, "Display", 256, NULL, 3, NULL);
    xTaskCreate(vTaskTempDisplay, "Display", 256, NULL, 1, NULL);
    xTaskCreate(vTaskModbusMaster, "Mobus", 512, NULL, 1, NULL);
    xTaskCreate(vEEPROM_TestTask, "EEPROM_Test", 512, NULL, 1, NULL);
    vTaskStartScheduler();

    // MCHP24AA512_Read( TEST_ADDR, pData, 13);
    // for (int i = 0; i < 13; i++)
    // {
    //     printf("%c", pData[i]);
    //     /* code */
    // }
    
    // Should never reach here
    while (1) {
//        DEBUG_PRINT(LV_INFOR ,"hello\n");
    }
    return 1; 
}
/**
 End of File
*/

