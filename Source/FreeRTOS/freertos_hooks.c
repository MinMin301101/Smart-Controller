#include "FreeRTOS.h"
#include "task.h"

/* Bộ nhớ static cho Idle Task */
static StaticTask_t xIdleTaskTCB;
static StackType_t uxIdleTaskStack[configMINIMAL_STACK_SIZE];

/* Bộ nhớ static cho Timer Task */
//static StaticTask_t xTimerTaskTCB;
//static StackType_t uxTimerTaskStack[configTIMER_TASK_STACK_DEPTH];

/* Hook cấp bộ nhớ cho Idle Task */
void vApplicationGetIdleTaskMemory( StaticTask_t **ppxIdleTaskTCBBuffer,
                                    StackType_t **ppxIdleTaskStackBuffer,
                                    uint32_t *pulIdleTaskStackSize )
{
    *ppxIdleTaskTCBBuffer   = &xIdleTaskTCB;
    *ppxIdleTaskStackBuffer = uxIdleTaskStack;
    *pulIdleTaskStackSize   = configMINIMAL_STACK_SIZE;
}

///* Hook cấp bộ nhớ cho Timer Service Task */
//void vApplicationGetTimerTaskMemory( StaticTask_t **ppxTimerTaskTCBBuffer,
//                                     StackType_t **ppxTimerTaskStackBuffer,
//                                     uint32_t *pulTimerTaskStackSize )
//{
//    *ppxTimerTaskTCBBuffer   = &xTimerTaskTCB;
//    *ppxTimerTaskStackBuffer = uxTimerTaskStack;
//    *pulTimerTaskStackSize   = configTIMER_TASK_STACK_DEPTH;
//}
