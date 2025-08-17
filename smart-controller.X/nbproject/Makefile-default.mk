#
# Generated Makefile - do not edit!
#
# Edit the Makefile in the project folder instead (../Makefile). Each target
# has a -pre and a -post target defined where you can add customized code.
#
# This makefile implements configuration specific macros and targets.


# Include project Makefile
ifeq "${IGNORE_LOCAL}" "TRUE"
# do not include local makefile. User is passing all local related variables already
else
include Makefile
# Include makefile containing local settings
ifeq "$(wildcard nbproject/Makefile-local-default.mk)" "nbproject/Makefile-local-default.mk"
include nbproject/Makefile-local-default.mk
endif
endif

# Environment
MKDIR=gnumkdir -p
RM=rm -f 
MV=mv 
CP=cp 

# Macros
CND_CONF=default
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
IMAGE_TYPE=debug
OUTPUT_SUFFIX=elf
DEBUGGABLE_SUFFIX=elf
FINAL_IMAGE=${DISTDIR}/smart-controller.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}
else
IMAGE_TYPE=production
OUTPUT_SUFFIX=hex
DEBUGGABLE_SUFFIX=elf
FINAL_IMAGE=${DISTDIR}/smart-controller.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}
endif

ifeq ($(COMPARE_BUILD), true)
COMPARISON_BUILD=-mafrlcsj
else
COMPARISON_BUILD=
endif

# Object Directory
OBJECTDIR=build/${CND_CONF}/${IMAGE_TYPE}

# Distribution Directory
DISTDIR=dist/${CND_CONF}/${IMAGE_TYPE}

# Source Files Quoted if spaced
SOURCEFILES_QUOTED_IF_SPACED=../Source/FreeRTOS/croutine.c ../Source/FreeRTOS/freertos_hooks.c ../Source/FreeRTOS/list.c ../Source/FreeRTOS/queue.c ../Source/FreeRTOS/tasks.c ../Source/FreeRTOS/timers.c ../Source/FreeRTOS/portable/MPLAB/port.c ../Source/FreeRTOS/portable/MPLAB/portasm_dsPIC.S ../Source/FreeRTOS/portable/MemMang/heap_1.c mcc_generated_files/clock.c mcc_generated_files/interrupt_manager.c mcc_generated_files/where_was_i.s mcc_generated_files/system.c mcc_generated_files/traps.c mcc_generated_files/mcc.c mcc_generated_files/reset.c mcc_generated_files/pin_manager.c mcc_generated_files/uart2.c mcc_generated_files/uart1.c mcc_generated_files/i2c1.c ../Source/MiddleWare/EEPROM/eeprom.c ../Source/MiddleWare/modbus_RTU/modbus_rtu.c ../Source/MiddleWare/Segment_Led/segment_led.c main.c

# Object Files Quoted if spaced
OBJECTFILES_QUOTED_IF_SPACED=${OBJECTDIR}/_ext/1863134921/croutine.o ${OBJECTDIR}/_ext/1863134921/freertos_hooks.o ${OBJECTDIR}/_ext/1863134921/list.o ${OBJECTDIR}/_ext/1863134921/queue.o ${OBJECTDIR}/_ext/1863134921/tasks.o ${OBJECTDIR}/_ext/1863134921/timers.o ${OBJECTDIR}/_ext/1315575026/port.o ${OBJECTDIR}/_ext/1315575026/portasm_dsPIC.o ${OBJECTDIR}/_ext/915135802/heap_1.o ${OBJECTDIR}/mcc_generated_files/clock.o ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o ${OBJECTDIR}/mcc_generated_files/where_was_i.o ${OBJECTDIR}/mcc_generated_files/system.o ${OBJECTDIR}/mcc_generated_files/traps.o ${OBJECTDIR}/mcc_generated_files/mcc.o ${OBJECTDIR}/mcc_generated_files/reset.o ${OBJECTDIR}/mcc_generated_files/pin_manager.o ${OBJECTDIR}/mcc_generated_files/uart2.o ${OBJECTDIR}/mcc_generated_files/uart1.o ${OBJECTDIR}/mcc_generated_files/i2c1.o ${OBJECTDIR}/_ext/859541640/eeprom.o ${OBJECTDIR}/_ext/458956362/modbus_rtu.o ${OBJECTDIR}/_ext/2085872057/segment_led.o ${OBJECTDIR}/main.o
POSSIBLE_DEPFILES=${OBJECTDIR}/_ext/1863134921/croutine.o.d ${OBJECTDIR}/_ext/1863134921/freertos_hooks.o.d ${OBJECTDIR}/_ext/1863134921/list.o.d ${OBJECTDIR}/_ext/1863134921/queue.o.d ${OBJECTDIR}/_ext/1863134921/tasks.o.d ${OBJECTDIR}/_ext/1863134921/timers.o.d ${OBJECTDIR}/_ext/1315575026/port.o.d ${OBJECTDIR}/_ext/1315575026/portasm_dsPIC.o.d ${OBJECTDIR}/_ext/915135802/heap_1.o.d ${OBJECTDIR}/mcc_generated_files/clock.o.d ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o.d ${OBJECTDIR}/mcc_generated_files/where_was_i.o.d ${OBJECTDIR}/mcc_generated_files/system.o.d ${OBJECTDIR}/mcc_generated_files/traps.o.d ${OBJECTDIR}/mcc_generated_files/mcc.o.d ${OBJECTDIR}/mcc_generated_files/reset.o.d ${OBJECTDIR}/mcc_generated_files/pin_manager.o.d ${OBJECTDIR}/mcc_generated_files/uart2.o.d ${OBJECTDIR}/mcc_generated_files/uart1.o.d ${OBJECTDIR}/mcc_generated_files/i2c1.o.d ${OBJECTDIR}/_ext/859541640/eeprom.o.d ${OBJECTDIR}/_ext/458956362/modbus_rtu.o.d ${OBJECTDIR}/_ext/2085872057/segment_led.o.d ${OBJECTDIR}/main.o.d

# Object Files
OBJECTFILES=${OBJECTDIR}/_ext/1863134921/croutine.o ${OBJECTDIR}/_ext/1863134921/freertos_hooks.o ${OBJECTDIR}/_ext/1863134921/list.o ${OBJECTDIR}/_ext/1863134921/queue.o ${OBJECTDIR}/_ext/1863134921/tasks.o ${OBJECTDIR}/_ext/1863134921/timers.o ${OBJECTDIR}/_ext/1315575026/port.o ${OBJECTDIR}/_ext/1315575026/portasm_dsPIC.o ${OBJECTDIR}/_ext/915135802/heap_1.o ${OBJECTDIR}/mcc_generated_files/clock.o ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o ${OBJECTDIR}/mcc_generated_files/where_was_i.o ${OBJECTDIR}/mcc_generated_files/system.o ${OBJECTDIR}/mcc_generated_files/traps.o ${OBJECTDIR}/mcc_generated_files/mcc.o ${OBJECTDIR}/mcc_generated_files/reset.o ${OBJECTDIR}/mcc_generated_files/pin_manager.o ${OBJECTDIR}/mcc_generated_files/uart2.o ${OBJECTDIR}/mcc_generated_files/uart1.o ${OBJECTDIR}/mcc_generated_files/i2c1.o ${OBJECTDIR}/_ext/859541640/eeprom.o ${OBJECTDIR}/_ext/458956362/modbus_rtu.o ${OBJECTDIR}/_ext/2085872057/segment_led.o ${OBJECTDIR}/main.o

# Source Files
SOURCEFILES=../Source/FreeRTOS/croutine.c ../Source/FreeRTOS/freertos_hooks.c ../Source/FreeRTOS/list.c ../Source/FreeRTOS/queue.c ../Source/FreeRTOS/tasks.c ../Source/FreeRTOS/timers.c ../Source/FreeRTOS/portable/MPLAB/port.c ../Source/FreeRTOS/portable/MPLAB/portasm_dsPIC.S ../Source/FreeRTOS/portable/MemMang/heap_1.c mcc_generated_files/clock.c mcc_generated_files/interrupt_manager.c mcc_generated_files/where_was_i.s mcc_generated_files/system.c mcc_generated_files/traps.c mcc_generated_files/mcc.c mcc_generated_files/reset.c mcc_generated_files/pin_manager.c mcc_generated_files/uart2.c mcc_generated_files/uart1.c mcc_generated_files/i2c1.c ../Source/MiddleWare/EEPROM/eeprom.c ../Source/MiddleWare/modbus_RTU/modbus_rtu.c ../Source/MiddleWare/Segment_Led/segment_led.c main.c



CFLAGS=
ASFLAGS=
LDLIBSOPTIONS=

############# Tool locations ##########################################
# If you copy a project from one host to another, the path where the  #
# compiler is installed may be different.                             #
# If you open this project with MPLAB X in the new host, this         #
# makefile will be regenerated and the paths will be corrected.       #
#######################################################################
# fixDeps replaces a bunch of sed/cat/printf statements that slow down the build
FIXDEPS=fixDeps

.build-conf:  ${BUILD_SUBPROJECTS}
ifneq ($(INFORMATION_MESSAGE), )
	@echo $(INFORMATION_MESSAGE)
endif
	${MAKE}  -f nbproject/Makefile-default.mk ${DISTDIR}/smart-controller.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}

MP_PROCESSOR_OPTION=33EP64MC506
MP_LINKER_FILE_OPTION=,--script=p33EP64MC506.gld
# ------------------------------------------------------------------------------------
# Rules for buildStep: compile
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
${OBJECTDIR}/_ext/1863134921/croutine.o: ../Source/FreeRTOS/croutine.c  .generated_files/flags/default/1b50b1e965ec2f0aff53e9647e2f62dc6c5ae7bf .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1863134921" 
	@${RM} ${OBJECTDIR}/_ext/1863134921/croutine.o.d 
	@${RM} ${OBJECTDIR}/_ext/1863134921/croutine.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/FreeRTOS/croutine.c  -o ${OBJECTDIR}/_ext/1863134921/croutine.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/1863134921/croutine.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/1863134921/freertos_hooks.o: ../Source/FreeRTOS/freertos_hooks.c  .generated_files/flags/default/129833b026dff154c4fe705bcb5cf16a1dbe779c .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1863134921" 
	@${RM} ${OBJECTDIR}/_ext/1863134921/freertos_hooks.o.d 
	@${RM} ${OBJECTDIR}/_ext/1863134921/freertos_hooks.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/FreeRTOS/freertos_hooks.c  -o ${OBJECTDIR}/_ext/1863134921/freertos_hooks.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/1863134921/freertos_hooks.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/1863134921/list.o: ../Source/FreeRTOS/list.c  .generated_files/flags/default/c224c7c31479c844fe62c6e5e1e5d2b1f3a58181 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1863134921" 
	@${RM} ${OBJECTDIR}/_ext/1863134921/list.o.d 
	@${RM} ${OBJECTDIR}/_ext/1863134921/list.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/FreeRTOS/list.c  -o ${OBJECTDIR}/_ext/1863134921/list.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/1863134921/list.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/1863134921/queue.o: ../Source/FreeRTOS/queue.c  .generated_files/flags/default/57c4212622135590f1670a014b1a882ba60632fe .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1863134921" 
	@${RM} ${OBJECTDIR}/_ext/1863134921/queue.o.d 
	@${RM} ${OBJECTDIR}/_ext/1863134921/queue.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/FreeRTOS/queue.c  -o ${OBJECTDIR}/_ext/1863134921/queue.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/1863134921/queue.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/1863134921/tasks.o: ../Source/FreeRTOS/tasks.c  .generated_files/flags/default/76e423ad2aca1ffd1c0ed8b08058d35c7fb02628 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1863134921" 
	@${RM} ${OBJECTDIR}/_ext/1863134921/tasks.o.d 
	@${RM} ${OBJECTDIR}/_ext/1863134921/tasks.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/FreeRTOS/tasks.c  -o ${OBJECTDIR}/_ext/1863134921/tasks.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/1863134921/tasks.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/1863134921/timers.o: ../Source/FreeRTOS/timers.c  .generated_files/flags/default/bc9b365920e7381af3dfd98f838c2c44daa85b9c .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1863134921" 
	@${RM} ${OBJECTDIR}/_ext/1863134921/timers.o.d 
	@${RM} ${OBJECTDIR}/_ext/1863134921/timers.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/FreeRTOS/timers.c  -o ${OBJECTDIR}/_ext/1863134921/timers.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/1863134921/timers.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/1315575026/port.o: ../Source/FreeRTOS/portable/MPLAB/port.c  .generated_files/flags/default/5f5346a0540efbc0fff10f35c3f03ca313a512bb .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1315575026" 
	@${RM} ${OBJECTDIR}/_ext/1315575026/port.o.d 
	@${RM} ${OBJECTDIR}/_ext/1315575026/port.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/FreeRTOS/portable/MPLAB/port.c  -o ${OBJECTDIR}/_ext/1315575026/port.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/1315575026/port.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/915135802/heap_1.o: ../Source/FreeRTOS/portable/MemMang/heap_1.c  .generated_files/flags/default/9d3b8072b2cf3cb41e811aa8676ad1595f63804 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/915135802" 
	@${RM} ${OBJECTDIR}/_ext/915135802/heap_1.o.d 
	@${RM} ${OBJECTDIR}/_ext/915135802/heap_1.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/FreeRTOS/portable/MemMang/heap_1.c  -o ${OBJECTDIR}/_ext/915135802/heap_1.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/915135802/heap_1.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/clock.o: mcc_generated_files/clock.c  .generated_files/flags/default/ce1c99a400c04176cbff1f221eeeb1398f1de331 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/clock.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/clock.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/clock.c  -o ${OBJECTDIR}/mcc_generated_files/clock.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/clock.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/interrupt_manager.o: mcc_generated_files/interrupt_manager.c  .generated_files/flags/default/5733ebb7e144e7c48e84dad1f6cf492e5c892bdb .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/interrupt_manager.c  -o ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/interrupt_manager.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/system.o: mcc_generated_files/system.c  .generated_files/flags/default/263cfefccc25e3d15f9d6d7cdd304ea9a4c09774 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/system.c  -o ${OBJECTDIR}/mcc_generated_files/system.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/system.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/traps.o: mcc_generated_files/traps.c  .generated_files/flags/default/7ee081bd16262163476ce2830407a9b554fd38e8 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/traps.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/traps.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/traps.c  -o ${OBJECTDIR}/mcc_generated_files/traps.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/traps.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/mcc.o: mcc_generated_files/mcc.c  .generated_files/flags/default/5724ab4e20ac462a987d72453038093d714f8e08 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/mcc.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/mcc.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/mcc.c  -o ${OBJECTDIR}/mcc_generated_files/mcc.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/mcc.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/reset.o: mcc_generated_files/reset.c  .generated_files/flags/default/7be5331a552fe593db46d6ebc439f0bb23fcdb60 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/reset.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/reset.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/reset.c  -o ${OBJECTDIR}/mcc_generated_files/reset.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/reset.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/pin_manager.o: mcc_generated_files/pin_manager.c  .generated_files/flags/default/a3a6f33d6e5566aad4da8c2b16d3397bc4acdde8 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/pin_manager.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/pin_manager.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/pin_manager.c  -o ${OBJECTDIR}/mcc_generated_files/pin_manager.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/pin_manager.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/uart2.o: mcc_generated_files/uart2.c  .generated_files/flags/default/df9b56826b7846719d4727f3bc40e79e4a3ec9ea .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart2.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart2.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/uart2.c  -o ${OBJECTDIR}/mcc_generated_files/uart2.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/uart2.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/uart1.o: mcc_generated_files/uart1.c  .generated_files/flags/default/5e03c3cad97c24d8ef6d59442d3027f4d620289e .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart1.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart1.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/uart1.c  -o ${OBJECTDIR}/mcc_generated_files/uart1.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/uart1.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/i2c1.o: mcc_generated_files/i2c1.c  .generated_files/flags/default/ba50ed69168742a3a20d6356d5feb08bb1f80f7b .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/i2c1.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/i2c1.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/i2c1.c  -o ${OBJECTDIR}/mcc_generated_files/i2c1.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/i2c1.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/859541640/eeprom.o: ../Source/MiddleWare/EEPROM/eeprom.c  .generated_files/flags/default/a716d5479470edf98992efa7b8276d93838b0f52 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/859541640" 
	@${RM} ${OBJECTDIR}/_ext/859541640/eeprom.o.d 
	@${RM} ${OBJECTDIR}/_ext/859541640/eeprom.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/MiddleWare/EEPROM/eeprom.c  -o ${OBJECTDIR}/_ext/859541640/eeprom.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/859541640/eeprom.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/458956362/modbus_rtu.o: ../Source/MiddleWare/modbus_RTU/modbus_rtu.c  .generated_files/flags/default/2a68bbeda5b7ba8e595c94fe76d145be67fe1ec9 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/458956362" 
	@${RM} ${OBJECTDIR}/_ext/458956362/modbus_rtu.o.d 
	@${RM} ${OBJECTDIR}/_ext/458956362/modbus_rtu.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/MiddleWare/modbus_RTU/modbus_rtu.c  -o ${OBJECTDIR}/_ext/458956362/modbus_rtu.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/458956362/modbus_rtu.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/2085872057/segment_led.o: ../Source/MiddleWare/Segment_Led/segment_led.c  .generated_files/flags/default/eb1a76468fc0ffd6c6c53f6499e001d9fc76900e .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2085872057" 
	@${RM} ${OBJECTDIR}/_ext/2085872057/segment_led.o.d 
	@${RM} ${OBJECTDIR}/_ext/2085872057/segment_led.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/MiddleWare/Segment_Led/segment_led.c  -o ${OBJECTDIR}/_ext/2085872057/segment_led.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/2085872057/segment_led.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/main.o: main.c  .generated_files/flags/default/70ec17413c488b3c377feec2246fd3d691ea62e .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}" 
	@${RM} ${OBJECTDIR}/main.o.d 
	@${RM} ${OBJECTDIR}/main.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  main.c  -o ${OBJECTDIR}/main.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/main.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
else
${OBJECTDIR}/_ext/1863134921/croutine.o: ../Source/FreeRTOS/croutine.c  .generated_files/flags/default/3be83d5e1d4753e60d61693fbad848a02ced2db5 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1863134921" 
	@${RM} ${OBJECTDIR}/_ext/1863134921/croutine.o.d 
	@${RM} ${OBJECTDIR}/_ext/1863134921/croutine.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/FreeRTOS/croutine.c  -o ${OBJECTDIR}/_ext/1863134921/croutine.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/1863134921/croutine.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/1863134921/freertos_hooks.o: ../Source/FreeRTOS/freertos_hooks.c  .generated_files/flags/default/aecc913612ff111ba81fa6f0017d75b09380c578 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1863134921" 
	@${RM} ${OBJECTDIR}/_ext/1863134921/freertos_hooks.o.d 
	@${RM} ${OBJECTDIR}/_ext/1863134921/freertos_hooks.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/FreeRTOS/freertos_hooks.c  -o ${OBJECTDIR}/_ext/1863134921/freertos_hooks.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/1863134921/freertos_hooks.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/1863134921/list.o: ../Source/FreeRTOS/list.c  .generated_files/flags/default/a714b51df63f24319bfdd07d94a4661d737f6b1 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1863134921" 
	@${RM} ${OBJECTDIR}/_ext/1863134921/list.o.d 
	@${RM} ${OBJECTDIR}/_ext/1863134921/list.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/FreeRTOS/list.c  -o ${OBJECTDIR}/_ext/1863134921/list.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/1863134921/list.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/1863134921/queue.o: ../Source/FreeRTOS/queue.c  .generated_files/flags/default/b424a876f6593f96e7e650537ef1361517303220 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1863134921" 
	@${RM} ${OBJECTDIR}/_ext/1863134921/queue.o.d 
	@${RM} ${OBJECTDIR}/_ext/1863134921/queue.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/FreeRTOS/queue.c  -o ${OBJECTDIR}/_ext/1863134921/queue.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/1863134921/queue.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/1863134921/tasks.o: ../Source/FreeRTOS/tasks.c  .generated_files/flags/default/e5cd7e0acb5779247cd2f5b7ac1dbb04386ceb29 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1863134921" 
	@${RM} ${OBJECTDIR}/_ext/1863134921/tasks.o.d 
	@${RM} ${OBJECTDIR}/_ext/1863134921/tasks.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/FreeRTOS/tasks.c  -o ${OBJECTDIR}/_ext/1863134921/tasks.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/1863134921/tasks.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/1863134921/timers.o: ../Source/FreeRTOS/timers.c  .generated_files/flags/default/7db15708baef6042df8c9b1d0821a940a88a2533 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1863134921" 
	@${RM} ${OBJECTDIR}/_ext/1863134921/timers.o.d 
	@${RM} ${OBJECTDIR}/_ext/1863134921/timers.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/FreeRTOS/timers.c  -o ${OBJECTDIR}/_ext/1863134921/timers.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/1863134921/timers.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/1315575026/port.o: ../Source/FreeRTOS/portable/MPLAB/port.c  .generated_files/flags/default/8e163d74761bebf9a7a163a00e7a8939b3560de4 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1315575026" 
	@${RM} ${OBJECTDIR}/_ext/1315575026/port.o.d 
	@${RM} ${OBJECTDIR}/_ext/1315575026/port.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/FreeRTOS/portable/MPLAB/port.c  -o ${OBJECTDIR}/_ext/1315575026/port.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/1315575026/port.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/915135802/heap_1.o: ../Source/FreeRTOS/portable/MemMang/heap_1.c  .generated_files/flags/default/890fe3ed3dbaa9f876a623826fb9e9018c3101bf .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/915135802" 
	@${RM} ${OBJECTDIR}/_ext/915135802/heap_1.o.d 
	@${RM} ${OBJECTDIR}/_ext/915135802/heap_1.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/FreeRTOS/portable/MemMang/heap_1.c  -o ${OBJECTDIR}/_ext/915135802/heap_1.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/915135802/heap_1.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/clock.o: mcc_generated_files/clock.c  .generated_files/flags/default/1d2ed2e6f64391f71c14b159d11a6b7a24581774 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/clock.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/clock.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/clock.c  -o ${OBJECTDIR}/mcc_generated_files/clock.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/clock.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/interrupt_manager.o: mcc_generated_files/interrupt_manager.c  .generated_files/flags/default/e20234600e88e8f18adbdd4480f0e4900782bfd9 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/interrupt_manager.c  -o ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/interrupt_manager.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/system.o: mcc_generated_files/system.c  .generated_files/flags/default/c33ac2c99c20cf977f0ac6618f9d906b0422ba92 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/system.c  -o ${OBJECTDIR}/mcc_generated_files/system.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/system.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/traps.o: mcc_generated_files/traps.c  .generated_files/flags/default/2d5657b615b44e4b44e3fbd0c39a55c3e8b7f1fd .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/traps.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/traps.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/traps.c  -o ${OBJECTDIR}/mcc_generated_files/traps.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/traps.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/mcc.o: mcc_generated_files/mcc.c  .generated_files/flags/default/e59aafff35de24e7077fb06e25b1adf88c80559c .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/mcc.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/mcc.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/mcc.c  -o ${OBJECTDIR}/mcc_generated_files/mcc.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/mcc.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/reset.o: mcc_generated_files/reset.c  .generated_files/flags/default/88c491c046d5e65cbaa9acfaf9dea16e7727c35 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/reset.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/reset.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/reset.c  -o ${OBJECTDIR}/mcc_generated_files/reset.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/reset.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/pin_manager.o: mcc_generated_files/pin_manager.c  .generated_files/flags/default/45c17c67677b8477a27d14e21317f5a6119f49d3 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/pin_manager.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/pin_manager.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/pin_manager.c  -o ${OBJECTDIR}/mcc_generated_files/pin_manager.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/pin_manager.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/uart2.o: mcc_generated_files/uart2.c  .generated_files/flags/default/6c7efebe7b5357c490e34fa5628c983f787b7214 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart2.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart2.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/uart2.c  -o ${OBJECTDIR}/mcc_generated_files/uart2.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/uart2.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/uart1.o: mcc_generated_files/uart1.c  .generated_files/flags/default/107ca524e69c286b8b2869c6bb00436f6f46d48 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart1.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart1.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/uart1.c  -o ${OBJECTDIR}/mcc_generated_files/uart1.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/uart1.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/i2c1.o: mcc_generated_files/i2c1.c  .generated_files/flags/default/a44321ea5ea4220d60168f1c2ff1c25deac69055 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/i2c1.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/i2c1.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/i2c1.c  -o ${OBJECTDIR}/mcc_generated_files/i2c1.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/i2c1.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/859541640/eeprom.o: ../Source/MiddleWare/EEPROM/eeprom.c  .generated_files/flags/default/aa97b73c109b7975708689a8913cdcf20ba4d7ee .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/859541640" 
	@${RM} ${OBJECTDIR}/_ext/859541640/eeprom.o.d 
	@${RM} ${OBJECTDIR}/_ext/859541640/eeprom.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/MiddleWare/EEPROM/eeprom.c  -o ${OBJECTDIR}/_ext/859541640/eeprom.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/859541640/eeprom.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/458956362/modbus_rtu.o: ../Source/MiddleWare/modbus_RTU/modbus_rtu.c  .generated_files/flags/default/2743715830d26d83aebb99a09cdd2171a02c37a5 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/458956362" 
	@${RM} ${OBJECTDIR}/_ext/458956362/modbus_rtu.o.d 
	@${RM} ${OBJECTDIR}/_ext/458956362/modbus_rtu.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/MiddleWare/modbus_RTU/modbus_rtu.c  -o ${OBJECTDIR}/_ext/458956362/modbus_rtu.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/458956362/modbus_rtu.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/2085872057/segment_led.o: ../Source/MiddleWare/Segment_Led/segment_led.c  .generated_files/flags/default/bbef835295bf8566e8869ebeaea524e43a3efdaa .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2085872057" 
	@${RM} ${OBJECTDIR}/_ext/2085872057/segment_led.o.d 
	@${RM} ${OBJECTDIR}/_ext/2085872057/segment_led.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/MiddleWare/Segment_Led/segment_led.c  -o ${OBJECTDIR}/_ext/2085872057/segment_led.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/2085872057/segment_led.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/main.o: main.c  .generated_files/flags/default/52e66e2d845cc0c7a503e764b715956640453802 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}" 
	@${RM} ${OBJECTDIR}/main.o.d 
	@${RM} ${OBJECTDIR}/main.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  main.c  -o ${OBJECTDIR}/main.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/main.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
endif

# ------------------------------------------------------------------------------------
# Rules for buildStep: assemble
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
${OBJECTDIR}/mcc_generated_files/where_was_i.o: mcc_generated_files/where_was_i.s  .generated_files/flags/default/34f78cd6ac4ab5ffc6fe7422fbe46fcdc412d791 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/where_was_i.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/where_was_i.o 
	${MP_CC} $(MP_EXTRA_AS_PRE)  mcc_generated_files/where_was_i.s  -o ${OBJECTDIR}/mcc_generated_files/where_was_i.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -D__DEBUG   -omf=elf -DXPRJ_default=$(CND_CONF)    -Wa,-MD,"${OBJECTDIR}/mcc_generated_files/where_was_i.o.d",--defsym=__MPLAB_BUILD=1,--defsym=__ICD2RAM=1,--defsym=__MPLAB_DEBUG=1,--defsym=__DEBUG=1,,-g,--no-relax$(MP_EXTRA_AS_POST)  -mdfp="${DFP_DIR}/xc16"
	
else
${OBJECTDIR}/mcc_generated_files/where_was_i.o: mcc_generated_files/where_was_i.s  .generated_files/flags/default/d680eeee4d89990e8335c99b6aa03a055f776e8d .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/where_was_i.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/where_was_i.o 
	${MP_CC} $(MP_EXTRA_AS_PRE)  mcc_generated_files/where_was_i.s  -o ${OBJECTDIR}/mcc_generated_files/where_was_i.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -omf=elf -DXPRJ_default=$(CND_CONF)    -Wa,-MD,"${OBJECTDIR}/mcc_generated_files/where_was_i.o.d",--defsym=__MPLAB_BUILD=1,-g,--no-relax$(MP_EXTRA_AS_POST)  -mdfp="${DFP_DIR}/xc16"
	
endif

# ------------------------------------------------------------------------------------
# Rules for buildStep: assemblePreproc
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
${OBJECTDIR}/_ext/1315575026/portasm_dsPIC.o: ../Source/FreeRTOS/portable/MPLAB/portasm_dsPIC.S  .generated_files/flags/default/11f2f248607b076d61d7ee205048b366f29164f8 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1315575026" 
	@${RM} ${OBJECTDIR}/_ext/1315575026/portasm_dsPIC.o.d 
	@${RM} ${OBJECTDIR}/_ext/1315575026/portasm_dsPIC.o 
	${MP_CC} $(MP_EXTRA_AS_PRE)  ../Source/FreeRTOS/portable/MPLAB/portasm_dsPIC.S  -o ${OBJECTDIR}/_ext/1315575026/portasm_dsPIC.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/1315575026/portasm_dsPIC.o.d"  -D__DEBUG   -omf=elf -DXPRJ_default=$(CND_CONF)    -Wa,-MD,"${OBJECTDIR}/_ext/1315575026/portasm_dsPIC.o.asm.d",--defsym=__MPLAB_BUILD=1,--defsym=__ICD2RAM=1,--defsym=__MPLAB_DEBUG=1,--defsym=__DEBUG=1,,-g,--no-relax$(MP_EXTRA_AS_POST)  -mdfp="${DFP_DIR}/xc16"
	
else
${OBJECTDIR}/_ext/1315575026/portasm_dsPIC.o: ../Source/FreeRTOS/portable/MPLAB/portasm_dsPIC.S  .generated_files/flags/default/ccef5bfd3c2410257d89048400409117b27ff630 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1315575026" 
	@${RM} ${OBJECTDIR}/_ext/1315575026/portasm_dsPIC.o.d 
	@${RM} ${OBJECTDIR}/_ext/1315575026/portasm_dsPIC.o 
	${MP_CC} $(MP_EXTRA_AS_PRE)  ../Source/FreeRTOS/portable/MPLAB/portasm_dsPIC.S  -o ${OBJECTDIR}/_ext/1315575026/portasm_dsPIC.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/1315575026/portasm_dsPIC.o.d"  -omf=elf -DXPRJ_default=$(CND_CONF)    -Wa,-MD,"${OBJECTDIR}/_ext/1315575026/portasm_dsPIC.o.asm.d",--defsym=__MPLAB_BUILD=1,-g,--no-relax$(MP_EXTRA_AS_POST)  -mdfp="${DFP_DIR}/xc16"
	
endif

# ------------------------------------------------------------------------------------
# Rules for buildStep: link
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
${DISTDIR}/smart-controller.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}: ${OBJECTFILES}  nbproject/Makefile-${CND_CONF}.mk    
	@${MKDIR} ${DISTDIR} 
	${MP_CC} $(MP_EXTRA_LD_PRE)  -o ${DISTDIR}/smart-controller.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}  ${OBJECTFILES_QUOTED_IF_SPACED}      -mcpu=$(MP_PROCESSOR_OPTION)        -D__DEBUG=__DEBUG   -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)   -mreserve=data@0x1000:0x101B -mreserve=data@0x101C:0x101D -mreserve=data@0x101E:0x101F -mreserve=data@0x1020:0x1021 -mreserve=data@0x1022:0x1023 -mreserve=data@0x1024:0x1027 -mreserve=data@0x1028:0x104F   -Wl,--local-stack,,--defsym=__MPLAB_BUILD=1,--defsym=__MPLAB_DEBUG=1,--defsym=__DEBUG=1,-D__DEBUG=__DEBUG,,$(MP_LINKER_FILE_OPTION),--stack=16,--check-sections,--data-init,--pack-data,--handles,--isr,--no-gc-sections,--fill-upper=0,--stackguard=16,--no-force-link,--smart-io,-Map="${DISTDIR}/${PROJECTNAME}.${IMAGE_TYPE}.map",--report-mem,--memorysummary,${DISTDIR}/memoryfile.xml$(MP_EXTRA_LD_POST)  -mdfp="${DFP_DIR}/xc16" 
	
else
${DISTDIR}/smart-controller.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}: ${OBJECTFILES}  nbproject/Makefile-${CND_CONF}.mk   
	@${MKDIR} ${DISTDIR} 
	${MP_CC} $(MP_EXTRA_LD_PRE)  -o ${DISTDIR}/smart-controller.X.${IMAGE_TYPE}.${DEBUGGABLE_SUFFIX}  ${OBJECTFILES_QUOTED_IF_SPACED}      -mcpu=$(MP_PROCESSOR_OPTION)        -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -Wl,--local-stack,,--defsym=__MPLAB_BUILD=1,$(MP_LINKER_FILE_OPTION),--stack=16,--check-sections,--data-init,--pack-data,--handles,--isr,--no-gc-sections,--fill-upper=0,--stackguard=16,--no-force-link,--smart-io,-Map="${DISTDIR}/${PROJECTNAME}.${IMAGE_TYPE}.map",--report-mem,--memorysummary,${DISTDIR}/memoryfile.xml$(MP_EXTRA_LD_POST)  -mdfp="${DFP_DIR}/xc16" 
	${MP_CC_DIR}\\xc16-bin2hex ${DISTDIR}/smart-controller.X.${IMAGE_TYPE}.${DEBUGGABLE_SUFFIX} -a  -omf=elf   -mdfp="${DFP_DIR}/xc16" 
	
endif


# Subprojects
.build-subprojects:


# Subprojects
.clean-subprojects:

# Clean Targets
.clean-conf: ${CLEAN_SUBPROJECTS}
	${RM} -r ${OBJECTDIR}
	${RM} -r ${DISTDIR}

# Enable dependency checking
.dep.inc: .depcheck-impl

DEPFILES=$(wildcard ${POSSIBLE_DEPFILES})
ifneq (${DEPFILES},)
include ${DEPFILES}
endif
