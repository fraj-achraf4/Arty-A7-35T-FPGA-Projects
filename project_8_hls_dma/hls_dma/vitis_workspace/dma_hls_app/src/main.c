#include <stdio.h>
#include "xil_io.h"
#include "xil_printf.h"
#include "xaxidma.h"
#include "xtmrctr.h"
#include "xil_cache.h"
#include "xparameters.h"

#define TRANSFER_SIZE      1000
#define BYTES_TO_TRANSFER  (TRANSFER_SIZE * sizeof(int))

XAxiDma  AxiDma;
XTmrCtr  Timer;

int TxBuffer[TRANSFER_SIZE] __attribute__((aligned(32)));
int RxBuffer[TRANSFER_SIZE] __attribute__((aligned(32)));

int main() {
    xil_printf("\n\r--- Starting DMA + FIR Filter Test ---\n\r");

    // 1. DMA Init — use XAxiDma_LookupConfig (compiler confirmed this name)
    XAxiDma_Config *CfgPtr = XAxiDma_LookupConfig(XPAR_XAXIDMA_0_BASEADDR);
    if (!CfgPtr) {
        xil_printf("ERROR: DMA config not found!\n\r");
        return XST_FAILURE;
    }
    if (XAxiDma_CfgInitialize(&AxiDma, CfgPtr) != XST_SUCCESS) {
        xil_printf("ERROR: DMA init failed!\n\r");
        return XST_FAILURE;
    }
    if (XAxiDma_HasSg(&AxiDma)) {
        xil_printf("ERROR: SG mode detected!\n\r");
        return XST_FAILURE;
    }
    XAxiDma_IntrDisable(&AxiDma, XAXIDMA_IRQ_ALL_MASK, XAXIDMA_DEVICE_TO_DMA);
    XAxiDma_IntrDisable(&AxiDma, XAXIDMA_IRQ_ALL_MASK, XAXIDMA_DMA_TO_DEVICE);
    xil_printf("DMA OK\n\r");

    // 2. Timer Init — XTmrCtr_CfgInitialize returns void, no status check
    XTmrCtr_Config *TmrCfg = XTmrCtr_LookupConfig(XPAR_XTMRCTR_0_BASEADDR);
    if (!TmrCfg) {
        xil_printf("ERROR: Timer config not found!\n\r");
        return XST_FAILURE;
    }
    XTmrCtr_CfgInitialize(&Timer, TmrCfg, TmrCfg->BaseAddress); // void return
    XTmrCtr_SetOptions(&Timer, 0, XTC_AUTO_RELOAD_OPTION);
    xil_printf("Timer OK\n\r");

    // 3. Generate input data
    for (int i = 0; i < TRANSFER_SIZE; i++) {
        TxBuffer[i] = (i < TRANSFER_SIZE / 2) ? 1024 : -1024;
        RxBuffer[i] = 0;
    }

    // 4. Flush cache → force CPU data into DDR3 before DMA reads
    Xil_DCacheFlushRange((UINTPTR)TxBuffer, BYTES_TO_TRANSFER);
    Xil_DCacheFlushRange((UINTPTR)RxBuffer, BYTES_TO_TRANSFER);

    xil_printf("Starting transfer of %d samples...\n\r", TRANSFER_SIZE);

    // 5. Start timer
    XTmrCtr_Reset(&Timer, 0);
    XTmrCtr_Start(&Timer, 0);

    // 6. Start DMA — RX (S2MM) MUST be first
    XAxiDma_SimpleTransfer(&AxiDma, (UINTPTR)RxBuffer,
                           BYTES_TO_TRANSFER, XAXIDMA_DEVICE_TO_DMA);
    XAxiDma_SimpleTransfer(&AxiDma, (UINTPTR)TxBuffer,
                           BYTES_TO_TRANSFER, XAXIDMA_DMA_TO_DEVICE);

    // 7. Poll until both channels finish
    while (XAxiDma_Busy(&AxiDma, XAXIDMA_DMA_TO_DEVICE)) {}
    while (XAxiDma_Busy(&AxiDma, XAXIDMA_DEVICE_TO_DMA)) {}

    // 8. Stop timer
    XTmrCtr_Stop(&Timer, 0);
    u32 cycles = XTmrCtr_GetValue(&Timer, 0);

    // 9. Invalidate cache → CPU reads fresh DMA data from DDR3
    Xil_DCacheInvalidateRange((UINTPTR)RxBuffer, BYTES_TO_TRANSFER);

    // 10. Results
    xil_printf("Done! Cycles: %lu | Time: ~%lu us\n\r", cycles, cycles / 81);
    xil_printf("\n\rSample Verification:\n\r");
    xil_printf("[0]   In:%d Out:%d\n\r", TxBuffer[0],   RxBuffer[0]);
    xil_printf("[8]   In:%d Out:%d\n\r", TxBuffer[8],   RxBuffer[8]);
    xil_printf("[499] In:%d Out:%d\n\r", TxBuffer[499], RxBuffer[499]);
    xil_printf("[500] In:%d Out:%d\n\r", TxBuffer[500], RxBuffer[500]);
    xil_printf("[999] In:%d Out:%d\n\r", TxBuffer[999], RxBuffer[999]);

    return 0;
}