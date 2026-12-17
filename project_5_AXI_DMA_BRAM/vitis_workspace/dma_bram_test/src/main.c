#include "xaxidma.h"
#include "xparameters.h"
#include "xil_cache.h"
#include "xil_printf.h"

#define DMA_BASE   XPAR_XAXIDMA_0_BASEADDR      
#define N          256
#define BYTES      (N * sizeof(u32))
#define BRAM_BASE  XPAR_AXI_BRAM_CTRL_0_BASEADDR

static u32 src[N] __attribute__((aligned(64)));
static u32 dst[N] __attribute__((aligned(64)));
static XAxiDma dma;

int main(void) {
    xil_printf("\r\n=== DMA BRAM Test ===\r\n");

    /* Init DMA */
    XAxiDma_Config *cfg = XAxiDma_LookupConfig(DMA_BASE);
    XAxiDma_CfgInitialize(&dma, cfg);
    XAxiDma_IntrDisable(&dma, XAXIDMA_IRQ_ALL_MASK,
                        XAXIDMA_DEVICE_TO_DMA);
    XAxiDma_IntrDisable(&dma, XAXIDMA_IRQ_ALL_MASK,
                        XAXIDMA_DMA_TO_DEVICE);

    /* Fill source, compute checksum */
    u32 src_sum = 0;
    for (int i = 0; i < N; i++) {
        src[i] = (u32)(i * 0x1234 + 0xABCD);
        src_sum += src[i];
    }
    xil_printf("Source checksum: 0x%08X\r\n", src_sum);

    /* Write src to BRAM via MicroBlaze */
    for (int i = 0; i < N; i++)
        Xil_Out32(BRAM_BASE + i*4, src[i]);

    /* Read BRAM back, verify */
    u32 bram_sum = 0;
    for (int i = 0; i < N; i++)
        bram_sum += Xil_In32(BRAM_BASE + i*4);
    xil_printf("BRAM checksum:   0x%08X %s\r\n",
        bram_sum, bram_sum==src_sum ? "PASS":"FAIL");

    /* Cache maintenance before DMA */
    Xil_DCacheFlushRange((UINTPTR)src, BYTES);
    Xil_DCacheInvalidateRange((UINTPTR)dst, BYTES);

    /* DMA: S2MM first, then MM2S */
    XAxiDma_SimpleTransfer(&dma, (UINTPTR)dst,
        BYTES, XAXIDMA_DEVICE_TO_DMA);
    XAxiDma_SimpleTransfer(&dma, (UINTPTR)src,
        BYTES, XAXIDMA_DMA_TO_DEVICE);

    /* Poll completion */
    while (XAxiDma_Busy(&dma, XAXIDMA_DEVICE_TO_DMA));
    while (XAxiDma_Busy(&dma, XAXIDMA_DMA_TO_DEVICE));

    /* Verify DMA result */
    u32 dst_sum = 0;
    for (int i = 0; i < N; i++) dst_sum += dst[i];
    xil_printf("DMA dst checksum:0x%08X %s\r\n",
        dst_sum, dst_sum==src_sum ? "PASS":"FAIL");

    return 0;
}