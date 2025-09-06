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
SOURCEFILES_QUOTED_IF_SPACED=../Source/FreeRTOS/croutine.c ../Source/FreeRTOS/freertos_hooks.c ../Source/FreeRTOS/list.c ../Source/FreeRTOS/queue.c ../Source/FreeRTOS/tasks.c ../Source/FreeRTOS/timers.c ../Source/FreeRTOS/portable/MPLAB/port.c ../Source/FreeRTOS/portable/MPLAB/portasm_dsPIC.S ../Source/FreeRTOS/portable/MemMang/heap_5.c mcc_generated_files/clock.c mcc_generated_files/interrupt_manager.c mcc_generated_files/where_was_i.s mcc_generated_files/system.c mcc_generated_files/traps.c mcc_generated_files/mcc.c mcc_generated_files/reset.c mcc_generated_files/pin_manager.c mcc_generated_files/uart2.c mcc_generated_files/uart1.c mcc_generated_files/i2c1.c mcc_generated_files/tmr5.c mcc_generated_files/ext_int.c ../Source/MiddleWare/EEPROM/eeprom.c ../Source/MiddleWare/GPIO_Wrapper/GPIO_Wrapper.c ../Source/MiddleWare/modbus_RTU/modbus_rtu.c ../Source/MiddleWare/Segment_Led/segment_led.c ../Source/MiddleWare/WDT/wdt.c main.c mcc_generated_files/tmr2.c

# Object Files Quoted if spaced
OBJECTFILES_QUOTED_IF_SPACED=${OBJECTDIR}/_ext/1863134921/croutine.o ${OBJECTDIR}/_ext/1863134921/freertos_hooks.o ${OBJECTDIR}/_ext/1863134921/list.o ${OBJECTDIR}/_ext/1863134921/queue.o ${OBJECTDIR}/_ext/1863134921/tasks.o ${OBJECTDIR}/_ext/1863134921/timers.o ${OBJECTDIR}/_ext/1315575026/port.o ${OBJECTDIR}/_ext/1315575026/portasm_dsPIC.o ${OBJECTDIR}/_ext/915135802/heap_5.o ${OBJECTDIR}/mcc_generated_files/clock.o ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o ${OBJECTDIR}/mcc_generated_files/where_was_i.o ${OBJECTDIR}/mcc_generated_files/system.o ${OBJECTDIR}/mcc_generated_files/traps.o ${OBJECTDIR}/mcc_generated_files/mcc.o ${OBJECTDIR}/mcc_generated_files/reset.o ${OBJECTDIR}/mcc_generated_files/pin_manager.o ${OBJECTDIR}/mcc_generated_files/uart2.o ${OBJECTDIR}/mcc_generated_files/uart1.o ${OBJECTDIR}/mcc_generated_files/i2c1.o ${OBJECTDIR}/mcc_generated_files/tmr5.o ${OBJECTDIR}/mcc_generated_files/ext_int.o ${OBJECTDIR}/_ext/859541640/eeprom.o ${OBJECTDIR}/_ext/720216443/GPIO_Wrapper.o ${OBJECTDIR}/_ext/458956362/modbus_rtu.o ${OBJECTDIR}/_ext/2085872057/segment_led.o ${OBJECTDIR}/_ext/1460164945/wdt.o ${OBJECTDIR}/main.o ${OBJECTDIR}/mcc_generated_files/tmr2.o
POSSIBLE_DEPFILES=${OBJECTDIR}/_ext/1863134921/croutine.o.d ${OBJECTDIR}/_ext/1863134921/freertos_hooks.o.d ${OBJECTDIR}/_ext/1863134921/list.o.d ${OBJECTDIR}/_ext/1863134921/queue.o.d ${OBJECTDIR}/_ext/1863134921/tasks.o.d ${OBJECTDIR}/_ext/1863134921/timers.o.d ${OBJECTDIR}/_ext/1315575026/port.o.d ${OBJECTDIR}/_ext/1315575026/portasm_dsPIC.o.d ${OBJECTDIR}/_ext/915135802/heap_5.o.d ${OBJECTDIR}/mcc_generated_files/clock.o.d ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o.d ${OBJECTDIR}/mcc_generated_files/where_was_i.o.d ${OBJECTDIR}/mcc_generated_files/system.o.d ${OBJECTDIR}/mcc_generated_files/traps.o.d ${OBJECTDIR}/mcc_generated_files/mcc.o.d ${OBJECTDIR}/mcc_generated_files/reset.o.d ${OBJECTDIR}/mcc_generated_files/pin_manager.o.d ${OBJECTDIR}/mcc_generated_files/uart2.o.d ${OBJECTDIR}/mcc_generated_files/uart1.o.d ${OBJECTDIR}/mcc_generated_files/i2c1.o.d ${OBJECTDIR}/mcc_generated_files/tmr5.o.d ${OBJECTDIR}/mcc_generated_files/ext_int.o.d ${OBJECTDIR}/_ext/859541640/eeprom.o.d ${OBJECTDIR}/_ext/720216443/GPIO_Wrapper.o.d ${OBJECTDIR}/_ext/458956362/modbus_rtu.o.d ${OBJECTDIR}/_ext/2085872057/segment_led.o.d ${OBJECTDIR}/_ext/1460164945/wdt.o.d ${OBJECTDIR}/main.o.d ${OBJECTDIR}/mcc_generated_files/tmr2.o.d

# Object Files
OBJECTFILES=${OBJECTDIR}/_ext/1863134921/croutine.o ${OBJECTDIR}/_ext/1863134921/freertos_hooks.o ${OBJECTDIR}/_ext/1863134921/list.o ${OBJECTDIR}/_ext/1863134921/queue.o ${OBJECTDIR}/_ext/1863134921/tasks.o ${OBJECTDIR}/_ext/1863134921/timers.o ${OBJECTDIR}/_ext/1315575026/port.o ${OBJECTDIR}/_ext/1315575026/portasm_dsPIC.o ${OBJECTDIR}/_ext/915135802/heap_5.o ${OBJECTDIR}/mcc_generated_files/clock.o ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o ${OBJECTDIR}/mcc_generated_files/where_was_i.o ${OBJECTDIR}/mcc_generated_files/system.o ${OBJECTDIR}/mcc_generated_files/traps.o ${OBJECTDIR}/mcc_generated_files/mcc.o ${OBJECTDIR}/mcc_generated_files/reset.o ${OBJECTDIR}/mcc_generated_files/pin_manager.o ${OBJECTDIR}/mcc_generated_files/uart2.o ${OBJECTDIR}/mcc_generated_files/uart1.o ${OBJECTDIR}/mcc_generated_files/i2c1.o ${OBJECTDIR}/mcc_generated_files/tmr5.o ${OBJECTDIR}/mcc_generated_files/ext_int.o ${OBJECTDIR}/_ext/859541640/eeprom.o ${OBJECTDIR}/_ext/720216443/GPIO_Wrapper.o ${OBJECTDIR}/_ext/458956362/modbus_rtu.o ${OBJECTDIR}/_ext/2085872057/segment_led.o ${OBJECTDIR}/_ext/1460164945/wdt.o ${OBJECTDIR}/main.o ${OBJECTDIR}/mcc_generated_files/tmr2.o

# Source Files
SOURCEFILES=../Source/FreeRTOS/croutine.c ../Source/FreeRTOS/freertos_hooks.c ../Source/FreeRTOS/list.c ../Source/FreeRTOS/queue.c ../Source/FreeRTOS/tasks.c ../Source/FreeRTOS/timers.c ../Source/FreeRTOS/portable/MPLAB/port.c ../Source/FreeRTOS/portable/MPLAB/portasm_dsPIC.S ../Source/FreeRTOS/portable/MemMang/heap_5.c mcc_generated_files/clock.c mcc_generated_files/interrupt_manager.c mcc_generated_files/where_was_i.s mcc_generated_files/system.c mcc_generated_files/traps.c mcc_generated_files/mcc.c mcc_generated_files/reset.c mcc_generated_files/pin_manager.c mcc_generated_files/uart2.c mcc_generated_files/uart1.c mcc_generated_files/i2c1.c mcc_generated_files/tmr5.c mcc_generated_files/ext_int.c ../Source/MiddleWare/EEPROM/eeprom.c ../Source/MiddleWare/GPIO_Wrapper/GPIO_Wrapper.c ../Source/MiddleWare/modbus_RTU/modbus_rtu.c ../Source/MiddleWare/Segment_Led/segment_led.c ../Source/MiddleWare/WDT/wdt.c main.c mcc_generated_files/tmr2.c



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
${OBJECTDIR}/_ext/1863134921/croutine.o: ../Source/FreeRTOS/croutine.c  .generated_files/flags/default/46ee58d4213da4f3ae46a6bc6fe3b52ec1d1e9a5 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1863134921" 
	@${RM} ${OBJECTDIR}/_ext/1863134921/croutine.o.d 
	@${RM} ${OBJECTDIR}/_ext/1863134921/croutine.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/FreeRTOS/croutine.c  -o ${OBJECTDIR}/_ext/1863134921/croutine.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/1863134921/croutine.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/1863134921/freertos_hooks.o: ../Source/FreeRTOS/freertos_hooks.c  .generated_files/flags/default/c4f810b4dce7dc8457be8c17f5b537eaa20d4883 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1863134921" 
	@${RM} ${OBJECTDIR}/_ext/1863134921/freertos_hooks.o.d 
	@${RM} ${OBJECTDIR}/_ext/1863134921/freertos_hooks.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/FreeRTOS/freertos_hooks.c  -o ${OBJECTDIR}/_ext/1863134921/freertos_hooks.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/1863134921/freertos_hooks.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/1863134921/list.o: ../Source/FreeRTOS/list.c  .generated_files/flags/default/56eb365e8c1bfd672916eed31856b5869dce0982 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1863134921" 
	@${RM} ${OBJECTDIR}/_ext/1863134921/list.o.d 
	@${RM} ${OBJECTDIR}/_ext/1863134921/list.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/FreeRTOS/list.c  -o ${OBJECTDIR}/_ext/1863134921/list.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/1863134921/list.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/1863134921/queue.o: ../Source/FreeRTOS/queue.c  .generated_files/flags/default/4a9b129cbaefa07cbaec009068eb5e24669a83bd .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1863134921" 
	@${RM} ${OBJECTDIR}/_ext/1863134921/queue.o.d 
	@${RM} ${OBJECTDIR}/_ext/1863134921/queue.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/FreeRTOS/queue.c  -o ${OBJECTDIR}/_ext/1863134921/queue.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/1863134921/queue.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/1863134921/tasks.o: ../Source/FreeRTOS/tasks.c  .generated_files/flags/default/375525b60074187a3cc87aaae1dd69da469ef505 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1863134921" 
	@${RM} ${OBJECTDIR}/_ext/1863134921/tasks.o.d 
	@${RM} ${OBJECTDIR}/_ext/1863134921/tasks.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/FreeRTOS/tasks.c  -o ${OBJECTDIR}/_ext/1863134921/tasks.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/1863134921/tasks.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/1863134921/timers.o: ../Source/FreeRTOS/timers.c  .generated_files/flags/default/f9fe60eb5ab34d7149552b402554a26e7d7e5205 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1863134921" 
	@${RM} ${OBJECTDIR}/_ext/1863134921/timers.o.d 
	@${RM} ${OBJECTDIR}/_ext/1863134921/timers.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/FreeRTOS/timers.c  -o ${OBJECTDIR}/_ext/1863134921/timers.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/1863134921/timers.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/1315575026/port.o: ../Source/FreeRTOS/portable/MPLAB/port.c  .generated_files/flags/default/f9868030c55b343e98e3b52aadfe8d87e62c917a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1315575026" 
	@${RM} ${OBJECTDIR}/_ext/1315575026/port.o.d 
	@${RM} ${OBJECTDIR}/_ext/1315575026/port.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/FreeRTOS/portable/MPLAB/port.c  -o ${OBJECTDIR}/_ext/1315575026/port.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/1315575026/port.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/915135802/heap_5.o: ../Source/FreeRTOS/portable/MemMang/heap_5.c  .generated_files/flags/default/bec17c7fa6283a1591fc156a092f4915b74b4fe8 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/915135802" 
	@${RM} ${OBJECTDIR}/_ext/915135802/heap_5.o.d 
	@${RM} ${OBJECTDIR}/_ext/915135802/heap_5.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/FreeRTOS/portable/MemMang/heap_5.c  -o ${OBJECTDIR}/_ext/915135802/heap_5.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/915135802/heap_5.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/clock.o: mcc_generated_files/clock.c  .generated_files/flags/default/95ac122a0f2d85972f705395b1cc961b705ac6a7 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/clock.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/clock.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/clock.c  -o ${OBJECTDIR}/mcc_generated_files/clock.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/clock.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/interrupt_manager.o: mcc_generated_files/interrupt_manager.c  .generated_files/flags/default/77bd0857549cf90f9a64b5bbd572cb8c67705e66 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/interrupt_manager.c  -o ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/interrupt_manager.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/system.o: mcc_generated_files/system.c  .generated_files/flags/default/b9b035b4b68e75a1ee9c00d5e6ce0cd0285f0a1b .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/system.c  -o ${OBJECTDIR}/mcc_generated_files/system.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/system.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/traps.o: mcc_generated_files/traps.c  .generated_files/flags/default/806604af78910d0d115c62038b14e212c16503b3 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/traps.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/traps.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/traps.c  -o ${OBJECTDIR}/mcc_generated_files/traps.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/traps.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/mcc.o: mcc_generated_files/mcc.c  .generated_files/flags/default/68e9e5f81ca96a72d5ce09ba23e85d93abb938aa .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/mcc.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/mcc.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/mcc.c  -o ${OBJECTDIR}/mcc_generated_files/mcc.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/mcc.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/reset.o: mcc_generated_files/reset.c  .generated_files/flags/default/32b78e63b835118f635d2d2116cbbca8d1527fe6 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/reset.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/reset.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/reset.c  -o ${OBJECTDIR}/mcc_generated_files/reset.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/reset.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/pin_manager.o: mcc_generated_files/pin_manager.c  .generated_files/flags/default/b720e20b6a7bb86c3e411852a6470d3810fae957 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/pin_manager.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/pin_manager.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/pin_manager.c  -o ${OBJECTDIR}/mcc_generated_files/pin_manager.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/pin_manager.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/uart2.o: mcc_generated_files/uart2.c  .generated_files/flags/default/798ab4d12efb7daecb1c7c0f6cf6a7ca565eec2a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart2.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart2.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/uart2.c  -o ${OBJECTDIR}/mcc_generated_files/uart2.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/uart2.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/uart1.o: mcc_generated_files/uart1.c  .generated_files/flags/default/d3ba20a5c34432c12a1e3d100c2a036a730d1fc6 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart1.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart1.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/uart1.c  -o ${OBJECTDIR}/mcc_generated_files/uart1.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/uart1.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/i2c1.o: mcc_generated_files/i2c1.c  .generated_files/flags/default/ce18bb92d6c27e08d23a161ca0676be395daf210 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/i2c1.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/i2c1.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/i2c1.c  -o ${OBJECTDIR}/mcc_generated_files/i2c1.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/i2c1.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/tmr5.o: mcc_generated_files/tmr5.c  .generated_files/flags/default/3c6afa303685b15e5a33bdb9148e22a9eabc2bed .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tmr5.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tmr5.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/tmr5.c  -o ${OBJECTDIR}/mcc_generated_files/tmr5.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/tmr5.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/ext_int.o: mcc_generated_files/ext_int.c  .generated_files/flags/default/e5f54b3e1786b6402a7ff7640b51fbf9079098d6 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/ext_int.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/ext_int.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/ext_int.c  -o ${OBJECTDIR}/mcc_generated_files/ext_int.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/ext_int.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/859541640/eeprom.o: ../Source/MiddleWare/EEPROM/eeprom.c  .generated_files/flags/default/1aae5930217f4957f2ca6394b49d8f74d4587c29 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/859541640" 
	@${RM} ${OBJECTDIR}/_ext/859541640/eeprom.o.d 
	@${RM} ${OBJECTDIR}/_ext/859541640/eeprom.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/MiddleWare/EEPROM/eeprom.c  -o ${OBJECTDIR}/_ext/859541640/eeprom.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/859541640/eeprom.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/720216443/GPIO_Wrapper.o: ../Source/MiddleWare/GPIO_Wrapper/GPIO_Wrapper.c  .generated_files/flags/default/e094277adc0a933d68cc436b6dde90e0e2bfd2cc .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/720216443" 
	@${RM} ${OBJECTDIR}/_ext/720216443/GPIO_Wrapper.o.d 
	@${RM} ${OBJECTDIR}/_ext/720216443/GPIO_Wrapper.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/MiddleWare/GPIO_Wrapper/GPIO_Wrapper.c  -o ${OBJECTDIR}/_ext/720216443/GPIO_Wrapper.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/720216443/GPIO_Wrapper.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/458956362/modbus_rtu.o: ../Source/MiddleWare/modbus_RTU/modbus_rtu.c  .generated_files/flags/default/9a27051f7c6b92d3b20abccf27c2293fa290453a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/458956362" 
	@${RM} ${OBJECTDIR}/_ext/458956362/modbus_rtu.o.d 
	@${RM} ${OBJECTDIR}/_ext/458956362/modbus_rtu.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/MiddleWare/modbus_RTU/modbus_rtu.c  -o ${OBJECTDIR}/_ext/458956362/modbus_rtu.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/458956362/modbus_rtu.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/2085872057/segment_led.o: ../Source/MiddleWare/Segment_Led/segment_led.c  .generated_files/flags/default/dcba39daab9ef04a7f0b26e1c74f7cdb86cf26f9 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2085872057" 
	@${RM} ${OBJECTDIR}/_ext/2085872057/segment_led.o.d 
	@${RM} ${OBJECTDIR}/_ext/2085872057/segment_led.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/MiddleWare/Segment_Led/segment_led.c  -o ${OBJECTDIR}/_ext/2085872057/segment_led.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/2085872057/segment_led.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/1460164945/wdt.o: ../Source/MiddleWare/WDT/wdt.c  .generated_files/flags/default/10657f53f0462aef44a70af15c09b78b9769379 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1460164945" 
	@${RM} ${OBJECTDIR}/_ext/1460164945/wdt.o.d 
	@${RM} ${OBJECTDIR}/_ext/1460164945/wdt.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/MiddleWare/WDT/wdt.c  -o ${OBJECTDIR}/_ext/1460164945/wdt.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/1460164945/wdt.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/main.o: main.c  .generated_files/flags/default/e6b3b1ebffa379333abe53d3eace9b3276ee9e19 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}" 
	@${RM} ${OBJECTDIR}/main.o.d 
	@${RM} ${OBJECTDIR}/main.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  main.c  -o ${OBJECTDIR}/main.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/main.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/tmr2.o: mcc_generated_files/tmr2.c  .generated_files/flags/default/6ee00b53c3b102bd38f1f6dd9d6ee48be411746e .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tmr2.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tmr2.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/tmr2.c  -o ${OBJECTDIR}/mcc_generated_files/tmr2.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/tmr2.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
else
${OBJECTDIR}/_ext/1863134921/croutine.o: ../Source/FreeRTOS/croutine.c  .generated_files/flags/default/f23d47620c717b9afcc89ff8541a6053b5e0cf8 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1863134921" 
	@${RM} ${OBJECTDIR}/_ext/1863134921/croutine.o.d 
	@${RM} ${OBJECTDIR}/_ext/1863134921/croutine.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/FreeRTOS/croutine.c  -o ${OBJECTDIR}/_ext/1863134921/croutine.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/1863134921/croutine.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/1863134921/freertos_hooks.o: ../Source/FreeRTOS/freertos_hooks.c  .generated_files/flags/default/c1004e0dc5bf0f584a019a3a1e7a3ef04ab449aa .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1863134921" 
	@${RM} ${OBJECTDIR}/_ext/1863134921/freertos_hooks.o.d 
	@${RM} ${OBJECTDIR}/_ext/1863134921/freertos_hooks.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/FreeRTOS/freertos_hooks.c  -o ${OBJECTDIR}/_ext/1863134921/freertos_hooks.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/1863134921/freertos_hooks.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/1863134921/list.o: ../Source/FreeRTOS/list.c  .generated_files/flags/default/af28dbdd2ce826aebfb7e816ec58e5552e4b6d16 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1863134921" 
	@${RM} ${OBJECTDIR}/_ext/1863134921/list.o.d 
	@${RM} ${OBJECTDIR}/_ext/1863134921/list.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/FreeRTOS/list.c  -o ${OBJECTDIR}/_ext/1863134921/list.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/1863134921/list.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/1863134921/queue.o: ../Source/FreeRTOS/queue.c  .generated_files/flags/default/f39ec1161a0bebb514284087597ea53902d3897d .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1863134921" 
	@${RM} ${OBJECTDIR}/_ext/1863134921/queue.o.d 
	@${RM} ${OBJECTDIR}/_ext/1863134921/queue.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/FreeRTOS/queue.c  -o ${OBJECTDIR}/_ext/1863134921/queue.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/1863134921/queue.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/1863134921/tasks.o: ../Source/FreeRTOS/tasks.c  .generated_files/flags/default/84efdc9df5d2a37f8c752cfd33fb8ee327fcca8 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1863134921" 
	@${RM} ${OBJECTDIR}/_ext/1863134921/tasks.o.d 
	@${RM} ${OBJECTDIR}/_ext/1863134921/tasks.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/FreeRTOS/tasks.c  -o ${OBJECTDIR}/_ext/1863134921/tasks.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/1863134921/tasks.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/1863134921/timers.o: ../Source/FreeRTOS/timers.c  .generated_files/flags/default/dda0d3ba5fbee62f3da991288858634f1ec987d1 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1863134921" 
	@${RM} ${OBJECTDIR}/_ext/1863134921/timers.o.d 
	@${RM} ${OBJECTDIR}/_ext/1863134921/timers.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/FreeRTOS/timers.c  -o ${OBJECTDIR}/_ext/1863134921/timers.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/1863134921/timers.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/1315575026/port.o: ../Source/FreeRTOS/portable/MPLAB/port.c  .generated_files/flags/default/faf2e5c7e5e6e16393bc42215e407a28cc2d4d9e .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1315575026" 
	@${RM} ${OBJECTDIR}/_ext/1315575026/port.o.d 
	@${RM} ${OBJECTDIR}/_ext/1315575026/port.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/FreeRTOS/portable/MPLAB/port.c  -o ${OBJECTDIR}/_ext/1315575026/port.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/1315575026/port.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/915135802/heap_5.o: ../Source/FreeRTOS/portable/MemMang/heap_5.c  .generated_files/flags/default/12cac12b85a932418851555ff4d77029703f946e .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/915135802" 
	@${RM} ${OBJECTDIR}/_ext/915135802/heap_5.o.d 
	@${RM} ${OBJECTDIR}/_ext/915135802/heap_5.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/FreeRTOS/portable/MemMang/heap_5.c  -o ${OBJECTDIR}/_ext/915135802/heap_5.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/915135802/heap_5.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/clock.o: mcc_generated_files/clock.c  .generated_files/flags/default/141ad060d5e4ce70edaeebe53f212f1c631e37d7 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/clock.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/clock.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/clock.c  -o ${OBJECTDIR}/mcc_generated_files/clock.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/clock.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/interrupt_manager.o: mcc_generated_files/interrupt_manager.c  .generated_files/flags/default/38c8ea270deefc43184a649b0f270728c8a9d7c .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/interrupt_manager.c  -o ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/interrupt_manager.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/system.o: mcc_generated_files/system.c  .generated_files/flags/default/83702766751981290509ae9e65bb48cedf7dd44d .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/system.c  -o ${OBJECTDIR}/mcc_generated_files/system.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/system.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/traps.o: mcc_generated_files/traps.c  .generated_files/flags/default/82dd8f0ed654f004b292cb658d1f7ad7d9902d5b .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/traps.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/traps.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/traps.c  -o ${OBJECTDIR}/mcc_generated_files/traps.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/traps.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/mcc.o: mcc_generated_files/mcc.c  .generated_files/flags/default/c347a13bc7c4917dcacd7b58d9e1f591d48a3f5e .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/mcc.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/mcc.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/mcc.c  -o ${OBJECTDIR}/mcc_generated_files/mcc.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/mcc.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/reset.o: mcc_generated_files/reset.c  .generated_files/flags/default/2f9ec2781ac6558234bdbfefb26274ff52eafc08 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/reset.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/reset.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/reset.c  -o ${OBJECTDIR}/mcc_generated_files/reset.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/reset.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/pin_manager.o: mcc_generated_files/pin_manager.c  .generated_files/flags/default/92b87be2033f99fad77d327bca324842fa468024 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/pin_manager.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/pin_manager.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/pin_manager.c  -o ${OBJECTDIR}/mcc_generated_files/pin_manager.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/pin_manager.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/uart2.o: mcc_generated_files/uart2.c  .generated_files/flags/default/b4d3c5b7fff6b85f72b212a1bb5b42e6986622a4 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart2.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart2.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/uart2.c  -o ${OBJECTDIR}/mcc_generated_files/uart2.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/uart2.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/uart1.o: mcc_generated_files/uart1.c  .generated_files/flags/default/7a938916f47b8a8b24a303f84fe00ebbe4cff220 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart1.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart1.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/uart1.c  -o ${OBJECTDIR}/mcc_generated_files/uart1.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/uart1.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/i2c1.o: mcc_generated_files/i2c1.c  .generated_files/flags/default/46795a877078e5b5a8489ec0f20fa65717a954aa .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/i2c1.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/i2c1.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/i2c1.c  -o ${OBJECTDIR}/mcc_generated_files/i2c1.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/i2c1.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/tmr5.o: mcc_generated_files/tmr5.c  .generated_files/flags/default/cf5a2ae8ee2b546c8009b217049c59f531d9a730 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tmr5.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tmr5.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/tmr5.c  -o ${OBJECTDIR}/mcc_generated_files/tmr5.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/tmr5.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/ext_int.o: mcc_generated_files/ext_int.c  .generated_files/flags/default/98b313c3c235966d2028aacbf38999036db57e4c .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/ext_int.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/ext_int.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/ext_int.c  -o ${OBJECTDIR}/mcc_generated_files/ext_int.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/ext_int.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/859541640/eeprom.o: ../Source/MiddleWare/EEPROM/eeprom.c  .generated_files/flags/default/ec40483a68d5f9b8daed8f46238a93d9656116c3 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/859541640" 
	@${RM} ${OBJECTDIR}/_ext/859541640/eeprom.o.d 
	@${RM} ${OBJECTDIR}/_ext/859541640/eeprom.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/MiddleWare/EEPROM/eeprom.c  -o ${OBJECTDIR}/_ext/859541640/eeprom.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/859541640/eeprom.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/720216443/GPIO_Wrapper.o: ../Source/MiddleWare/GPIO_Wrapper/GPIO_Wrapper.c  .generated_files/flags/default/6d6c660418dbbff3f21dbab03dd014d5b4549f9a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/720216443" 
	@${RM} ${OBJECTDIR}/_ext/720216443/GPIO_Wrapper.o.d 
	@${RM} ${OBJECTDIR}/_ext/720216443/GPIO_Wrapper.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/MiddleWare/GPIO_Wrapper/GPIO_Wrapper.c  -o ${OBJECTDIR}/_ext/720216443/GPIO_Wrapper.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/720216443/GPIO_Wrapper.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/458956362/modbus_rtu.o: ../Source/MiddleWare/modbus_RTU/modbus_rtu.c  .generated_files/flags/default/e94ffb397deede3a0b8577b814297aa856c85d91 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/458956362" 
	@${RM} ${OBJECTDIR}/_ext/458956362/modbus_rtu.o.d 
	@${RM} ${OBJECTDIR}/_ext/458956362/modbus_rtu.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/MiddleWare/modbus_RTU/modbus_rtu.c  -o ${OBJECTDIR}/_ext/458956362/modbus_rtu.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/458956362/modbus_rtu.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/2085872057/segment_led.o: ../Source/MiddleWare/Segment_Led/segment_led.c  .generated_files/flags/default/98eaecb75d05b226dee9d0644b72c8a71b500588 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2085872057" 
	@${RM} ${OBJECTDIR}/_ext/2085872057/segment_led.o.d 
	@${RM} ${OBJECTDIR}/_ext/2085872057/segment_led.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/MiddleWare/Segment_Led/segment_led.c  -o ${OBJECTDIR}/_ext/2085872057/segment_led.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/2085872057/segment_led.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/1460164945/wdt.o: ../Source/MiddleWare/WDT/wdt.c  .generated_files/flags/default/daf2db7fdc0661c6bfcdc752ccf6ca46fcaddefa .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1460164945" 
	@${RM} ${OBJECTDIR}/_ext/1460164945/wdt.o.d 
	@${RM} ${OBJECTDIR}/_ext/1460164945/wdt.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/MiddleWare/WDT/wdt.c  -o ${OBJECTDIR}/_ext/1460164945/wdt.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/1460164945/wdt.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/main.o: main.c  .generated_files/flags/default/97026b8faeae681928e7681911a4de0dc7b0a2c4 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}" 
	@${RM} ${OBJECTDIR}/main.o.d 
	@${RM} ${OBJECTDIR}/main.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  main.c  -o ${OBJECTDIR}/main.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/main.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/tmr2.o: mcc_generated_files/tmr2.c  .generated_files/flags/default/4e222f45c472d1c835768591f7c43f14dd9c7f79 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tmr2.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tmr2.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/tmr2.c  -o ${OBJECTDIR}/mcc_generated_files/tmr2.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/tmr2.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/FreeRTOS" -I"../Source/FreeRTOS/include" -I"../Source/FreeRTOS/portable/MemMang" -I"../Source/FreeRTOS/portable/MPLAB" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/DebugPrint" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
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
