#include "FreeRTOS.h"
#include "task.h"
#include "semphr.h"
#include "xaxidma.h"
#include "xparameters.h"
#include "xil_printf.h"
#include "xintc.h"
#include "xil_cache.h"
#include "xil_exception.h"

#define TRANSFER_SIZE       1000
#define BYTES_TO_TRANSFER   (TRANSFER_SIZE * sizeof(int))

// From xparameters.h:
// XPAR_FABRIC_AXI_DMA_0_INTR   = 1  → MM2S done
// XPAR_FABRIC_AXI_DMA_0_INTR_1 = 2  → S2MM done
#define DMA_MM2S_INTR_ID    XPAR_FABRIC_AXI_DMA_0_INTR
#define DMA_S2MM_INTR_ID    XPAR_FABRIC_AXI_DMA_0_INTR_1

XAxiDma  AxiDma;
XIntc    Intc;

SemaphoreHandle_t dma_tx_sem;
SemaphoreHandle_t dma_rx_sem;
SemaphoreHandle_t data_ready_sem;
SemaphoreHandle_t analysis_ready_sem;

int TxBuffer[TRANSFER_SIZE] __attribute__((aligned(32)));
int RxBuffer[TRANSFER_SIZE] __attribute__((aligned(32)));

static void TxIntrHandler(void *Callback) {
    XAxiDma *AxiDmaInst = (XAxiDma *)Callback;
    u32 IrqStatus = XAxiDma_IntrGetIrq(AxiDmaInst, XAXIDMA_DMA_TO_DEVICE);
    XAxiDma_IntrAckIrq(AxiDmaInst, IrqStatus, XAXIDMA_DMA_TO_DEVICE);
    if (IrqStatus & XAXIDMA_IRQ_IOC_MASK) {
        BaseType_t xHigherPriorityTaskWoken = pdFALSE;
        xSemaphoreGiveFromISR(dma_tx_sem, &xHigherPriorityTaskWoken);
        portYIELD_FROM_ISR(xHigherPriorityTaskWoken);
    }
}

static void RxIntrHandler(void *Callback) {
    XAxiDma *AxiDmaInst = (XAxiDma *)Callback;
    u32 IrqStatus = XAxiDma_IntrGetIrq(AxiDmaInst, XAXIDMA_DEVICE_TO_DMA);
    XAxiDma_IntrAckIrq(AxiDmaInst, IrqStatus, XAXIDMA_DEVICE_TO_DMA);
    if (IrqStatus & XAXIDMA_IRQ_IOC_MASK) {
        BaseType_t xHigherPriorityTaskWoken = pdFALSE;
        xSemaphoreGiveFromISR(dma_rx_sem, &xHigherPriorityTaskWoken);
        portYIELD_FROM_ISR(xHigherPriorityTaskWoken);
    }
}

int SetupHardware() {
    XAxiDma_Config *DmaCfg = XAxiDma_LookupConfig(XPAR_XAXIDMA_0_BASEADDR);
    if (!DmaCfg) {
        xil_printf("ERROR: DMA config not found!\n\r");
        return XST_FAILURE;
    }
    if (XAxiDma_CfgInitialize(&AxiDma, DmaCfg) != XST_SUCCESS) {
        xil_printf("ERROR: DMA init failed!\n\r");
        return XST_FAILURE;
    }
    if (XAxiDma_HasSg(&AxiDma)) {
        xil_printf("ERROR: SG mode detected!\n\r");
        return XST_FAILURE;
    }
    xil_printf("DMA OK\n\r");

    if (XIntc_Initialize(&Intc, XPAR_XINTC_0_BASEADDR) != XST_SUCCESS) {
        xil_printf("ERROR: INTC init failed!\n\r");
        return XST_FAILURE;
    }

    // Vector IDs from xparameters.h:
    // XPAR_FABRIC_AXI_DMA_0_INTR   = 1 (MM2S)
    // XPAR_FABRIC_AXI_DMA_0_INTR_1 = 2 (S2MM)
    XIntc_Connect(&Intc, DMA_MM2S_INTR_ID,
                  (XInterruptHandler)TxIntrHandler, &AxiDma);
    XIntc_Connect(&Intc, DMA_S2MM_INTR_ID,
                  (XInterruptHandler)RxIntrHandler, &AxiDma);

    if (XIntc_Start(&Intc, XIN_REAL_MODE) != XST_SUCCESS) {
        xil_printf("ERROR: INTC start failed!\n\r");
        return XST_FAILURE;
    }

    XIntc_Enable(&Intc, DMA_MM2S_INTR_ID);
    XIntc_Enable(&Intc, DMA_S2MM_INTR_ID);

    Xil_ExceptionInit();
    Xil_ExceptionRegisterHandler(XIL_EXCEPTION_ID_INT,
                                 (Xil_ExceptionHandler)XIntc_InterruptHandler,
                                 &Intc);
    Xil_ExceptionEnable();

    XAxiDma_IntrEnable(&AxiDma, XAXIDMA_IRQ_IOC_MASK, XAXIDMA_DMA_TO_DEVICE);
    XAxiDma_IntrEnable(&AxiDma, XAXIDMA_IRQ_IOC_MASK, XAXIDMA_DEVICE_TO_DMA);

    xil_printf("Hardware setup complete.\n\r");
    return XST_SUCCESS;
}

void Task_GenerateData(void *p) {
    (void)p;
    while (1) {
        xil_printf("\n\r[Task A] Generating square wave...\n\r");
        for (int i = 0; i < TRANSFER_SIZE; i++) {
            TxBuffer[i] = (i % 20 < 10) ? 1024 : -1024;
            RxBuffer[i] = 0;
        }
        Xil_DCacheFlushRange((UINTPTR)TxBuffer, BYTES_TO_TRANSFER);
        Xil_DCacheFlushRange((UINTPTR)RxBuffer, BYTES_TO_TRANSFER);
        xSemaphoreGive(data_ready_sem);
        vTaskDelay(pdMS_TO_TICKS(2000));
    }
}

void Task_RunAccelerator(void *p) {
    (void)p;
    while (1) {
        xSemaphoreTake(data_ready_sem, portMAX_DELAY);
        xil_printf("[Task B] Triggering DMA...\n\r");

        // S2MM first, then MM2S — order is critical
        XAxiDma_SimpleTransfer(&AxiDma, (UINTPTR)RxBuffer,
                               BYTES_TO_TRANSFER, XAXIDMA_DEVICE_TO_DMA);
        XAxiDma_SimpleTransfer(&AxiDma, (UINTPTR)TxBuffer,
                               BYTES_TO_TRANSFER, XAXIDMA_DMA_TO_DEVICE);

        // Sleep until hardware interrupts wake us
        xSemaphoreTake(dma_tx_sem, portMAX_DELAY);
        xSemaphoreTake(dma_rx_sem, portMAX_DELAY);

        xil_printf("[Task B] Done. Invalidating cache...\n\r");
        Xil_DCacheInvalidateRange((UINTPTR)RxBuffer, BYTES_TO_TRANSFER);
        xSemaphoreGive(analysis_ready_sem);
    }
}

void Task_AnalyzeResults(void *p) {
    (void)p;
    while (1) {
        xSemaphoreTake(analysis_ready_sem, portMAX_DELAY);

        long long power_sum = 0;
        int max_val = RxBuffer[0];
        int min_val = RxBuffer[0];

        for (int i = 0; i < TRANSFER_SIZE; i++) {
            power_sum += (long long)RxBuffer[i] * RxBuffer[i];
            if (RxBuffer[i] > max_val) max_val = RxBuffer[i];
            if (RxBuffer[i] < min_val) min_val = RxBuffer[i];
        }

        xil_printf("[Task C] Power=%lld Max=%d Min=%d\n\r",
                   power_sum, max_val, min_val);
        xil_printf("[Task C] [0]=%d [8]=%d [499]=%d [500]=%d [999]=%d\n\r",
                   RxBuffer[0], RxBuffer[8], RxBuffer[499],
                   RxBuffer[500], RxBuffer[999]);
    }
}

int main() {
    xil_printf("\n\r=== FreeRTOS + DMA + HLS FIR Pipeline ===\n\r");

    if (SetupHardware() != XST_SUCCESS) {
        xil_printf("FATAL: Hardware init failed.\n\r");
        return -1;
    }

    dma_tx_sem         = xSemaphoreCreateBinary();
    dma_rx_sem         = xSemaphoreCreateBinary();
    data_ready_sem     = xSemaphoreCreateBinary();
    analysis_ready_sem = xSemaphoreCreateBinary();

    if (!dma_tx_sem || !dma_rx_sem || !data_ready_sem || !analysis_ready_sem) {
        xil_printf("FATAL: Semaphore creation failed!\n\r");
        return -1;
    }

    xTaskCreate(Task_GenerateData,   "GenData",  1024, NULL, 1, NULL);
    xTaskCreate(Task_RunAccelerator, "RunAccel", 1024, NULL, 2, NULL);
    xTaskCreate(Task_AnalyzeResults, "Analyze",  1024, NULL, 1, NULL);

    xil_printf("Starting scheduler...\n\r");
    vTaskStartScheduler();

    xil_printf("FATAL: Scheduler returned!\n\r");
    return 0;
}