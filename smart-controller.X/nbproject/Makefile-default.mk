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
SOURCEFILES_QUOTED_IF_SPACED=FreeRTOS/croutine.c FreeRTOS/list.c FreeRTOS/queue.c FreeRTOS/tasks.c FreeRTOS/timers.c FreeRTOS/portable/MemMang/heap_1.c FreeRTOS/portable/MPLAB/port.c FreeRTOS/portable/MPLAB/portasm_dsPIC.S freertos_hooks.c Lib_Dev/led_7seg/led_7seg.c Lib_Dev/modbus_RTU/modbus_rtu.c mcc_generated_files/clock.c mcc_generated_files/interrupt_manager.c mcc_generated_files/where_was_i.s mcc_generated_files/system.c mcc_generated_files/traps.c mcc_generated_files/mcc.c mcc_generated_files/reset.c mcc_generated_files/pin_manager.c mcc_generated_files/uart2.c mcc_generated_files/uart1.c main.c mcc_generated_files/i2c1.c Lib_Dev/EEPROM/eeprom.c

# Object Files Quoted if spaced
OBJECTFILES_QUOTED_IF_SPACED=${OBJECTDIR}/FreeRTOS/croutine.o ${OBJECTDIR}/FreeRTOS/list.o ${OBJECTDIR}/FreeRTOS/queue.o ${OBJECTDIR}/FreeRTOS/tasks.o ${OBJECTDIR}/FreeRTOS/timers.o ${OBJECTDIR}/FreeRTOS/portable/MemMang/heap_1.o ${OBJECTDIR}/FreeRTOS/portable/MPLAB/port.o ${OBJECTDIR}/FreeRTOS/portable/MPLAB/portasm_dsPIC.o ${OBJECTDIR}/freertos_hooks.o ${OBJECTDIR}/Lib_Dev/led_7seg/led_7seg.o ${OBJECTDIR}/Lib_Dev/modbus_RTU/modbus_rtu.o ${OBJECTDIR}/mcc_generated_files/clock.o ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o ${OBJECTDIR}/mcc_generated_files/where_was_i.o ${OBJECTDIR}/mcc_generated_files/system.o ${OBJECTDIR}/mcc_generated_files/traps.o ${OBJECTDIR}/mcc_generated_files/mcc.o ${OBJECTDIR}/mcc_generated_files/reset.o ${OBJECTDIR}/mcc_generated_files/pin_manager.o ${OBJECTDIR}/mcc_generated_files/uart2.o ${OBJECTDIR}/mcc_generated_files/uart1.o ${OBJECTDIR}/main.o ${OBJECTDIR}/mcc_generated_files/i2c1.o ${OBJECTDIR}/Lib_Dev/EEPROM/eeprom.o
POSSIBLE_DEPFILES=${OBJECTDIR}/FreeRTOS/croutine.o.d ${OBJECTDIR}/FreeRTOS/list.o.d ${OBJECTDIR}/FreeRTOS/queue.o.d ${OBJECTDIR}/FreeRTOS/tasks.o.d ${OBJECTDIR}/FreeRTOS/timers.o.d ${OBJECTDIR}/FreeRTOS/portable/MemMang/heap_1.o.d ${OBJECTDIR}/FreeRTOS/portable/MPLAB/port.o.d ${OBJECTDIR}/FreeRTOS/portable/MPLAB/portasm_dsPIC.o.d ${OBJECTDIR}/freertos_hooks.o.d ${OBJECTDIR}/Lib_Dev/led_7seg/led_7seg.o.d ${OBJECTDIR}/Lib_Dev/modbus_RTU/modbus_rtu.o.d ${OBJECTDIR}/mcc_generated_files/clock.o.d ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o.d ${OBJECTDIR}/mcc_generated_files/where_was_i.o.d ${OBJECTDIR}/mcc_generated_files/system.o.d ${OBJECTDIR}/mcc_generated_files/traps.o.d ${OBJECTDIR}/mcc_generated_files/mcc.o.d ${OBJECTDIR}/mcc_generated_files/reset.o.d ${OBJECTDIR}/mcc_generated_files/pin_manager.o.d ${OBJECTDIR}/mcc_generated_files/uart2.o.d ${OBJECTDIR}/mcc_generated_files/uart1.o.d ${OBJECTDIR}/main.o.d ${OBJECTDIR}/mcc_generated_files/i2c1.o.d ${OBJECTDIR}/Lib_Dev/EEPROM/eeprom.o.d

# Object Files
OBJECTFILES=${OBJECTDIR}/FreeRTOS/croutine.o ${OBJECTDIR}/FreeRTOS/list.o ${OBJECTDIR}/FreeRTOS/queue.o ${OBJECTDIR}/FreeRTOS/tasks.o ${OBJECTDIR}/FreeRTOS/timers.o ${OBJECTDIR}/FreeRTOS/portable/MemMang/heap_1.o ${OBJECTDIR}/FreeRTOS/portable/MPLAB/port.o ${OBJECTDIR}/FreeRTOS/portable/MPLAB/portasm_dsPIC.o ${OBJECTDIR}/freertos_hooks.o ${OBJECTDIR}/Lib_Dev/led_7seg/led_7seg.o ${OBJECTDIR}/Lib_Dev/modbus_RTU/modbus_rtu.o ${OBJECTDIR}/mcc_generated_files/clock.o ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o ${OBJECTDIR}/mcc_generated_files/where_was_i.o ${OBJECTDIR}/mcc_generated_files/system.o ${OBJECTDIR}/mcc_generated_files/traps.o ${OBJECTDIR}/mcc_generated_files/mcc.o ${OBJECTDIR}/mcc_generated_files/reset.o ${OBJECTDIR}/mcc_generated_files/pin_manager.o ${OBJECTDIR}/mcc_generated_files/uart2.o ${OBJECTDIR}/mcc_generated_files/uart1.o ${OBJECTDIR}/main.o ${OBJECTDIR}/mcc_generated_files/i2c1.o ${OBJECTDIR}/Lib_Dev/EEPROM/eeprom.o

# Source Files
SOURCEFILES=FreeRTOS/croutine.c FreeRTOS/list.c FreeRTOS/queue.c FreeRTOS/tasks.c FreeRTOS/timers.c FreeRTOS/portable/MemMang/heap_1.c FreeRTOS/portable/MPLAB/port.c FreeRTOS/portable/MPLAB/portasm_dsPIC.S freertos_hooks.c Lib_Dev/led_7seg/led_7seg.c Lib_Dev/modbus_RTU/modbus_rtu.c mcc_generated_files/clock.c mcc_generated_files/interrupt_manager.c mcc_generated_files/where_was_i.s mcc_generated_files/system.c mcc_generated_files/traps.c mcc_generated_files/mcc.c mcc_generated_files/reset.c mcc_generated_files/pin_manager.c mcc_generated_files/uart2.c mcc_generated_files/uart1.c main.c mcc_generated_files/i2c1.c Lib_Dev/EEPROM/eeprom.c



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
${OBJECTDIR}/FreeRTOS/croutine.o: FreeRTOS/croutine.c  .generated_files/flags/default/269de43035b7b197a28b14856453d2c00a5de859 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/FreeRTOS" 
	@${RM} ${OBJECTDIR}/FreeRTOS/croutine.o.d 
	@${RM} ${OBJECTDIR}/FreeRTOS/croutine.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  FreeRTOS/croutine.c  -o ${OBJECTDIR}/FreeRTOS/croutine.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/FreeRTOS/croutine.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/FreeRTOS/list.o: FreeRTOS/list.c  .generated_files/flags/default/d56ac5dcaabf09db2c6edebe964da1b5ff8ab39 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/FreeRTOS" 
	@${RM} ${OBJECTDIR}/FreeRTOS/list.o.d 
	@${RM} ${OBJECTDIR}/FreeRTOS/list.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  FreeRTOS/list.c  -o ${OBJECTDIR}/FreeRTOS/list.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/FreeRTOS/list.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/FreeRTOS/queue.o: FreeRTOS/queue.c  .generated_files/flags/default/ba01d79eff3bfb4c8aa2c539ceea3acd3ca4d36d .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/FreeRTOS" 
	@${RM} ${OBJECTDIR}/FreeRTOS/queue.o.d 
	@${RM} ${OBJECTDIR}/FreeRTOS/queue.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  FreeRTOS/queue.c  -o ${OBJECTDIR}/FreeRTOS/queue.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/FreeRTOS/queue.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/FreeRTOS/tasks.o: FreeRTOS/tasks.c  .generated_files/flags/default/2a155337cb8612abb169ae7a0cde1c3063517d7a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/FreeRTOS" 
	@${RM} ${OBJECTDIR}/FreeRTOS/tasks.o.d 
	@${RM} ${OBJECTDIR}/FreeRTOS/tasks.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  FreeRTOS/tasks.c  -o ${OBJECTDIR}/FreeRTOS/tasks.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/FreeRTOS/tasks.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/FreeRTOS/timers.o: FreeRTOS/timers.c  .generated_files/flags/default/88f3635a850b8a4bdf74c6c9b750be40a9cf92ff .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/FreeRTOS" 
	@${RM} ${OBJECTDIR}/FreeRTOS/timers.o.d 
	@${RM} ${OBJECTDIR}/FreeRTOS/timers.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  FreeRTOS/timers.c  -o ${OBJECTDIR}/FreeRTOS/timers.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/FreeRTOS/timers.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/FreeRTOS/portable/MemMang/heap_1.o: FreeRTOS/portable/MemMang/heap_1.c  .generated_files/flags/default/18bc96c0d14dc5b6cba4a61318fab9b07ac3cf1 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/FreeRTOS/portable/MemMang" 
	@${RM} ${OBJECTDIR}/FreeRTOS/portable/MemMang/heap_1.o.d 
	@${RM} ${OBJECTDIR}/FreeRTOS/portable/MemMang/heap_1.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  FreeRTOS/portable/MemMang/heap_1.c  -o ${OBJECTDIR}/FreeRTOS/portable/MemMang/heap_1.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/FreeRTOS/portable/MemMang/heap_1.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/FreeRTOS/portable/MPLAB/port.o: FreeRTOS/portable/MPLAB/port.c  .generated_files/flags/default/2f196e447c4e9dfef0ed74bed8a576515441aa49 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/FreeRTOS/portable/MPLAB" 
	@${RM} ${OBJECTDIR}/FreeRTOS/portable/MPLAB/port.o.d 
	@${RM} ${OBJECTDIR}/FreeRTOS/portable/MPLAB/port.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  FreeRTOS/portable/MPLAB/port.c  -o ${OBJECTDIR}/FreeRTOS/portable/MPLAB/port.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/FreeRTOS/portable/MPLAB/port.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/freertos_hooks.o: freertos_hooks.c  .generated_files/flags/default/1c18bdef8426bba508f02d95b8449e97d1f74c12 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}" 
	@${RM} ${OBJECTDIR}/freertos_hooks.o.d 
	@${RM} ${OBJECTDIR}/freertos_hooks.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  freertos_hooks.c  -o ${OBJECTDIR}/freertos_hooks.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/freertos_hooks.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/Lib_Dev/led_7seg/led_7seg.o: Lib_Dev/led_7seg/led_7seg.c  .generated_files/flags/default/3ff1a3d52be238b8b5dd120f19a91bfd1308e6ff .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/Lib_Dev/led_7seg" 
	@${RM} ${OBJECTDIR}/Lib_Dev/led_7seg/led_7seg.o.d 
	@${RM} ${OBJECTDIR}/Lib_Dev/led_7seg/led_7seg.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  Lib_Dev/led_7seg/led_7seg.c  -o ${OBJECTDIR}/Lib_Dev/led_7seg/led_7seg.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/Lib_Dev/led_7seg/led_7seg.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/Lib_Dev/modbus_RTU/modbus_rtu.o: Lib_Dev/modbus_RTU/modbus_rtu.c  .generated_files/flags/default/82291133cb5c47d31cc854cfa1f97083b671e4e3 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/Lib_Dev/modbus_RTU" 
	@${RM} ${OBJECTDIR}/Lib_Dev/modbus_RTU/modbus_rtu.o.d 
	@${RM} ${OBJECTDIR}/Lib_Dev/modbus_RTU/modbus_rtu.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  Lib_Dev/modbus_RTU/modbus_rtu.c  -o ${OBJECTDIR}/Lib_Dev/modbus_RTU/modbus_rtu.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/Lib_Dev/modbus_RTU/modbus_rtu.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/clock.o: mcc_generated_files/clock.c  .generated_files/flags/default/d5befec29d2fa5b82e21b6f3c73bb6dc1940665b .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/clock.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/clock.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/clock.c  -o ${OBJECTDIR}/mcc_generated_files/clock.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/clock.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/interrupt_manager.o: mcc_generated_files/interrupt_manager.c  .generated_files/flags/default/c6cd0d22810659a9d889aeca2ef1a72e1925e6ae .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/interrupt_manager.c  -o ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/interrupt_manager.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/system.o: mcc_generated_files/system.c  .generated_files/flags/default/e91bfb673c1d9d3fa18ebb5ffaa3c1ce4321bf24 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/system.c  -o ${OBJECTDIR}/mcc_generated_files/system.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/system.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/traps.o: mcc_generated_files/traps.c  .generated_files/flags/default/fd34670f18e22ce87f2880fe4be3bbfdc85528ec .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/traps.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/traps.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/traps.c  -o ${OBJECTDIR}/mcc_generated_files/traps.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/traps.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/mcc.o: mcc_generated_files/mcc.c  .generated_files/flags/default/e8d3e699afebdeded3b94346ea0781a93025cdcb .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/mcc.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/mcc.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/mcc.c  -o ${OBJECTDIR}/mcc_generated_files/mcc.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/mcc.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/reset.o: mcc_generated_files/reset.c  .generated_files/flags/default/5dbc059bb94cf3bc8102c76669038125e2b1780d .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/reset.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/reset.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/reset.c  -o ${OBJECTDIR}/mcc_generated_files/reset.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/reset.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/pin_manager.o: mcc_generated_files/pin_manager.c  .generated_files/flags/default/126d3031f157f62dbe76434eb9ddb6d530c59610 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/pin_manager.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/pin_manager.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/pin_manager.c  -o ${OBJECTDIR}/mcc_generated_files/pin_manager.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/pin_manager.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/uart2.o: mcc_generated_files/uart2.c  .generated_files/flags/default/bff2c0a5c3fa37479dca440d07b3d01a89ffce23 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart2.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart2.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/uart2.c  -o ${OBJECTDIR}/mcc_generated_files/uart2.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/uart2.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/uart1.o: mcc_generated_files/uart1.c  .generated_files/flags/default/34282417e30b292ef3127d302bb0008f50622c90 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart1.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart1.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/uart1.c  -o ${OBJECTDIR}/mcc_generated_files/uart1.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/uart1.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/main.o: main.c  .generated_files/flags/default/11cf94baa27338e288f15d32743c9883955b7f47 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}" 
	@${RM} ${OBJECTDIR}/main.o.d 
	@${RM} ${OBJECTDIR}/main.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  main.c  -o ${OBJECTDIR}/main.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/main.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/i2c1.o: mcc_generated_files/i2c1.c  .generated_files/flags/default/e61a0d28d0d40da683dccccaa92ca59fe34a8944 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/i2c1.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/i2c1.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/i2c1.c  -o ${OBJECTDIR}/mcc_generated_files/i2c1.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/i2c1.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/Lib_Dev/EEPROM/eeprom.o: Lib_Dev/EEPROM/eeprom.c  .generated_files/flags/default/c60ad6a3659fdac52a82c0e977a6312eba618d3c .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/Lib_Dev/EEPROM" 
	@${RM} ${OBJECTDIR}/Lib_Dev/EEPROM/eeprom.o.d 
	@${RM} ${OBJECTDIR}/Lib_Dev/EEPROM/eeprom.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  Lib_Dev/EEPROM/eeprom.c  -o ${OBJECTDIR}/Lib_Dev/EEPROM/eeprom.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/Lib_Dev/EEPROM/eeprom.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
else
${OBJECTDIR}/FreeRTOS/croutine.o: FreeRTOS/croutine.c  .generated_files/flags/default/869e04727e52698536ad9e2fd45a66a2f62305f5 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/FreeRTOS" 
	@${RM} ${OBJECTDIR}/FreeRTOS/croutine.o.d 
	@${RM} ${OBJECTDIR}/FreeRTOS/croutine.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  FreeRTOS/croutine.c  -o ${OBJECTDIR}/FreeRTOS/croutine.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/FreeRTOS/croutine.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/FreeRTOS/list.o: FreeRTOS/list.c  .generated_files/flags/default/f186c0c8aca90b9562ff6877e9efff65442e8a29 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/FreeRTOS" 
	@${RM} ${OBJECTDIR}/FreeRTOS/list.o.d 
	@${RM} ${OBJECTDIR}/FreeRTOS/list.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  FreeRTOS/list.c  -o ${OBJECTDIR}/FreeRTOS/list.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/FreeRTOS/list.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/FreeRTOS/queue.o: FreeRTOS/queue.c  .generated_files/flags/default/41705b4939a4991995256609149647fe1d26c7eb .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/FreeRTOS" 
	@${RM} ${OBJECTDIR}/FreeRTOS/queue.o.d 
	@${RM} ${OBJECTDIR}/FreeRTOS/queue.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  FreeRTOS/queue.c  -o ${OBJECTDIR}/FreeRTOS/queue.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/FreeRTOS/queue.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/FreeRTOS/tasks.o: FreeRTOS/tasks.c  .generated_files/flags/default/35271ae91faa9744266e0562e2e444f2e76008a5 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/FreeRTOS" 
	@${RM} ${OBJECTDIR}/FreeRTOS/tasks.o.d 
	@${RM} ${OBJECTDIR}/FreeRTOS/tasks.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  FreeRTOS/tasks.c  -o ${OBJECTDIR}/FreeRTOS/tasks.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/FreeRTOS/tasks.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/FreeRTOS/timers.o: FreeRTOS/timers.c  .generated_files/flags/default/f7bb60c99966ef49ecf340a66bb01f43c3f57dbe .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/FreeRTOS" 
	@${RM} ${OBJECTDIR}/FreeRTOS/timers.o.d 
	@${RM} ${OBJECTDIR}/FreeRTOS/timers.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  FreeRTOS/timers.c  -o ${OBJECTDIR}/FreeRTOS/timers.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/FreeRTOS/timers.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/FreeRTOS/portable/MemMang/heap_1.o: FreeRTOS/portable/MemMang/heap_1.c  .generated_files/flags/default/e314024e866c0ab59d7d86132af6f48b4c0130f7 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/FreeRTOS/portable/MemMang" 
	@${RM} ${OBJECTDIR}/FreeRTOS/portable/MemMang/heap_1.o.d 
	@${RM} ${OBJECTDIR}/FreeRTOS/portable/MemMang/heap_1.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  FreeRTOS/portable/MemMang/heap_1.c  -o ${OBJECTDIR}/FreeRTOS/portable/MemMang/heap_1.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/FreeRTOS/portable/MemMang/heap_1.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/FreeRTOS/portable/MPLAB/port.o: FreeRTOS/portable/MPLAB/port.c  .generated_files/flags/default/8eb889b653901e0bc108dc66a63acbf4c71e3edd .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/FreeRTOS/portable/MPLAB" 
	@${RM} ${OBJECTDIR}/FreeRTOS/portable/MPLAB/port.o.d 
	@${RM} ${OBJECTDIR}/FreeRTOS/portable/MPLAB/port.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  FreeRTOS/portable/MPLAB/port.c  -o ${OBJECTDIR}/FreeRTOS/portable/MPLAB/port.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/FreeRTOS/portable/MPLAB/port.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/freertos_hooks.o: freertos_hooks.c  .generated_files/flags/default/5fff108d9abb055db1fdb3eb60ec2542efe2186f .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}" 
	@${RM} ${OBJECTDIR}/freertos_hooks.o.d 
	@${RM} ${OBJECTDIR}/freertos_hooks.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  freertos_hooks.c  -o ${OBJECTDIR}/freertos_hooks.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/freertos_hooks.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/Lib_Dev/led_7seg/led_7seg.o: Lib_Dev/led_7seg/led_7seg.c  .generated_files/flags/default/b77abd182c10dec6a98ebb81dd3ea6143c3fca99 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/Lib_Dev/led_7seg" 
	@${RM} ${OBJECTDIR}/Lib_Dev/led_7seg/led_7seg.o.d 
	@${RM} ${OBJECTDIR}/Lib_Dev/led_7seg/led_7seg.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  Lib_Dev/led_7seg/led_7seg.c  -o ${OBJECTDIR}/Lib_Dev/led_7seg/led_7seg.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/Lib_Dev/led_7seg/led_7seg.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/Lib_Dev/modbus_RTU/modbus_rtu.o: Lib_Dev/modbus_RTU/modbus_rtu.c  .generated_files/flags/default/47f8030c30f2fa264831a560826a18b8b0e5e586 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/Lib_Dev/modbus_RTU" 
	@${RM} ${OBJECTDIR}/Lib_Dev/modbus_RTU/modbus_rtu.o.d 
	@${RM} ${OBJECTDIR}/Lib_Dev/modbus_RTU/modbus_rtu.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  Lib_Dev/modbus_RTU/modbus_rtu.c  -o ${OBJECTDIR}/Lib_Dev/modbus_RTU/modbus_rtu.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/Lib_Dev/modbus_RTU/modbus_rtu.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/clock.o: mcc_generated_files/clock.c  .generated_files/flags/default/d030b726a5aa086a5fe4d99f0cadee993e2281ed .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/clock.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/clock.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/clock.c  -o ${OBJECTDIR}/mcc_generated_files/clock.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/clock.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/interrupt_manager.o: mcc_generated_files/interrupt_manager.c  .generated_files/flags/default/b5e68a58f7d7bc8173289bef7669b3553589f20 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/interrupt_manager.c  -o ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/interrupt_manager.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/system.o: mcc_generated_files/system.c  .generated_files/flags/default/c4963387696a4c13d43bfa324a1a5aac135afe5f .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/system.c  -o ${OBJECTDIR}/mcc_generated_files/system.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/system.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/traps.o: mcc_generated_files/traps.c  .generated_files/flags/default/7822d1bf74d3867829f6c4dc3a4460beb1710da4 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/traps.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/traps.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/traps.c  -o ${OBJECTDIR}/mcc_generated_files/traps.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/traps.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/mcc.o: mcc_generated_files/mcc.c  .generated_files/flags/default/30a52880fab8cc9d03a21cc26cc4f9b0e7908d6d .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/mcc.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/mcc.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/mcc.c  -o ${OBJECTDIR}/mcc_generated_files/mcc.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/mcc.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/reset.o: mcc_generated_files/reset.c  .generated_files/flags/default/13a1a79984d4092e2a09abf9d8a83f62e0f8d8c9 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/reset.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/reset.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/reset.c  -o ${OBJECTDIR}/mcc_generated_files/reset.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/reset.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/pin_manager.o: mcc_generated_files/pin_manager.c  .generated_files/flags/default/42aadc9aca02653a958ae07fc8207423d357d515 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/pin_manager.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/pin_manager.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/pin_manager.c  -o ${OBJECTDIR}/mcc_generated_files/pin_manager.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/pin_manager.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/uart2.o: mcc_generated_files/uart2.c  .generated_files/flags/default/6d77193dfd58155f7e9ba1bbb09c5d4aaac84314 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart2.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart2.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/uart2.c  -o ${OBJECTDIR}/mcc_generated_files/uart2.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/uart2.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/uart1.o: mcc_generated_files/uart1.c  .generated_files/flags/default/7ab29f0e917f4dda550cc9d22babad788448c1ad .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart1.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart1.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/uart1.c  -o ${OBJECTDIR}/mcc_generated_files/uart1.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/uart1.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/main.o: main.c  .generated_files/flags/default/69ec77eb5f230e7a0643de00cf213ab46bc98754 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}" 
	@${RM} ${OBJECTDIR}/main.o.d 
	@${RM} ${OBJECTDIR}/main.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  main.c  -o ${OBJECTDIR}/main.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/main.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/i2c1.o: mcc_generated_files/i2c1.c  .generated_files/flags/default/c6e8ae86faa42361cb370bcafe53423b85c30e9e .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/i2c1.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/i2c1.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/i2c1.c  -o ${OBJECTDIR}/mcc_generated_files/i2c1.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/i2c1.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/Lib_Dev/EEPROM/eeprom.o: Lib_Dev/EEPROM/eeprom.c  .generated_files/flags/default/835d4b518610378470f9c5a5bfa8f3b90a3eee2f .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/Lib_Dev/EEPROM" 
	@${RM} ${OBJECTDIR}/Lib_Dev/EEPROM/eeprom.o.d 
	@${RM} ${OBJECTDIR}/Lib_Dev/EEPROM/eeprom.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  Lib_Dev/EEPROM/eeprom.c  -o ${OBJECTDIR}/Lib_Dev/EEPROM/eeprom.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/Lib_Dev/EEPROM/eeprom.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -I"Lib_Dev/EEPROM" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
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
${OBJECTDIR}/FreeRTOS/portable/MPLAB/portasm_dsPIC.o: FreeRTOS/portable/MPLAB/portasm_dsPIC.S  .generated_files/flags/default/88dc9038bb0cbdf3b9eac4642269e37036191672 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/FreeRTOS/portable/MPLAB" 
	@${RM} ${OBJECTDIR}/FreeRTOS/portable/MPLAB/portasm_dsPIC.o.d 
	@${RM} ${OBJECTDIR}/FreeRTOS/portable/MPLAB/portasm_dsPIC.o 
	${MP_CC} $(MP_EXTRA_AS_PRE)  FreeRTOS/portable/MPLAB/portasm_dsPIC.S  -o ${OBJECTDIR}/FreeRTOS/portable/MPLAB/portasm_dsPIC.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/FreeRTOS/portable/MPLAB/portasm_dsPIC.o.d"  -D__DEBUG   -omf=elf -DXPRJ_default=$(CND_CONF)    -Wa,-MD,"${OBJECTDIR}/FreeRTOS/portable/MPLAB/portasm_dsPIC.o.asm.d",--defsym=__MPLAB_BUILD=1,--defsym=__ICD2RAM=1,--defsym=__MPLAB_DEBUG=1,--defsym=__DEBUG=1,,-g,--no-relax$(MP_EXTRA_AS_POST)  -mdfp="${DFP_DIR}/xc16"
	
else
${OBJECTDIR}/FreeRTOS/portable/MPLAB/portasm_dsPIC.o: FreeRTOS/portable/MPLAB/portasm_dsPIC.S  .generated_files/flags/default/9adc4cb57d0881b840938742268cee51e149a357 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/FreeRTOS/portable/MPLAB" 
	@${RM} ${OBJECTDIR}/FreeRTOS/portable/MPLAB/portasm_dsPIC.o.d 
	@${RM} ${OBJECTDIR}/FreeRTOS/portable/MPLAB/portasm_dsPIC.o 
	${MP_CC} $(MP_EXTRA_AS_PRE)  FreeRTOS/portable/MPLAB/portasm_dsPIC.S  -o ${OBJECTDIR}/FreeRTOS/portable/MPLAB/portasm_dsPIC.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/FreeRTOS/portable/MPLAB/portasm_dsPIC.o.d"  -omf=elf -DXPRJ_default=$(CND_CONF)    -Wa,-MD,"${OBJECTDIR}/FreeRTOS/portable/MPLAB/portasm_dsPIC.o.asm.d",--defsym=__MPLAB_BUILD=1,-g,--no-relax$(MP_EXTRA_AS_POST)  -mdfp="${DFP_DIR}/xc16"
	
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
