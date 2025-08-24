/**
* @file       GPIO_Wrapper.h
* @version    1.0.0
* @date       2025-08-23
* @author     MinhLCN
*             
* @brief      
*/

/* Define to prevent recursive inclusion ------------------------------ */
#ifndef __GPIO_WRAPPER_H
#define __GPIO_WRAPPER_H

#ifdef __cplusplus
extern "C" {
#endif

/* Includes ----------------------------------------------------------- */
#include <stdint.h>
/* Public defines ----------------------------------------------------- */
/* Public macros ------------------------------------------------------ */
/* Public enumerate/structure ----------------------------------------- */
typedef enum {
    PIN_MENU_BTN,
    PIN_UP_BTN,
    PIN_DOWN_BTN,
    PIN_MODE_BTN,
    PIN_OUT1_12V,
    PIN_OUT2_12V,
    PIN_OUT3_220V,
    PIN_OUT4_220V,
    PIN_CTRL_HEATING,
    PIN_CTRL_HOT_FAN,
    PIN_CTRL_COLD_FAN,
    PIN_BUZZ,
    PIN_IN1_HIGH_VOLT,
    PIN_IN2_LOW_VOLT,
    PIN_IN3_DOOR_STATUS,
    PIN_IN4_HEATING_STATUS,
    PIN_CTR_EEV_1,
    PIN_CTR_EEV_2,
    PIN_CTR_EEV_3,
    PIN_CTR_EEV_4,
    PIN_EXT_B1,
    PIN_EXT_B2,
    PIN_EXT_B3,
    PIN_ZERO_POINT,
    PIN_LED1,
    PIN_LED2,
    PIN_LED3,
    PIN_LED4,
    PIN_DS,
    PIN_STCP,
    PIN_SGCP,
    PIN_COUNT
} GPIO_PinId_t;

/* Public variables --------------------------------------------------- */
/* Public function prototypes ----------------------------------------- */

/**
 * @brief   Set the specified GPIO pin to HIGH logic level.
 * 
 * This function drives the output latch of the selected pin to logic high (1).
 * Equivalent to calling the generated *_SetHigh() macro for the given pin.
 *
 * @param   pin   Identifier of the GPIO pin (see GPIO_PinId_t).
 */
void GPIO_SetHigh(GPIO_PinId_t pin);

/**
 * @brief   Set the specified GPIO pin to LOW logic level.
 * 
 * This function drives the output latch of the selected pin to logic low (0).
 * Equivalent to calling the generated *_SetLow() macro for the given pin.
 *
 * @param   pin   Identifier of the GPIO pin (see GPIO_PinId_t).
 */
void GPIO_SetLow(GPIO_PinId_t pin);

/**
 * @brief   Toggle the logic level of the specified GPIO pin.
 * 
 * This function flips the current output latch state of the selected pin.
 * Equivalent to calling the generated *_Toggle() macro for the given pin.
 *
 * @param   pin   Identifier of the GPIO pin (see GPIO_PinId_t).
 */
void GPIO_Toggle(GPIO_PinId_t pin);

/**
 * @brief   Read the current logic level of the specified GPIO pin.
 * 
 * This function returns the real-time value present on the pin (not the latch).
 * Equivalent to calling the generated *_GetValue() macro for the given pin.
 *
 * @param   pin   Identifier of the GPIO pin (see GPIO_PinId_t).
 * @return  uint8_t   Logic level of the pin (0 = LOW, 1 = HIGH).
 */
uint8_t GPIO_GetValue(GPIO_PinId_t pin);

/**
 * @brief   Configure the specified GPIO pin as digital input.
 * 
 * This function changes the pin direction register to input mode.
 * Equivalent to calling the generated *_SetDigitalInput() macro.
 *
 * @param   pin   Identifier of the GPIO pin (see GPIO_PinId_t).
 */
void GPIO_SetInput(GPIO_PinId_t pin);

/**
 * @brief   Configure the specified GPIO pin as digital output.
 * 
 * This function changes the pin direction register to output mode.
 * Equivalent to calling the generated *_SetDigitalOutput() macro.
 *
 * @param   pin   Identifier of the GPIO pin (see GPIO_PinId_t).
 */
void GPIO_SetOutput(GPIO_PinId_t pin);


#ifdef __cplusplus
}
#endif /* __cplusplus */ 

#endif // __GPIO_WRAPPER_H
/* End of file -------------------------------------------------------- */