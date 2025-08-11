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
SOURCEFILES_QUOTED_IF_SPACED=FreeRTOS/croutine.c FreeRTOS/list.c FreeRTOS/queue.c FreeRTOS/tasks.c FreeRTOS/timers.c FreeRTOS/portable/MemMang/heap_1.c FreeRTOS/portable/MPLAB/port.c FreeRTOS/portable/MPLAB/portasm_dsPIC.S freertos_hooks.c Lib_Dev/led_7seg/led_7seg.c Lib_Dev/modbus_RTU/modbus_rtu.c mcc_generated_files/clock.c mcc_generated_files/interrupt_manager.c mcc_generated_files/where_was_i.s mcc_generated_files/system.c mcc_generated_files/traps.c mcc_generated_files/mcc.c mcc_generated_files/reset.c mcc_generated_files/pin_manager.c mcc_generated_files/uart2.c mcc_generated_files/uart1.c main.c mcc_generated_files/i2c1.c

# Object Files Quoted if spaced
OBJECTFILES_QUOTED_IF_SPACED=${OBJECTDIR}/FreeRTOS/croutine.o ${OBJECTDIR}/FreeRTOS/list.o ${OBJECTDIR}/FreeRTOS/queue.o ${OBJECTDIR}/FreeRTOS/tasks.o ${OBJECTDIR}/FreeRTOS/timers.o ${OBJECTDIR}/FreeRTOS/portable/MemMang/heap_1.o ${OBJECTDIR}/FreeRTOS/portable/MPLAB/port.o ${OBJECTDIR}/FreeRTOS/portable/MPLAB/portasm_dsPIC.o ${OBJECTDIR}/freertos_hooks.o ${OBJECTDIR}/Lib_Dev/led_7seg/led_7seg.o ${OBJECTDIR}/Lib_Dev/modbus_RTU/modbus_rtu.o ${OBJECTDIR}/mcc_generated_files/clock.o ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o ${OBJECTDIR}/mcc_generated_files/where_was_i.o ${OBJECTDIR}/mcc_generated_files/system.o ${OBJECTDIR}/mcc_generated_files/traps.o ${OBJECTDIR}/mcc_generated_files/mcc.o ${OBJECTDIR}/mcc_generated_files/reset.o ${OBJECTDIR}/mcc_generated_files/pin_manager.o ${OBJECTDIR}/mcc_generated_files/uart2.o ${OBJECTDIR}/mcc_generated_files/uart1.o ${OBJECTDIR}/main.o ${OBJECTDIR}/mcc_generated_files/i2c1.o
POSSIBLE_DEPFILES=${OBJECTDIR}/FreeRTOS/croutine.o.d ${OBJECTDIR}/FreeRTOS/list.o.d ${OBJECTDIR}/FreeRTOS/queue.o.d ${OBJECTDIR}/FreeRTOS/tasks.o.d ${OBJECTDIR}/FreeRTOS/timers.o.d ${OBJECTDIR}/FreeRTOS/portable/MemMang/heap_1.o.d ${OBJECTDIR}/FreeRTOS/portable/MPLAB/port.o.d ${OBJECTDIR}/FreeRTOS/portable/MPLAB/portasm_dsPIC.o.d ${OBJECTDIR}/freertos_hooks.o.d ${OBJECTDIR}/Lib_Dev/led_7seg/led_7seg.o.d ${OBJECTDIR}/Lib_Dev/modbus_RTU/modbus_rtu.o.d ${OBJECTDIR}/mcc_generated_files/clock.o.d ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o.d ${OBJECTDIR}/mcc_generated_files/where_was_i.o.d ${OBJECTDIR}/mcc_generated_files/system.o.d ${OBJECTDIR}/mcc_generated_files/traps.o.d ${OBJECTDIR}/mcc_generated_files/mcc.o.d ${OBJECTDIR}/mcc_generated_files/reset.o.d ${OBJECTDIR}/mcc_generated_files/pin_manager.o.d ${OBJECTDIR}/mcc_generated_files/uart2.o.d ${OBJECTDIR}/mcc_generated_files/uart1.o.d ${OBJECTDIR}/main.o.d ${OBJECTDIR}/mcc_generated_files/i2c1.o.d

# Object Files
OBJECTFILES=${OBJECTDIR}/FreeRTOS/croutine.o ${OBJECTDIR}/FreeRTOS/list.o ${OBJECTDIR}/FreeRTOS/queue.o ${OBJECTDIR}/FreeRTOS/tasks.o ${OBJECTDIR}/FreeRTOS/timers.o ${OBJECTDIR}/FreeRTOS/portable/MemMang/heap_1.o ${OBJECTDIR}/FreeRTOS/portable/MPLAB/port.o ${OBJECTDIR}/FreeRTOS/portable/MPLAB/portasm_dsPIC.o ${OBJECTDIR}/freertos_hooks.o ${OBJECTDIR}/Lib_Dev/led_7seg/led_7seg.o ${OBJECTDIR}/Lib_Dev/modbus_RTU/modbus_rtu.o ${OBJECTDIR}/mcc_generated_files/clock.o ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o ${OBJECTDIR}/mcc_generated_files/where_was_i.o ${OBJECTDIR}/mcc_generated_files/system.o ${OBJECTDIR}/mcc_generated_files/traps.o ${OBJECTDIR}/mcc_generated_files/mcc.o ${OBJECTDIR}/mcc_generated_files/reset.o ${OBJECTDIR}/mcc_generated_files/pin_manager.o ${OBJECTDIR}/mcc_generated_files/uart2.o ${OBJECTDIR}/mcc_generated_files/uart1.o ${OBJECTDIR}/main.o ${OBJECTDIR}/mcc_generated_files/i2c1.o

# Source Files
SOURCEFILES=FreeRTOS/croutine.c FreeRTOS/list.c FreeRTOS/queue.c FreeRTOS/tasks.c FreeRTOS/timers.c FreeRTOS/portable/MemMang/heap_1.c FreeRTOS/portable/MPLAB/port.c FreeRTOS/portable/MPLAB/portasm_dsPIC.S freertos_hooks.c Lib_Dev/led_7seg/led_7seg.c Lib_Dev/modbus_RTU/modbus_rtu.c mcc_generated_files/clock.c mcc_generated_files/interrupt_manager.c mcc_generated_files/where_was_i.s mcc_generated_files/system.c mcc_generated_files/traps.c mcc_generated_files/mcc.c mcc_generated_files/reset.c mcc_generated_files/pin_manager.c mcc_generated_files/uart2.c mcc_generated_files/uart1.c main.c mcc_generated_files/i2c1.c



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
${OBJECTDIR}/FreeRTOS/croutine.o: FreeRTOS/croutine.c  .generated_files/flags/default/5b0c2961130c87f56ef196a5978a283f14e3811a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/FreeRTOS" 
	@${RM} ${OBJECTDIR}/FreeRTOS/croutine.o.d 
	@${RM} ${OBJECTDIR}/FreeRTOS/croutine.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  FreeRTOS/croutine.c  -o ${OBJECTDIR}/FreeRTOS/croutine.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/FreeRTOS/croutine.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/FreeRTOS/list.o: FreeRTOS/list.c  .generated_files/flags/default/7e488d6de57441d17a236395b30f995af4721c84 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/FreeRTOS" 
	@${RM} ${OBJECTDIR}/FreeRTOS/list.o.d 
	@${RM} ${OBJECTDIR}/FreeRTOS/list.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  FreeRTOS/list.c  -o ${OBJECTDIR}/FreeRTOS/list.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/FreeRTOS/list.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/FreeRTOS/queue.o: FreeRTOS/queue.c  .generated_files/flags/default/c897e710904a56bf5c86b452487fa3829073a521 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/FreeRTOS" 
	@${RM} ${OBJECTDIR}/FreeRTOS/queue.o.d 
	@${RM} ${OBJECTDIR}/FreeRTOS/queue.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  FreeRTOS/queue.c  -o ${OBJECTDIR}/FreeRTOS/queue.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/FreeRTOS/queue.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/FreeRTOS/tasks.o: FreeRTOS/tasks.c  .generated_files/flags/default/304cd9af0c917285442add1f17a5dd00e8a8bd9b .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/FreeRTOS" 
	@${RM} ${OBJECTDIR}/FreeRTOS/tasks.o.d 
	@${RM} ${OBJECTDIR}/FreeRTOS/tasks.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  FreeRTOS/tasks.c  -o ${OBJECTDIR}/FreeRTOS/tasks.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/FreeRTOS/tasks.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/FreeRTOS/timers.o: FreeRTOS/timers.c  .generated_files/flags/default/7d0ddd7175be5d63c25e6c4b1a6b3239b231c3e3 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/FreeRTOS" 
	@${RM} ${OBJECTDIR}/FreeRTOS/timers.o.d 
	@${RM} ${OBJECTDIR}/FreeRTOS/timers.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  FreeRTOS/timers.c  -o ${OBJECTDIR}/FreeRTOS/timers.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/FreeRTOS/timers.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/FreeRTOS/portable/MemMang/heap_1.o: FreeRTOS/portable/MemMang/heap_1.c  .generated_files/flags/default/51d61b62b84f980be78dc7c75c15d4c34f7f5250 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/FreeRTOS/portable/MemMang" 
	@${RM} ${OBJECTDIR}/FreeRTOS/portable/MemMang/heap_1.o.d 
	@${RM} ${OBJECTDIR}/FreeRTOS/portable/MemMang/heap_1.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  FreeRTOS/portable/MemMang/heap_1.c  -o ${OBJECTDIR}/FreeRTOS/portable/MemMang/heap_1.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/FreeRTOS/portable/MemMang/heap_1.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/FreeRTOS/portable/MPLAB/port.o: FreeRTOS/portable/MPLAB/port.c  .generated_files/flags/default/ad011253ac4da6e67d3a58a7eb43b276afdc5ea6 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/FreeRTOS/portable/MPLAB" 
	@${RM} ${OBJECTDIR}/FreeRTOS/portable/MPLAB/port.o.d 
	@${RM} ${OBJECTDIR}/FreeRTOS/portable/MPLAB/port.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  FreeRTOS/portable/MPLAB/port.c  -o ${OBJECTDIR}/FreeRTOS/portable/MPLAB/port.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/FreeRTOS/portable/MPLAB/port.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/freertos_hooks.o: freertos_hooks.c  .generated_files/flags/default/e7a019c5a647e225e4a78254bc211946f4f5d3 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}" 
	@${RM} ${OBJECTDIR}/freertos_hooks.o.d 
	@${RM} ${OBJECTDIR}/freertos_hooks.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  freertos_hooks.c  -o ${OBJECTDIR}/freertos_hooks.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/freertos_hooks.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/Lib_Dev/led_7seg/led_7seg.o: Lib_Dev/led_7seg/led_7seg.c  .generated_files/flags/default/706a923b434bc548bad315eb0594eb69aa776e32 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/Lib_Dev/led_7seg" 
	@${RM} ${OBJECTDIR}/Lib_Dev/led_7seg/led_7seg.o.d 
	@${RM} ${OBJECTDIR}/Lib_Dev/led_7seg/led_7seg.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  Lib_Dev/led_7seg/led_7seg.c  -o ${OBJECTDIR}/Lib_Dev/led_7seg/led_7seg.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/Lib_Dev/led_7seg/led_7seg.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/Lib_Dev/modbus_RTU/modbus_rtu.o: Lib_Dev/modbus_RTU/modbus_rtu.c  .generated_files/flags/default/2145d21d981d09b9c00f2dc792942c11bc58b807 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/Lib_Dev/modbus_RTU" 
	@${RM} ${OBJECTDIR}/Lib_Dev/modbus_RTU/modbus_rtu.o.d 
	@${RM} ${OBJECTDIR}/Lib_Dev/modbus_RTU/modbus_rtu.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  Lib_Dev/modbus_RTU/modbus_rtu.c  -o ${OBJECTDIR}/Lib_Dev/modbus_RTU/modbus_rtu.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/Lib_Dev/modbus_RTU/modbus_rtu.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/clock.o: mcc_generated_files/clock.c  .generated_files/flags/default/1b707ea786fad4bc7f6540728af2ce3db9de3c77 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/clock.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/clock.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/clock.c  -o ${OBJECTDIR}/mcc_generated_files/clock.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/clock.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/interrupt_manager.o: mcc_generated_files/interrupt_manager.c  .generated_files/flags/default/4b9745ef79ad501a17362471eaaa790f0bdb453d .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/interrupt_manager.c  -o ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/interrupt_manager.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/system.o: mcc_generated_files/system.c  .generated_files/flags/default/4f09feca3bd6ebe4c9f07ce5fd39fc7e09ec7e75 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/system.c  -o ${OBJECTDIR}/mcc_generated_files/system.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/system.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/traps.o: mcc_generated_files/traps.c  .generated_files/flags/default/d7f2cc04b664d15f5decedf5aede4fce66da2fb5 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/traps.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/traps.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/traps.c  -o ${OBJECTDIR}/mcc_generated_files/traps.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/traps.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/mcc.o: mcc_generated_files/mcc.c  .generated_files/flags/default/f4ea1bf0ab2c505ae91db76b0d17ba13ef911fbd .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/mcc.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/mcc.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/mcc.c  -o ${OBJECTDIR}/mcc_generated_files/mcc.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/mcc.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/reset.o: mcc_generated_files/reset.c  .generated_files/flags/default/629ef9140c4a7b2ebedc03d8c4d94ece10eddf8c .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/reset.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/reset.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/reset.c  -o ${OBJECTDIR}/mcc_generated_files/reset.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/reset.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/pin_manager.o: mcc_generated_files/pin_manager.c  .generated_files/flags/default/fced53f96f04baabb984aab04322c4d156ea4bf9 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/pin_manager.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/pin_manager.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/pin_manager.c  -o ${OBJECTDIR}/mcc_generated_files/pin_manager.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/pin_manager.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/uart2.o: mcc_generated_files/uart2.c  .generated_files/flags/default/d46a12c5dcfe3695e14b22c13a8635e25ff5866c .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart2.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart2.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/uart2.c  -o ${OBJECTDIR}/mcc_generated_files/uart2.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/uart2.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/uart1.o: mcc_generated_files/uart1.c  .generated_files/flags/default/ea9965feae8d4567881e5875f225f511a052f8ad .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart1.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart1.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/uart1.c  -o ${OBJECTDIR}/mcc_generated_files/uart1.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/uart1.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/main.o: main.c  .generated_files/flags/default/5d8d0b8af71ead04dbeaf1d5dc16de5b13614f0a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}" 
	@${RM} ${OBJECTDIR}/main.o.d 
	@${RM} ${OBJECTDIR}/main.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  main.c  -o ${OBJECTDIR}/main.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/main.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/i2c1.o: mcc_generated_files/i2c1.c  .generated_files/flags/default/b4aef2c1724814160125c2ed5649cba239c5e18a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/i2c1.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/i2c1.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/i2c1.c  -o ${OBJECTDIR}/mcc_generated_files/i2c1.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/i2c1.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
else
${OBJECTDIR}/FreeRTOS/croutine.o: FreeRTOS/croutine.c  .generated_files/flags/default/99762f7f7832bdcd71d16c10b99042c5361cf55b .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/FreeRTOS" 
	@${RM} ${OBJECTDIR}/FreeRTOS/croutine.o.d 
	@${RM} ${OBJECTDIR}/FreeRTOS/croutine.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  FreeRTOS/croutine.c  -o ${OBJECTDIR}/FreeRTOS/croutine.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/FreeRTOS/croutine.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/FreeRTOS/list.o: FreeRTOS/list.c  .generated_files/flags/default/a3b54fc268926711c770ea2e5d1b3e74631585ad .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/FreeRTOS" 
	@${RM} ${OBJECTDIR}/FreeRTOS/list.o.d 
	@${RM} ${OBJECTDIR}/FreeRTOS/list.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  FreeRTOS/list.c  -o ${OBJECTDIR}/FreeRTOS/list.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/FreeRTOS/list.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/FreeRTOS/queue.o: FreeRTOS/queue.c  .generated_files/flags/default/b543e1232c3290a7e0b7f9c560670ef277e35048 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/FreeRTOS" 
	@${RM} ${OBJECTDIR}/FreeRTOS/queue.o.d 
	@${RM} ${OBJECTDIR}/FreeRTOS/queue.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  FreeRTOS/queue.c  -o ${OBJECTDIR}/FreeRTOS/queue.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/FreeRTOS/queue.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/FreeRTOS/tasks.o: FreeRTOS/tasks.c  .generated_files/flags/default/db1a3ffeb3547ce3af4b249e3ad6b4ec170160ba .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/FreeRTOS" 
	@${RM} ${OBJECTDIR}/FreeRTOS/tasks.o.d 
	@${RM} ${OBJECTDIR}/FreeRTOS/tasks.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  FreeRTOS/tasks.c  -o ${OBJECTDIR}/FreeRTOS/tasks.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/FreeRTOS/tasks.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/FreeRTOS/timers.o: FreeRTOS/timers.c  .generated_files/flags/default/d4753e415b510d88c4369cc2ed1628691dcb5c89 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/FreeRTOS" 
	@${RM} ${OBJECTDIR}/FreeRTOS/timers.o.d 
	@${RM} ${OBJECTDIR}/FreeRTOS/timers.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  FreeRTOS/timers.c  -o ${OBJECTDIR}/FreeRTOS/timers.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/FreeRTOS/timers.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/FreeRTOS/portable/MemMang/heap_1.o: FreeRTOS/portable/MemMang/heap_1.c  .generated_files/flags/default/d55397163d06335e13c3c4d6c27301c87c2e6fa7 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/FreeRTOS/portable/MemMang" 
	@${RM} ${OBJECTDIR}/FreeRTOS/portable/MemMang/heap_1.o.d 
	@${RM} ${OBJECTDIR}/FreeRTOS/portable/MemMang/heap_1.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  FreeRTOS/portable/MemMang/heap_1.c  -o ${OBJECTDIR}/FreeRTOS/portable/MemMang/heap_1.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/FreeRTOS/portable/MemMang/heap_1.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/FreeRTOS/portable/MPLAB/port.o: FreeRTOS/portable/MPLAB/port.c  .generated_files/flags/default/b540e72f716171742f45ac2e278ee504c395b8dc .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/FreeRTOS/portable/MPLAB" 
	@${RM} ${OBJECTDIR}/FreeRTOS/portable/MPLAB/port.o.d 
	@${RM} ${OBJECTDIR}/FreeRTOS/portable/MPLAB/port.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  FreeRTOS/portable/MPLAB/port.c  -o ${OBJECTDIR}/FreeRTOS/portable/MPLAB/port.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/FreeRTOS/portable/MPLAB/port.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/freertos_hooks.o: freertos_hooks.c  .generated_files/flags/default/b867389ac1d45edb5d2714b0130f6bcd5aa476cb .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}" 
	@${RM} ${OBJECTDIR}/freertos_hooks.o.d 
	@${RM} ${OBJECTDIR}/freertos_hooks.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  freertos_hooks.c  -o ${OBJECTDIR}/freertos_hooks.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/freertos_hooks.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/Lib_Dev/led_7seg/led_7seg.o: Lib_Dev/led_7seg/led_7seg.c  .generated_files/flags/default/cebf32a50609eaa8b5f13213ad693481bc28510 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/Lib_Dev/led_7seg" 
	@${RM} ${OBJECTDIR}/Lib_Dev/led_7seg/led_7seg.o.d 
	@${RM} ${OBJECTDIR}/Lib_Dev/led_7seg/led_7seg.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  Lib_Dev/led_7seg/led_7seg.c  -o ${OBJECTDIR}/Lib_Dev/led_7seg/led_7seg.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/Lib_Dev/led_7seg/led_7seg.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/Lib_Dev/modbus_RTU/modbus_rtu.o: Lib_Dev/modbus_RTU/modbus_rtu.c  .generated_files/flags/default/b2dc895752bad2f18e84ab4ba4982598911dd5 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/Lib_Dev/modbus_RTU" 
	@${RM} ${OBJECTDIR}/Lib_Dev/modbus_RTU/modbus_rtu.o.d 
	@${RM} ${OBJECTDIR}/Lib_Dev/modbus_RTU/modbus_rtu.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  Lib_Dev/modbus_RTU/modbus_rtu.c  -o ${OBJECTDIR}/Lib_Dev/modbus_RTU/modbus_rtu.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/Lib_Dev/modbus_RTU/modbus_rtu.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/clock.o: mcc_generated_files/clock.c  .generated_files/flags/default/e7143ec4738bc4eac592dd5fc7531bd01e0fa5cb .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/clock.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/clock.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/clock.c  -o ${OBJECTDIR}/mcc_generated_files/clock.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/clock.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/interrupt_manager.o: mcc_generated_files/interrupt_manager.c  .generated_files/flags/default/244f0366d2be04693bb2801303279cd185c4c9aa .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/interrupt_manager.c  -o ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/interrupt_manager.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/system.o: mcc_generated_files/system.c  .generated_files/flags/default/d425d5f8088d815c707ddae72121c76e7d68010b .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/system.c  -o ${OBJECTDIR}/mcc_generated_files/system.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/system.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/traps.o: mcc_generated_files/traps.c  .generated_files/flags/default/1004ce1768c946079a75d184d64ced4c3effa7a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/traps.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/traps.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/traps.c  -o ${OBJECTDIR}/mcc_generated_files/traps.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/traps.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/mcc.o: mcc_generated_files/mcc.c  .generated_files/flags/default/636101b083a0d7b329021e325382f05adf3dc240 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/mcc.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/mcc.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/mcc.c  -o ${OBJECTDIR}/mcc_generated_files/mcc.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/mcc.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/reset.o: mcc_generated_files/reset.c  .generated_files/flags/default/e21b502390fe6d83089520c668f002c4445069fd .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/reset.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/reset.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/reset.c  -o ${OBJECTDIR}/mcc_generated_files/reset.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/reset.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/pin_manager.o: mcc_generated_files/pin_manager.c  .generated_files/flags/default/6ca9c91dd511c54c33b22c783e8c29096b1e0ef8 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/pin_manager.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/pin_manager.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/pin_manager.c  -o ${OBJECTDIR}/mcc_generated_files/pin_manager.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/pin_manager.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/uart2.o: mcc_generated_files/uart2.c  .generated_files/flags/default/46173873c4a0221bb18096b1005e18a7cf7e1175 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart2.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart2.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/uart2.c  -o ${OBJECTDIR}/mcc_generated_files/uart2.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/uart2.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/uart1.o: mcc_generated_files/uart1.c  .generated_files/flags/default/1ad6d205adb1969d5d1f2325de10029a68cb39fc .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart1.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart1.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/uart1.c  -o ${OBJECTDIR}/mcc_generated_files/uart1.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/uart1.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/main.o: main.c  .generated_files/flags/default/54dd0dfc31634460caa9f6a8758955063a6c458a .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}" 
	@${RM} ${OBJECTDIR}/main.o.d 
	@${RM} ${OBJECTDIR}/main.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  main.c  -o ${OBJECTDIR}/main.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/main.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/i2c1.o: mcc_generated_files/i2c1.c  .generated_files/flags/default/840bd1ded3640ade47b793f82cbbb560cb968da7 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/i2c1.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/i2c1.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/i2c1.c  -o ${OBJECTDIR}/mcc_generated_files/i2c1.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/i2c1.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"freeRTOS/include" -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"freeRTOS/portable/Common" -I"freeRTOS/portable/MemMang" -I"freeRTOS/portable/MPLAB" -I"." -I"freeRTOS/portable/MPLAB/PIC24_dsPIC" -I"Lib_Dev/led_7seg" -I"Lib_Dev/debug_print" -I"mcc_generated_files" -I"Lib_Dev/modbus_RTU" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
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
