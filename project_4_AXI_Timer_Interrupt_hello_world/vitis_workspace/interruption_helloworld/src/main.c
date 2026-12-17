#include "xparameters.h"
#include "xtmrctr.h"
#include "xintc.h"
#include "xil_exception.h"
#include "xil_printf.h"

/* Use base addresses directly since Device ID macros aren't generated */
#define TIMER_DEVICE_ID    0   /* first (and only) timer instance */
#define INTC_DEVICE_ID     0   /* first (and only) intc instance */
#define TIMER_INTR_ID      XPAR_FABRIC_AXI_TIMER_0_INTR  /* = 0 */

/* 100MHz → 100,000,000 counts = 1 second */
#define TIMER_LOAD_VALUE   XPAR_AXI_TIMER_0_CLOCK_FREQUENCY

XTmrCtr TimerInstance;
XIntc   InterruptController;

volatile int second_counter = 0;

void Timer_Interrupt_Handler(void *CallbackRef, u8 TmrCtrNumber) {
    XTmrCtr *InstancePtr = (XTmrCtr *)CallbackRef;

    if (XTmrCtr_IsExpired(InstancePtr, TmrCtrNumber)) {
        second_counter++;
        xil_printf("Tick: %d s\r\n", second_counter);

        if (second_counter >= 5) {
            xil_printf("Hello World from Interrupt! (5s passed)\r\n");
            second_counter = 0;
        }
    }
}

int main() {
    int Status;

    /* 1. Initialize Timer */
    Status = XTmrCtr_Initialize(&TimerInstance, TIMER_DEVICE_ID);
    if (Status != XST_SUCCESS) {
        xil_printf("Timer init failed!\r\n");
        return XST_FAILURE;
    }

    XTmrCtr_SetHandler(&TimerInstance,
                       Timer_Interrupt_Handler,
                       &TimerInstance);

    XTmrCtr_SetResetValue(&TimerInstance, 0, TIMER_LOAD_VALUE);
    XTmrCtr_SetOptions(&TimerInstance, 0,
                       XTC_INT_MODE_OPTION    |
                       XTC_AUTO_RELOAD_OPTION |
                       XTC_DOWN_COUNT_OPTION);

    /* 2. Initialize Interrupt Controller */
    Status = XIntc_Initialize(&InterruptController, INTC_DEVICE_ID);
    if (Status != XST_SUCCESS) {
        xil_printf("INTC init failed!\r\n");
        return XST_FAILURE;
    }

    Status = XIntc_Connect(&InterruptController,
                           TIMER_INTR_ID,
                           (XInterruptHandler)XTmrCtr_InterruptHandler,
                           &TimerInstance);
    if (Status != XST_SUCCESS) {
        xil_printf("INTC connect failed!\r\n");
        return XST_FAILURE;
    }

    Status = XIntc_Start(&InterruptController, XIN_REAL_MODE);
    if (Status != XST_SUCCESS) {
        xil_printf("INTC start failed!\r\n");
        return XST_FAILURE;
    }

    XIntc_Enable(&InterruptController, TIMER_INTR_ID);

    /* 3. Enable MicroBlaze exceptions */
    Xil_ExceptionInit();
    Xil_ExceptionRegisterHandler(XIL_EXCEPTION_ID_INT,
                         (Xil_ExceptionHandler)XIntc_InterruptHandler,
                         &InterruptController);
    Xil_ExceptionEnable();

    /* 4. Start Timer */
    XTmrCtr_Start(&TimerInstance, 0);

    xil_printf("Timer started. Counting to 5s...\r\n");

    while (1) { /* ISR does all the work */ }

    return 0;
}