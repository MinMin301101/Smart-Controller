/**
* @file       modbus_defs.h
* @version    1.0.0
* @date       2025-08-16
* @author     MinhLCN
*             
* @brief      
*/

/* Define to prevent recursive inclusion ------------------------------ */
#ifndef _MODBUS_DEFS_H_
#define _MODBUS_DEFS_H_

#ifdef __cplusplus
extern "C" {
#endif

/* Includes ----------------------------------------------------------- */
/* Public defines ----------------------------------------------------- */
/* Public macros ------------------------------------------------------ */
#define MODBUS_MAX_FRAME    64
#define TIME_OUT            10
#define TRUE                1
#define FALSE               0
// =======================
// Modbus Function Codes
// =======================
#define MODBUS_FC_READ_COILS            0x01  ///< Read Coils
#define MODBUS_FC_READ_DISCRETE_INPUTS  0x02  ///< Read Discrete Inputs
#define MODBUS_FC_READ_HOLDING_REGS     0x03  ///< Read Holding Registers
#define MODBUS_FC_READ_INPUT_REGS       0x04  ///< Read Input Registers
#define MODBUS_FC_WRITE_SINGLE_COIL     0x05  ///< Write Single Coil
#define MODBUS_FC_WRITE_SINGLE_REG      0x06  ///< Write Single Register
#define MODBUS_FC_WRITE_MULTIPLE_COILS  0x0F  ///< Write Multiple Coil (0x0F)
#define MODBUS_FC_WRITE_MULTIPLE_REGS   0x10  ///< Write Multiple Registers

// =======================
// Byte positions in Modbus RTU frames
// =======================
#define MODBUS_POS_SLAVE_ID             0   ///< Slave Address
#define MODBUS_POS_FUNCTION_CODE        1   ///< Function Code
#define MODBUS_POS_BYTE_COUNT           2   ///< Byte count in Read response
#define MODBUS_POS_BYTE_HI              3   ///< Byte high of data in Read response
#define MODBUS_POS_BYTE_LO              4   ///< Byte low of data in Read response

// =======================
// Minimum lengths to read certain fields
// =======================
#define MODBUS_MINLEN_FUNC_CODE         2   ///< Need at least Slave ID + Function Code
#define MODBUS_MINLEN_BYTE_COUNT        3   ///< Need at least Slave ID + Function Code + Byte Count

#define MODBUS_EACH_DATA_LEN            2   ///< Length of each data
#define MODBUS_CRC_LEN                  2   ///< Length of CRC field (bytes)
#define MODBUS_MIN_FRAME_LEN            7   ///< Minimum Modbus RTU frame length (address + function + data + CRC)

/// Byte positions in Modbus responses (zero-based indexing)
#define MODBUS_BYTE_ADDR_HI             2   ///< High byte of register address (response frame)
#define MODBUS_BYTE_ADDR_LO             3   ///< Low byte of register address (response frame)
#define MODBUS_BYTE_VALUE_HI            4   ///< High byte of register value (response frame)
#define MODBUS_BYTE_VALUE_LO            5   ///< Low byte of register value (response frame)
#define MODBUS_BYTE_QTY_HI              4   ///< High byte of quantity of registers (for write multiple response)
#define MODBUS_BYTE_QTY_LO              5   ///< Low byte of quantity of registers (for write multiple response)

// For Read Coils
#define MODBUS_LEN_READ_BITS(byteCount)     (MODBUS_MINLEN_BYTE_COUNT + (byteCount) + MODBUS_CRC_LEN)

// For Read Holding/Input Registers:
#define MODBUS_LEN_READ_REGS(byte_count)    (MODBUS_MINLEN_BYTE_COUNT + (byte_count) + MODBUS_CRC_LEN)

// For Write Single Register: Always 8 bytes
#define MODBUS_LEN_WRITE_SINGLE()           (8)

// For Write Multiple Register: Always 8 bytes
#define MODBUS_LEN_WRITE_MULTIPLE()         (8)

// Offsets in Modbus RTU Request Frame
#define MODBUS_REQ_SLAVE_ID      0   ///< Slave address
#define MODBUS_REQ_FUNCTION      1   ///< Function code
#define MODBUS_REQ_ADDR_HI       2   ///< Starting address (high byte)
#define MODBUS_REQ_ADDR_LO       3   ///< Starting address (low byte)
#define MODBUS_REQ_COUNT_HI      4   ///< Quantity of items (high byte)
#define MODBUS_REQ_COUNT_LO      5   ///< Quantity of items (low byte)
#define MODBUS_REQ_VALUE_HI      4   ///< Value of items (high byte)
#define MODBUS_REQ_VALUE_LO      5   ///< Value of items (low byte)
#define MODBUS_REQ_CRC_LO        6   ///< CRC16 (low byte)
#define MODBUS_REQ_CRC_HI        7   ///< CRC16 (high byte)
#define MODBUS_REQ_BYTECOUNT     6   ///< Byte count in Write Multiple Registers request
#define MODBUS_REQ_WRITE_MULTIPLE_VALUE_HI      7   ///< First Value byte high in Write Multiple Registers request
#define MODBUS_REQ_WRITE_MULTIPLE_VALUE_LO      8   ///< First Value byte low in Write Multiple Registers request

// =======================
// Total request frame length
// =======================
#define MODBUS_REQ_FRAME_LEN     8   ///< Total request frame length for function: 0x01, 0x02, 0x03, 0x04, 0x05, 0x06

// Total request frame length for function: 0x0F, 0x10.
#define MODBUS_REQ_WRITE_MULTIPLE_FRAME_LEN(byte_count)  (MODBUS_REQ_WRITE_MULTIPLE_VALUE_HI + (byte_count) + MODBUS_CRC_LEN)

/* Public enumerate/structure ----------------------------------------- */
/* Public variables --------------------------------------------------- */
/* Public function prototypes ----------------------------------------- */

#ifdef __cplusplus
}
#endif /* __cplusplus */ 

#endif // _MODBUS_DEFS_H_
/* End of file -------------------------------------------------------- */