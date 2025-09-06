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
SOURCEFILES_QUOTED_IF_SPACED=mcc_generated_files/clock.c mcc_generated_files/interrupt_manager.c mcc_generated_files/where_was_i.s mcc_generated_files/system.c mcc_generated_files/traps.c mcc_generated_files/mcc.c mcc_generated_files/reset.c mcc_generated_files/pin_manager.c mcc_generated_files/uart2.c mcc_generated_files/uart1.c mcc_generated_files/i2c1.c mcc_generated_files/tmr5.c mcc_generated_files/ext_int.c ../Source/MiddleWare/EEPROM/eeprom.c ../Source/MiddleWare/GPIO_Wrapper/GPIO_Wrapper.c ../Source/MiddleWare/modbus_RTU/modbus_rtu.c ../Source/MiddleWare/Segment_Led/segment_led.c ../Source/MiddleWare/WDT/wdt.c main.c mcc_generated_files/tmr2.c

# Object Files Quoted if spaced
OBJECTFILES_QUOTED_IF_SPACED=${OBJECTDIR}/mcc_generated_files/clock.o ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o ${OBJECTDIR}/mcc_generated_files/where_was_i.o ${OBJECTDIR}/mcc_generated_files/system.o ${OBJECTDIR}/mcc_generated_files/traps.o ${OBJECTDIR}/mcc_generated_files/mcc.o ${OBJECTDIR}/mcc_generated_files/reset.o ${OBJECTDIR}/mcc_generated_files/pin_manager.o ${OBJECTDIR}/mcc_generated_files/uart2.o ${OBJECTDIR}/mcc_generated_files/uart1.o ${OBJECTDIR}/mcc_generated_files/i2c1.o ${OBJECTDIR}/mcc_generated_files/tmr5.o ${OBJECTDIR}/mcc_generated_files/ext_int.o ${OBJECTDIR}/_ext/859541640/eeprom.o ${OBJECTDIR}/_ext/720216443/GPIO_Wrapper.o ${OBJECTDIR}/_ext/458956362/modbus_rtu.o ${OBJECTDIR}/_ext/2085872057/segment_led.o ${OBJECTDIR}/_ext/1460164945/wdt.o ${OBJECTDIR}/main.o ${OBJECTDIR}/mcc_generated_files/tmr2.o
POSSIBLE_DEPFILES=${OBJECTDIR}/mcc_generated_files/clock.o.d ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o.d ${OBJECTDIR}/mcc_generated_files/where_was_i.o.d ${OBJECTDIR}/mcc_generated_files/system.o.d ${OBJECTDIR}/mcc_generated_files/traps.o.d ${OBJECTDIR}/mcc_generated_files/mcc.o.d ${OBJECTDIR}/mcc_generated_files/reset.o.d ${OBJECTDIR}/mcc_generated_files/pin_manager.o.d ${OBJECTDIR}/mcc_generated_files/uart2.o.d ${OBJECTDIR}/mcc_generated_files/uart1.o.d ${OBJECTDIR}/mcc_generated_files/i2c1.o.d ${OBJECTDIR}/mcc_generated_files/tmr5.o.d ${OBJECTDIR}/mcc_generated_files/ext_int.o.d ${OBJECTDIR}/_ext/859541640/eeprom.o.d ${OBJECTDIR}/_ext/720216443/GPIO_Wrapper.o.d ${OBJECTDIR}/_ext/458956362/modbus_rtu.o.d ${OBJECTDIR}/_ext/2085872057/segment_led.o.d ${OBJECTDIR}/_ext/1460164945/wdt.o.d ${OBJECTDIR}/main.o.d ${OBJECTDIR}/mcc_generated_files/tmr2.o.d

# Object Files
OBJECTFILES=${OBJECTDIR}/mcc_generated_files/clock.o ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o ${OBJECTDIR}/mcc_generated_files/where_was_i.o ${OBJECTDIR}/mcc_generated_files/system.o ${OBJECTDIR}/mcc_generated_files/traps.o ${OBJECTDIR}/mcc_generated_files/mcc.o ${OBJECTDIR}/mcc_generated_files/reset.o ${OBJECTDIR}/mcc_generated_files/pin_manager.o ${OBJECTDIR}/mcc_generated_files/uart2.o ${OBJECTDIR}/mcc_generated_files/uart1.o ${OBJECTDIR}/mcc_generated_files/i2c1.o ${OBJECTDIR}/mcc_generated_files/tmr5.o ${OBJECTDIR}/mcc_generated_files/ext_int.o ${OBJECTDIR}/_ext/859541640/eeprom.o ${OBJECTDIR}/_ext/720216443/GPIO_Wrapper.o ${OBJECTDIR}/_ext/458956362/modbus_rtu.o ${OBJECTDIR}/_ext/2085872057/segment_led.o ${OBJECTDIR}/_ext/1460164945/wdt.o ${OBJECTDIR}/main.o ${OBJECTDIR}/mcc_generated_files/tmr2.o

# Source Files
SOURCEFILES=mcc_generated_files/clock.c mcc_generated_files/interrupt_manager.c mcc_generated_files/where_was_i.s mcc_generated_files/system.c mcc_generated_files/traps.c mcc_generated_files/mcc.c mcc_generated_files/reset.c mcc_generated_files/pin_manager.c mcc_generated_files/uart2.c mcc_generated_files/uart1.c mcc_generated_files/i2c1.c mcc_generated_files/tmr5.c mcc_generated_files/ext_int.c ../Source/MiddleWare/EEPROM/eeprom.c ../Source/MiddleWare/GPIO_Wrapper/GPIO_Wrapper.c ../Source/MiddleWare/modbus_RTU/modbus_rtu.c ../Source/MiddleWare/Segment_Led/segment_led.c ../Source/MiddleWare/WDT/wdt.c main.c mcc_generated_files/tmr2.c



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
${OBJECTDIR}/mcc_generated_files/clock.o: mcc_generated_files/clock.c  .generated_files/flags/default/34c99f182c0fb5017d6fb2950221b23d24f8ce6f .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/clock.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/clock.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/clock.c  -o ${OBJECTDIR}/mcc_generated_files/clock.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/clock.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/DebugPrint" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/interrupt_manager.o: mcc_generated_files/interrupt_manager.c  .generated_files/flags/default/42270b2172861aa60f45086d856931339495c489 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/interrupt_manager.c  -o ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/interrupt_manager.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/DebugPrint" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/system.o: mcc_generated_files/system.c  .generated_files/flags/default/d38c97b665fc8a8d5612a494faf6b74fdb27f154 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/system.c  -o ${OBJECTDIR}/mcc_generated_files/system.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/system.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/DebugPrint" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/traps.o: mcc_generated_files/traps.c  .generated_files/flags/default/729a717e616a02e99c465a4802899dce7898c3fe .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/traps.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/traps.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/traps.c  -o ${OBJECTDIR}/mcc_generated_files/traps.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/traps.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/DebugPrint" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/mcc.o: mcc_generated_files/mcc.c  .generated_files/flags/default/38365d5db04d085f783aec2e076cf2c3ee80ab02 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/mcc.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/mcc.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/mcc.c  -o ${OBJECTDIR}/mcc_generated_files/mcc.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/mcc.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/DebugPrint" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/reset.o: mcc_generated_files/reset.c  .generated_files/flags/default/6f7b54598c604e8c4efff8c8b7e32de7c8b63f75 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/reset.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/reset.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/reset.c  -o ${OBJECTDIR}/mcc_generated_files/reset.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/reset.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/DebugPrint" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/pin_manager.o: mcc_generated_files/pin_manager.c  .generated_files/flags/default/54b3ae356a2de5966cede41dc160ce36fe69a5d4 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/pin_manager.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/pin_manager.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/pin_manager.c  -o ${OBJECTDIR}/mcc_generated_files/pin_manager.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/pin_manager.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/DebugPrint" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/uart2.o: mcc_generated_files/uart2.c  .generated_files/flags/default/b05ec97cd63085eb6ea6fdec85c04b0fc4d54570 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart2.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart2.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/uart2.c  -o ${OBJECTDIR}/mcc_generated_files/uart2.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/uart2.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/DebugPrint" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/uart1.o: mcc_generated_files/uart1.c  .generated_files/flags/default/dbc68e0075d594bf09f06baef3545fb83f01f01 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart1.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart1.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/uart1.c  -o ${OBJECTDIR}/mcc_generated_files/uart1.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/uart1.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/DebugPrint" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/i2c1.o: mcc_generated_files/i2c1.c  .generated_files/flags/default/f09dea6482de693af39fef9c099564639e59e3bc .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/i2c1.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/i2c1.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/i2c1.c  -o ${OBJECTDIR}/mcc_generated_files/i2c1.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/i2c1.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/DebugPrint" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/tmr5.o: mcc_generated_files/tmr5.c  .generated_files/flags/default/eab9b853a800030debad239fc992b4bbc4ddd411 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tmr5.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tmr5.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/tmr5.c  -o ${OBJECTDIR}/mcc_generated_files/tmr5.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/tmr5.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/DebugPrint" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/ext_int.o: mcc_generated_files/ext_int.c  .generated_files/flags/default/d9f4326f9ecbf595d65293a0e298bc50b247625d .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/ext_int.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/ext_int.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/ext_int.c  -o ${OBJECTDIR}/mcc_generated_files/ext_int.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/ext_int.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/DebugPrint" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/859541640/eeprom.o: ../Source/MiddleWare/EEPROM/eeprom.c  .generated_files/flags/default/ec59a4bd7e0421ff912e0a2d5c6338b5dcae56fc .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/859541640" 
	@${RM} ${OBJECTDIR}/_ext/859541640/eeprom.o.d 
	@${RM} ${OBJECTDIR}/_ext/859541640/eeprom.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/MiddleWare/EEPROM/eeprom.c  -o ${OBJECTDIR}/_ext/859541640/eeprom.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/859541640/eeprom.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/DebugPrint" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/720216443/GPIO_Wrapper.o: ../Source/MiddleWare/GPIO_Wrapper/GPIO_Wrapper.c  .generated_files/flags/default/b042f6cb68a9b45a153b12344457ecc99435332e .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/720216443" 
	@${RM} ${OBJECTDIR}/_ext/720216443/GPIO_Wrapper.o.d 
	@${RM} ${OBJECTDIR}/_ext/720216443/GPIO_Wrapper.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/MiddleWare/GPIO_Wrapper/GPIO_Wrapper.c  -o ${OBJECTDIR}/_ext/720216443/GPIO_Wrapper.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/720216443/GPIO_Wrapper.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/DebugPrint" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/458956362/modbus_rtu.o: ../Source/MiddleWare/modbus_RTU/modbus_rtu.c  .generated_files/flags/default/12f109539effe990bb2efabc56789b95f6ae00a9 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/458956362" 
	@${RM} ${OBJECTDIR}/_ext/458956362/modbus_rtu.o.d 
	@${RM} ${OBJECTDIR}/_ext/458956362/modbus_rtu.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/MiddleWare/modbus_RTU/modbus_rtu.c  -o ${OBJECTDIR}/_ext/458956362/modbus_rtu.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/458956362/modbus_rtu.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/DebugPrint" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/2085872057/segment_led.o: ../Source/MiddleWare/Segment_Led/segment_led.c  .generated_files/flags/default/34d88f970a4bec5b2b7ea2353a66f48b6367a259 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2085872057" 
	@${RM} ${OBJECTDIR}/_ext/2085872057/segment_led.o.d 
	@${RM} ${OBJECTDIR}/_ext/2085872057/segment_led.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/MiddleWare/Segment_Led/segment_led.c  -o ${OBJECTDIR}/_ext/2085872057/segment_led.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/2085872057/segment_led.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/DebugPrint" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/1460164945/wdt.o: ../Source/MiddleWare/WDT/wdt.c  .generated_files/flags/default/a01a5120fa6a746a018e8c6142bd8bf4b50d45ba .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1460164945" 
	@${RM} ${OBJECTDIR}/_ext/1460164945/wdt.o.d 
	@${RM} ${OBJECTDIR}/_ext/1460164945/wdt.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/MiddleWare/WDT/wdt.c  -o ${OBJECTDIR}/_ext/1460164945/wdt.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/1460164945/wdt.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/DebugPrint" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/main.o: main.c  .generated_files/flags/default/2d684564ce99250d2a7614f3124a42b55065fa60 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}" 
	@${RM} ${OBJECTDIR}/main.o.d 
	@${RM} ${OBJECTDIR}/main.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  main.c  -o ${OBJECTDIR}/main.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/main.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/DebugPrint" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/tmr2.o: mcc_generated_files/tmr2.c  .generated_files/flags/default/d65e07b64f0197f12c7732094633f99dc96f6830 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tmr2.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tmr2.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/tmr2.c  -o ${OBJECTDIR}/mcc_generated_files/tmr2.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/tmr2.o.d"      -g -D__DEBUG   -mno-eds-warn  -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/DebugPrint" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
else
${OBJECTDIR}/mcc_generated_files/clock.o: mcc_generated_files/clock.c  .generated_files/flags/default/737287d59db69a1cd3619d0b8955f52081657dda .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/clock.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/clock.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/clock.c  -o ${OBJECTDIR}/mcc_generated_files/clock.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/clock.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/DebugPrint" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/interrupt_manager.o: mcc_generated_files/interrupt_manager.c  .generated_files/flags/default/e1d43cf80fcb10be84ce1c5ef943a9aeae6ce08e .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/interrupt_manager.c  -o ${OBJECTDIR}/mcc_generated_files/interrupt_manager.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/interrupt_manager.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/DebugPrint" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/system.o: mcc_generated_files/system.c  .generated_files/flags/default/4401aeb1b017fa877666702caf1b5a0ff3cdea6 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/system.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/system.c  -o ${OBJECTDIR}/mcc_generated_files/system.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/system.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/DebugPrint" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/traps.o: mcc_generated_files/traps.c  .generated_files/flags/default/4140bf98d1456d4a5eefeb42bcdd7caf1ce31d37 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/traps.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/traps.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/traps.c  -o ${OBJECTDIR}/mcc_generated_files/traps.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/traps.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/DebugPrint" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/mcc.o: mcc_generated_files/mcc.c  .generated_files/flags/default/5ee082e961355d9c7cb8ef7e596b3eeace6db933 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/mcc.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/mcc.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/mcc.c  -o ${OBJECTDIR}/mcc_generated_files/mcc.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/mcc.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/DebugPrint" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/reset.o: mcc_generated_files/reset.c  .generated_files/flags/default/2cca2c8a57c0270a63c20e5e0ef586a617c429cc .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/reset.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/reset.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/reset.c  -o ${OBJECTDIR}/mcc_generated_files/reset.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/reset.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/DebugPrint" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/pin_manager.o: mcc_generated_files/pin_manager.c  .generated_files/flags/default/ccf799880e19a0088ef1ca6740a7fc6d58b59de4 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/pin_manager.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/pin_manager.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/pin_manager.c  -o ${OBJECTDIR}/mcc_generated_files/pin_manager.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/pin_manager.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/DebugPrint" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/uart2.o: mcc_generated_files/uart2.c  .generated_files/flags/default/fb5d70a357facb08c53188f2c9a2a0879eb95819 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart2.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart2.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/uart2.c  -o ${OBJECTDIR}/mcc_generated_files/uart2.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/uart2.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/DebugPrint" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/uart1.o: mcc_generated_files/uart1.c  .generated_files/flags/default/920d8a50f5ad73aea86fdbfde63bdcca9d5cdf31 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart1.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/uart1.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/uart1.c  -o ${OBJECTDIR}/mcc_generated_files/uart1.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/uart1.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/DebugPrint" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/i2c1.o: mcc_generated_files/i2c1.c  .generated_files/flags/default/596e2deb9949401e29e83ec2c12c30df85e97563 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/i2c1.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/i2c1.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/i2c1.c  -o ${OBJECTDIR}/mcc_generated_files/i2c1.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/i2c1.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/DebugPrint" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/tmr5.o: mcc_generated_files/tmr5.c  .generated_files/flags/default/db666fecb1189ebac4be6012b84573d1acc3a2d1 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tmr5.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tmr5.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/tmr5.c  -o ${OBJECTDIR}/mcc_generated_files/tmr5.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/tmr5.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/DebugPrint" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/ext_int.o: mcc_generated_files/ext_int.c  .generated_files/flags/default/f98f80ddc3a849cc70b17dcb30c15ac932cacc45 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/ext_int.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/ext_int.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/ext_int.c  -o ${OBJECTDIR}/mcc_generated_files/ext_int.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/ext_int.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/DebugPrint" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/859541640/eeprom.o: ../Source/MiddleWare/EEPROM/eeprom.c  .generated_files/flags/default/481f0774e81bb54e9fb53e9935cc32826e38df53 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/859541640" 
	@${RM} ${OBJECTDIR}/_ext/859541640/eeprom.o.d 
	@${RM} ${OBJECTDIR}/_ext/859541640/eeprom.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/MiddleWare/EEPROM/eeprom.c  -o ${OBJECTDIR}/_ext/859541640/eeprom.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/859541640/eeprom.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/DebugPrint" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/720216443/GPIO_Wrapper.o: ../Source/MiddleWare/GPIO_Wrapper/GPIO_Wrapper.c  .generated_files/flags/default/1cefece342fa4c2220370e8ac6f6fc6b6006bab6 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/720216443" 
	@${RM} ${OBJECTDIR}/_ext/720216443/GPIO_Wrapper.o.d 
	@${RM} ${OBJECTDIR}/_ext/720216443/GPIO_Wrapper.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/MiddleWare/GPIO_Wrapper/GPIO_Wrapper.c  -o ${OBJECTDIR}/_ext/720216443/GPIO_Wrapper.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/720216443/GPIO_Wrapper.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/DebugPrint" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/458956362/modbus_rtu.o: ../Source/MiddleWare/modbus_RTU/modbus_rtu.c  .generated_files/flags/default/ccb2b7bc81d8fda8f5b6a9ecad13cacd132ebc10 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/458956362" 
	@${RM} ${OBJECTDIR}/_ext/458956362/modbus_rtu.o.d 
	@${RM} ${OBJECTDIR}/_ext/458956362/modbus_rtu.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/MiddleWare/modbus_RTU/modbus_rtu.c  -o ${OBJECTDIR}/_ext/458956362/modbus_rtu.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/458956362/modbus_rtu.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/DebugPrint" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/2085872057/segment_led.o: ../Source/MiddleWare/Segment_Led/segment_led.c  .generated_files/flags/default/1cb138b620ffa3fa6e10807ec3b4fa1fd198524f .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/2085872057" 
	@${RM} ${OBJECTDIR}/_ext/2085872057/segment_led.o.d 
	@${RM} ${OBJECTDIR}/_ext/2085872057/segment_led.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/MiddleWare/Segment_Led/segment_led.c  -o ${OBJECTDIR}/_ext/2085872057/segment_led.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/2085872057/segment_led.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/DebugPrint" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/_ext/1460164945/wdt.o: ../Source/MiddleWare/WDT/wdt.c  .generated_files/flags/default/95e880d6494be25aa38b8c7d5654831b6dcbd77d .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/_ext/1460164945" 
	@${RM} ${OBJECTDIR}/_ext/1460164945/wdt.o.d 
	@${RM} ${OBJECTDIR}/_ext/1460164945/wdt.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  ../Source/MiddleWare/WDT/wdt.c  -o ${OBJECTDIR}/_ext/1460164945/wdt.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/_ext/1460164945/wdt.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/DebugPrint" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/main.o: main.c  .generated_files/flags/default/b06c643c95c787f20f02e35f25d30ae6dd5af937 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}" 
	@${RM} ${OBJECTDIR}/main.o.d 
	@${RM} ${OBJECTDIR}/main.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  main.c  -o ${OBJECTDIR}/main.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/main.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/DebugPrint" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
${OBJECTDIR}/mcc_generated_files/tmr2.o: mcc_generated_files/tmr2.c  .generated_files/flags/default/63a59bed32c220b1fc95cf29ea9d9085a65df1a0 .generated_files/flags/default/da39a3ee5e6b4b0d3255bfef95601890afd80709
	@${MKDIR} "${OBJECTDIR}/mcc_generated_files" 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tmr2.o.d 
	@${RM} ${OBJECTDIR}/mcc_generated_files/tmr2.o 
	${MP_CC} $(MP_EXTRA_CC_PRE)  mcc_generated_files/tmr2.c  -o ${OBJECTDIR}/mcc_generated_files/tmr2.o  -c -mcpu=$(MP_PROCESSOR_OPTION)  -MP -MMD -MF "${OBJECTDIR}/mcc_generated_files/tmr2.o.d"      -mno-eds-warn  -g -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)  -O0 -I"." -I"mcc_generated_files" -I"../Source" -I"../Source/DebugPrint" -I"../Source/MiddleWare/EEPROM" -I"../Source/MiddleWare/modbus_RTU" -I"../Source/MiddleWare/Segment_Led" -I"../Source/MiddleWare/GPIO_Wrapper" -I"../Source/MiddleWare/WDT" -msmart-io=1 -Wall -msfr-warn=off    -mdfp="${DFP_DIR}/xc16"
	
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
else
endif

# ------------------------------------------------------------------------------------
# Rules for buildStep: link
ifeq ($(TYPE_IMAGE), DEBUG_RUN)
${DISTDIR}/smart-controller.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}: ${OBJECTFILES}  nbproject/Makefile-${CND_CONF}.mk    
	@${MKDIR} ${DISTDIR} 
	${MP_CC} $(MP_EXTRA_LD_PRE)  -o ${DISTDIR}/smart-controller.X.${IMAGE_TYPE}.${OUTPUT_SUFFIX}  ${OBJECTFILES_QUOTED_IF_SPACED}      -mcpu=$(MP_PROCESSOR_OPTION)        -D__DEBUG=__DEBUG   -omf=elf -DXPRJ_default=$(CND_CONF)    $(COMPARISON_BUILD)      -Wl,--local-stack,,--defsym=__MPLAB_BUILD=1,--defsym=__MPLAB_DEBUG=1,--defsym=__DEBUG=1,-D__DEBUG=__DEBUG,,$(MP_LINKER_FILE_OPTION),--stack=16,--check-sections,--data-init,--pack-data,--handles,--isr,--no-gc-sections,--fill-upper=0,--stackguard=16,--no-force-link,--smart-io,-Map="${DISTDIR}/${PROJECTNAME}.${IMAGE_TYPE}.map",--report-mem,--memorysummary,${DISTDIR}/memoryfile.xml$(MP_EXTRA_LD_POST)  -mdfp="${DFP_DIR}/xc16" 
	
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
