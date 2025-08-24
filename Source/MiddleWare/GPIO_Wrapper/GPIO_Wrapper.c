/**
* @file       GPIO_Wrapper.c
* @version    1.0.0
* @date       2025-08-23
* @author     MinhLCN
* @brief      
*/

/* Includes ----------------------------------------------------------- */
#include "pin_manager.h"
#include "GPIO_Wrapper.h"
/* Private defines ---------------------------------------------------- */
/* Private macros ----------------------------------------------------- */
/* Private enumerate/structure ---------------------------------------- */
/* Private variables -------------------------------------------------- */
/* Private function prototypes ---------------------------------------- */
/* Public variables --------------------------------------------------- */
/* Private function definitions --------------------------------------- */
/* Function definitions ----------------------------------------------- */

/**
 * @brief   Set the specified GPIO pin to HIGH logic level.
 * 
 * This function drives the output latch of the selected pin to logic high (1).
 * Equivalent to calling the generated *_SetHigh() macro for the given pin.
 *
 * @param   pin   Identifier of the GPIO pin (see GPIO_PinId_t).
 */
void GPIO_SetHigh(GPIO_PinId_t pin) {
    switch(pin) {
        case PIN_MENU_BTN:              MENU_BTN_SetHigh();             break;
        case PIN_UP_BTN:                UP_BTN_SetHigh();               break;
        case PIN_DOWN_BTN:              DOWN_BTN_SetHigh();             break;
        case PIN_MODE_BTN:              MODE_BTN_SetHigh();             break;
        case PIN_OUT1_12V:              OUT1_12V_SetHigh();             break;
        case PIN_OUT2_12V:              OUT2_12V_SetHigh();             break;
        case PIN_OUT3_220V:             OUT3_220V_SetHigh();            break;
        case PIN_OUT4_220V:             OUT4_220V_SetHigh();            break;
        case PIN_CTRL_HEATING:          CTRL_HEATING_SetHigh();         break;
        case PIN_CTRL_HOT_FAN:          CTRL_HOT_FAN_SetHigh();         break;
        case PIN_CTRL_COLD_FAN:         CTRL_COLD_FAN_SetHigh();        break;
        case PIN_BUZZ:                  BUZZ_SetHigh();                 break;
        case PIN_IN1_HIGH_VOLT:         IN1_HIGH_VOLT_SetHigh();        break;
        case PIN_IN2_LOW_VOLT:          IN2_LOW_VOLT_SetHigh();         break;
        case PIN_IN3_DOOR_STATUS:       IN3_DOOR_STATUS_SetHigh();      break;
        case PIN_IN4_HEATING_STATUS:    IN4_HEATING_STATUS_SetHigh();   break;
        case PIN_CTR_EEV_1:             CTR_EEV_1_SetHigh();            break;
        case PIN_CTR_EEV_2:             CTR_EEV_2_SetHigh();            break;
        case PIN_CTR_EEV_3:             CTR_EEV_3_SetHigh();            break;
        case PIN_CTR_EEV_4:             CTR_EEV_4_SetHigh();            break;
        case PIN_EXT_B1:                EXT_B1_SetHigh();               break;
        case PIN_EXT_B2:                EXT_B2_SetHigh();               break;
        case PIN_EXT_B3:                EXT_B3_SetHigh();               break;
        case PIN_ZERO_POINT:            ZERO_POINT_SetHigh();           break;
        case PIN_LED1:                  LED1_SetHigh();                 break;
        case PIN_LED2:                  LED2_SetHigh();                 break;
        case PIN_LED3:                  LED3_SetHigh();                 break;
        case PIN_LED4:                  LED4_SetHigh();                 break;
        case PIN_DS:                    DS_SetHigh();                   break;
        case PIN_STCP:                  STCP_SetHigh();                 break;
        case PIN_SGCP:                  SGCP_SetHigh();                 break;
        default: break;
    }
}

/**
 * @brief   Set the specified GPIO pin to LOW logic level.
 * 
 * This function drives the output latch of the selected pin to logic low (0).
 * Equivalent to calling the generated *_SetLow() macro for the given pin.
 *
 * @param   pin   Identifier of the GPIO pin (see GPIO_PinId_t).
 */
void GPIO_SetLow(GPIO_PinId_t pin) {
    switch(pin) {
        case PIN_MENU_BTN:              MENU_BTN_SetLow();              break;
        case PIN_UP_BTN:                UP_BTN_SetLow();                break;
        case PIN_DOWN_BTN:              DOWN_BTN_SetLow();              break;
        case PIN_MODE_BTN:              MODE_BTN_SetLow();              break;
        case PIN_OUT1_12V:              OUT1_12V_SetLow();              break;
        case PIN_OUT2_12V:              OUT2_12V_SetLow();              break;
        case PIN_OUT3_220V:             OUT3_220V_SetLow();             break;
        case PIN_OUT4_220V:             OUT4_220V_SetLow();             break;
        case PIN_CTRL_HEATING:          CTRL_HEATING_SetLow();          break;
        case PIN_CTRL_HOT_FAN:          CTRL_HOT_FAN_SetLow();          break;
        case PIN_CTRL_COLD_FAN:         CTRL_COLD_FAN_SetLow();         break;
        case PIN_BUZZ:                  BUZZ_SetLow();                  break;
        case PIN_IN1_HIGH_VOLT:         IN1_HIGH_VOLT_SetLow();         break;
        case PIN_IN2_LOW_VOLT:          IN2_LOW_VOLT_SetLow();          break;
        case PIN_IN3_DOOR_STATUS:       IN3_DOOR_STATUS_SetLow();       break;
        case PIN_IN4_HEATING_STATUS:    IN4_HEATING_STATUS_SetLow();    break;
        case PIN_CTR_EEV_1:             CTR_EEV_1_SetLow();             break;
        case PIN_CTR_EEV_2:             CTR_EEV_2_SetLow();             break;
        case PIN_CTR_EEV_3:             CTR_EEV_3_SetLow();             break;
        case PIN_CTR_EEV_4:             CTR_EEV_4_SetLow();             break;
        case PIN_EXT_B1:                EXT_B1_SetLow();                break;
        case PIN_EXT_B2:                EXT_B2_SetLow();                break;
        case PIN_EXT_B3:                EXT_B3_SetLow();                break;
        case PIN_ZERO_POINT:            ZERO_POINT_SetLow();            break;
        case PIN_LED1:                  LED1_SetLow();                  break;
        case PIN_LED2:                  LED2_SetLow();                  break;
        case PIN_LED3:                  LED3_SetLow();                  break;
        case PIN_LED4:                  LED4_SetLow();                  break;
        case PIN_DS:                    DS_SetLow();                    break;
        case PIN_STCP:                  STCP_SetLow();                  break;
        case PIN_SGCP:                  SGCP_SetLow();                  break;
        default: break;
    }
}

/**
 * @brief   Toggle the logic level of the specified GPIO pin.
 * 
 * This function flips the current output latch state of the selected pin.
 * Equivalent to calling the generated *_Toggle() macro for the given pin.
 *
 * @param   pin   Identifier of the GPIO pin (see GPIO_PinId_t).
 */
void GPIO_Toggle(GPIO_PinId_t pin) {
    switch(pin) {
        case PIN_MENU_BTN:              MENU_BTN_Toggle();              break;
        case PIN_UP_BTN:                UP_BTN_Toggle();                break;
        case PIN_DOWN_BTN:              DOWN_BTN_Toggle();              break;
        case PIN_MODE_BTN:              MODE_BTN_Toggle();              break;
        case PIN_OUT1_12V:              OUT1_12V_Toggle();              break;
        case PIN_OUT2_12V:              OUT2_12V_Toggle();              break;
        case PIN_OUT3_220V:             OUT3_220V_Toggle();             break;
        case PIN_OUT4_220V:             OUT4_220V_Toggle();             break;
        case PIN_CTRL_HEATING:          CTRL_HEATING_Toggle();          break;
        case PIN_CTRL_HOT_FAN:          CTRL_HOT_FAN_Toggle();          break;
        case PIN_CTRL_COLD_FAN:         CTRL_COLD_FAN_Toggle();         break;
        case PIN_BUZZ:                  BUZZ_Toggle();                  break;
        case PIN_IN1_HIGH_VOLT:         IN1_HIGH_VOLT_Toggle();         break;
        case PIN_IN2_LOW_VOLT:          IN2_LOW_VOLT_Toggle();          break;
        case PIN_IN3_DOOR_STATUS:       IN3_DOOR_STATUS_Toggle();       break;
        case PIN_IN4_HEATING_STATUS:    IN4_HEATING_STATUS_Toggle();    break;
        case PIN_CTR_EEV_1:             CTR_EEV_1_Toggle();             break;
        case PIN_CTR_EEV_2:             CTR_EEV_2_Toggle();             break;
        case PIN_CTR_EEV_3:             CTR_EEV_3_Toggle();             break;
        case PIN_CTR_EEV_4:             CTR_EEV_4_Toggle();             break;
        case PIN_EXT_B1:                EXT_B1_Toggle();                break;
        case PIN_EXT_B2:                EXT_B2_Toggle();                break;
        case PIN_EXT_B3:                EXT_B3_Toggle();                break;
        case PIN_ZERO_POINT:            ZERO_POINT_Toggle();            break;
        case PIN_LED1:                  LED1_Toggle();                  break;
        case PIN_LED2:                  LED2_Toggle();                  break;
        case PIN_LED3:                  LED3_Toggle();                  break;
        case PIN_LED4:                  LED4_Toggle();                  break;
        case PIN_DS:                    DS_Toggle();                    break;
        case PIN_STCP:                  STCP_Toggle();                  break;
        case PIN_SGCP:                  SGCP_Toggle();                  break;
        default: break;
    }
}

/**
 * @brief   Read the current logic level of the specified GPIO pin.
 * 
 * This function returns the real-time value present on the pin (not the latch).
 * Equivalent to calling the generated *_GetValue() macro for the given pin.
 *
 * @param   pin   Identifier of the GPIO pin (see GPIO_PinId_t).
 * @return  uint8_t   Logic level of the pin (0 = LOW, 1 = HIGH).
 */
uint8_t GPIO_GetValue(GPIO_PinId_t pin) {
    switch(pin) {
        case PIN_MENU_BTN:              return MENU_BTN_GetValue();
        case PIN_UP_BTN:                return UP_BTN_GetValue();
        case PIN_DOWN_BTN:              return DOWN_BTN_GetValue();
        case PIN_MODE_BTN:              return MODE_BTN_GetValue();
        case PIN_OUT1_12V:              return OUT1_12V_GetValue();
        case PIN_OUT2_12V:              return OUT2_12V_GetValue();
        case PIN_OUT3_220V:             return OUT3_220V_GetValue();
        case PIN_OUT4_220V:             return OUT4_220V_GetValue();
        case PIN_CTRL_HEATING:          return CTRL_HEATING_GetValue();
        case PIN_CTRL_HOT_FAN:          return CTRL_HOT_FAN_GetValue();
        case PIN_CTRL_COLD_FAN:         return CTRL_COLD_FAN_GetValue();
        case PIN_BUZZ:                  return BUZZ_GetValue();
        case PIN_IN1_HIGH_VOLT:         return IN1_HIGH_VOLT_GetValue();
        case PIN_IN2_LOW_VOLT:          return IN2_LOW_VOLT_GetValue();
        case PIN_IN3_DOOR_STATUS:       return IN3_DOOR_STATUS_GetValue();
        case PIN_IN4_HEATING_STATUS:    return IN4_HEATING_STATUS_GetValue();
        case PIN_CTR_EEV_1:             return CTR_EEV_1_GetValue();
        case PIN_CTR_EEV_2:             return CTR_EEV_2_GetValue();
        case PIN_CTR_EEV_3:             return CTR_EEV_3_GetValue();
        case PIN_CTR_EEV_4:             return CTR_EEV_4_GetValue();
        case PIN_EXT_B1:                return EXT_B1_GetValue();
        case PIN_EXT_B2:                return EXT_B2_GetValue();
        case PIN_EXT_B3:                return EXT_B3_GetValue();
        case PIN_ZERO_POINT:            return ZERO_POINT_GetValue();
        case PIN_LED1:                  return LED1_GetValue();
        case PIN_LED2:                  return LED2_GetValue();
        case PIN_LED3:                  return LED3_GetValue();
        case PIN_LED4:                  return LED4_GetValue();
        case PIN_DS:                    return DS_GetValue();
        case PIN_STCP:                  return STCP_GetValue();
        case PIN_SGCP:                  return SGCP_GetValue();
        default: return 0;
    }
}

/**
 * @brief   Configure the specified GPIO pin as digital input.
 * 
 * This function changes the pin direction register to input mode.
 * Equivalent to calling the generated *_SetDigitalInput() macro.
 *
 * @param   pin   Identifier of the GPIO pin (see GPIO_PinId_t).
 */
void GPIO_SetInput(GPIO_PinId_t pin) {
    switch(pin) {
        case PIN_MENU_BTN:              MENU_BTN_SetDigitalInput();             break;
        case PIN_UP_BTN:                UP_BTN_SetDigitalInput();               break;
        case PIN_DOWN_BTN:              DOWN_BTN_SetDigitalInput();             break;
        case PIN_MODE_BTN:              MODE_BTN_SetDigitalInput();             break;
        case PIN_OUT1_12V:              OUT1_12V_SetDigitalInput();             break;
        case PIN_OUT2_12V:              OUT2_12V_SetDigitalInput();             break;
        case PIN_OUT3_220V:             OUT3_220V_SetDigitalInput();            break;
        case PIN_OUT4_220V:             OUT4_220V_SetDigitalInput();            break;
        case PIN_CTRL_HEATING:          CTRL_HEATING_SetDigitalInput();         break;
        case PIN_CTRL_HOT_FAN:          CTRL_HOT_FAN_SetDigitalInput();         break;
        case PIN_CTRL_COLD_FAN:         CTRL_COLD_FAN_SetDigitalInput();        break;
        case PIN_BUZZ:                  BUZZ_SetDigitalInput();                 break;
        case PIN_IN1_HIGH_VOLT:         IN1_HIGH_VOLT_SetDigitalInput();        break;
        case PIN_IN2_LOW_VOLT:          IN2_LOW_VOLT_SetDigitalInput();         break;
        case PIN_IN3_DOOR_STATUS:       IN3_DOOR_STATUS_SetDigitalInput();      break;
        case PIN_IN4_HEATING_STATUS:    IN4_HEATING_STATUS_SetDigitalInput();   break;
        case PIN_CTR_EEV_1:             CTR_EEV_1_SetDigitalInput();            break;
        case PIN_CTR_EEV_2:             CTR_EEV_2_SetDigitalInput();            break;
        case PIN_CTR_EEV_3:             CTR_EEV_3_SetDigitalInput();            break;
        case PIN_CTR_EEV_4:             CTR_EEV_4_SetDigitalInput();            break;
        case PIN_EXT_B1:                EXT_B1_SetDigitalInput();               break;
        case PIN_EXT_B2:                EXT_B2_SetDigitalInput();               break;
        case PIN_EXT_B3:                EXT_B3_SetDigitalInput();               break;
        case PIN_ZERO_POINT:            ZERO_POINT_SetDigitalInput();           break;
        case PIN_LED1:                  LED1_SetDigitalInput();                 break;
        case PIN_LED2:                  LED2_SetDigitalInput();                 break;
        case PIN_LED3:                  LED3_SetDigitalInput();                 break;
        case PIN_LED4:                  LED4_SetDigitalInput();                 break;
        case PIN_DS:                    DS_SetDigitalInput();                   break;
        case PIN_STCP:                  STCP_SetDigitalInput();                 break;
        case PIN_SGCP:                  SGCP_SetDigitalInput();                 break;
        default: break;
    }
}

/**
 * @brief   Configure the specified GPIO pin as digital output.
 * 
 * This function changes the pin direction register to output mode.
 * Equivalent to calling the generated *_SetDigitalOutput() macro.
 *
 * @param   pin   Identifier of the GPIO pin (see GPIO_PinId_t).
 */
void GPIO_SetOutput(GPIO_PinId_t pin) {
    switch(pin) {
        case PIN_MENU_BTN:              MENU_BTN_SetDigitalOutput();            break;
        case PIN_UP_BTN:                UP_BTN_SetDigitalOutput();              break;
        case PIN_DOWN_BTN:              DOWN_BTN_SetDigitalOutput();            break;
        case PIN_MODE_BTN:              MODE_BTN_SetDigitalOutput();            break;
        case PIN_OUT1_12V:              OUT1_12V_SetDigitalOutput();            break;
        case PIN_OUT2_12V:              OUT2_12V_SetDigitalOutput();            break;
        case PIN_OUT3_220V:             OUT3_220V_SetDigitalOutput();           break;
        case PIN_OUT4_220V:             OUT4_220V_SetDigitalOutput();           break;
        case PIN_CTRL_HEATING:          CTRL_HEATING_SetDigitalOutput();        break;
        case PIN_CTRL_HOT_FAN:          CTRL_HOT_FAN_SetDigitalOutput();        break;
        case PIN_CTRL_COLD_FAN:         CTRL_COLD_FAN_SetDigitalOutput();       break;
        case PIN_BUZZ:                  BUZZ_SetDigitalOutput();                break;
        case PIN_IN1_HIGH_VOLT:         IN1_HIGH_VOLT_SetDigitalOutput();       break;
        case PIN_IN2_LOW_VOLT:          IN2_LOW_VOLT_SetDigitalOutput();        break;
        case PIN_IN3_DOOR_STATUS:       IN3_DOOR_STATUS_SetDigitalOutput();     break;
        case PIN_IN4_HEATING_STATUS:    IN4_HEATING_STATUS_SetDigitalOutput();  break;
        case PIN_CTR_EEV_1:             CTR_EEV_1_SetDigitalOutput();           break;
        case PIN_CTR_EEV_2:             CTR_EEV_2_SetDigitalOutput();           break;
        case PIN_CTR_EEV_3:             CTR_EEV_3_SetDigitalOutput();           break;
        case PIN_CTR_EEV_4:             CTR_EEV_4_SetDigitalOutput();           break;
        case PIN_EXT_B1:                EXT_B1_SetDigitalOutput();              break;
        case PIN_EXT_B2:                EXT_B2_SetDigitalOutput();              break;
        case PIN_EXT_B3:                EXT_B3_SetDigitalOutput();              break;
        case PIN_ZERO_POINT:            ZERO_POINT_SetDigitalOutput();          break;
        case PIN_LED1:                  LED1_SetDigitalOutput();                break;
        case PIN_LED2:                  LED2_SetDigitalOutput();                break;
        case PIN_LED3:                  LED3_SetDigitalOutput();                break;
        case PIN_LED4:                  LED4_SetDigitalOutput();                break;
        case PIN_DS:                    DS_SetDigitalOutput();                  break;
        case PIN_STCP:                  STCP_SetDigitalOutput();                break;
        case PIN_SGCP:                  SGCP_SetDigitalOutput();                break;
        default: break;
    }
}

/* End of file -------------------------------------------------------- */