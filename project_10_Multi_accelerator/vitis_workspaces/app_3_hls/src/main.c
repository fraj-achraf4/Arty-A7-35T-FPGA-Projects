#include "xparameters.h"
#include "xaxidma.h"
#include "xuartlite.h"
#include "xil_cache.h"
#include "xil_printf.h"
#include "xil_io.h"
#include <stdio.h>
#include <string.h>

/* ════════════════════════════════════════════════
   Base addresses — taken directly from xparameters.h
   ════════════════════════════════════════════════ */
#define NORM_BASE    XPAR_NORMALIZE_0_BASEADDR       /* 0x44a10000 */
#define DOT_BASE     XPAR_DOTPRODUCT_0_BASEADDR      /* 0x44a00000 */
#define ARGMAX_BASE  XPAR_ARGMAX_0_BASEADDR          /* 0x00020000 */
#define TIMER_BASE   XPAR_AXI_TIMER_0_BASEADDR       /* 0x41c00000 */
#define MIG_BASE     XPAR_MIG_0_BASEADDRESS          /* 0x80000000 */

/* ════════════════════════════════════════════════
   DMA — Vitis 2024.2 SDT uses BASEADDR not DEVICE_ID
   ════════════════════════════════════════════════ */
#define DMA_BASE     XPAR_AXI_DMA_0_BASEADDR         /* 0x41e00000 */

/* ════════════════════════════════════════════════
   UART — Vitis 2024.2 SDT style
   ════════════════════════════════════════════════ */
#define UART_BASE    XPAR_AXI_UARTLITE_0_BASEADDR    /* 0x04060000 */

/* ════════════════════════════════════════════════
   HLS AP control register offsets
   ap_start=bit0, ap_done=bit1, ap_idle=bit2
   ════════════════════════════════════════════════ */
#define AP_CTRL         0x00
#define NORM_N          0x10
#define NORM_MEAN       0x18
#define NORM_INVSTD     0x20
#define DOT_N           0x10
#define DOT_WEIGHTS     0x20
#define ARGMAX_N        0x10

/* ════════════════════════════════════════════════
   AXI Timer registers (direct access)
   Clock = 100MHz per xparameters.h (0x5f5e100)
   1 tick = 10ns
   ════════════════════════════════════════════════ */
#define TCSR0           0x00
#define TLR0            0x04
#define TCR0            0x08

/* ════════════════════════════════════════════════
   Pipeline parameters
   ════════════════════════════════════════════════ */
#define N_FEATURES      16
#define N_RUNS          100

/* ════════════════════════════════════════════════
   DDR3 buffers — 64-byte aligned
   ════════════════════════════════════════════════ */
float __attribute__((aligned(64))) src_buf[N_FEATURES];
int   __attribute__((aligned(64))) dst_buf[4];

/* ════════════════════════════════════════════════
   DMA instance — use BASEADDR-based init for SDT
   ════════════════════════════════════════════════ */
XAxiDma dma;
XUartLite uart;

/* ════════════════════════════════════════════════
   HLS IP helpers
   ════════════════════════════════════════════════ */
static inline void hls_write_float(u32 base, u32 off, float v)
{
    Xil_Out32(base + off, *(u32*)&v);
}

static inline void hls_write_int(u32 base, u32 off, int v)
{
    Xil_Out32(base + off, (u32)v);
}

static inline void hls_start(u32 base)
{
    Xil_Out32(base + AP_CTRL, 0x01);
}

/* ════════════════════════════════════════════════
   Timer helpers
   ════════════════════════════════════════════════ */
static void timer_init(void)
{
    Xil_Out32(TIMER_BASE + TLR0,  0x00000000);
    Xil_Out32(TIMER_BASE + TCSR0, 0x20);       /* load */
    Xil_Out32(TIMER_BASE + TCSR0, 0x80);       /* start, count up */
}

static inline u32 timer_now(void)
{
    return Xil_In32(TIMER_BASE + TCR0);
}

/* ════════════════════════════════════════════════
   Configure all 3 HLS IPs
   ════════════════════════════════════════════════ */
static void configure_hls_ips(void)
{
    /* Normalize: mean=0.5, inv_std=10.0 (=1/0.1) */
    hls_write_int  (NORM_BASE, NORM_N,      N_FEATURES);
    hls_write_float(NORM_BASE, NORM_MEAN,   0.5f);
    hls_write_float(NORM_BASE, NORM_INVSTD, 10.0f);

    /* DotProduct: uniform weights = 1/N */
    hls_write_int(DOT_BASE, DOT_N, N_FEATURES);
    float w = 1.0f / (float)N_FEATURES;
    for(int i = 0; i < N_FEATURES; i++)
        hls_write_float(DOT_BASE, DOT_WEIGHTS + i * 4, w);

    /* Argmax */
    hls_write_int(ARGMAX_BASE, ARGMAX_N, N_FEATURES);
}

/* ════════════════════════════════════════════════
   DDR3 calibration wait
   ════════════════════════════════════════════════ */
static void wait_for_ddr(void)
{
    xil_printf("Waiting for DDR3 calibration...\r\n");
    /* MIG calibrates in ~100-200ms at 100MHz */
    for(volatile int d = 0; d < 8000000; d++);
    xil_printf("DDR3 ready.\r\n\r\n");
}

/* ════════════════════════════════════════════════
   Run one pipeline pass — returns elapsed cycles
   ════════════════════════════════════════════════ */
static u32 run_pipeline(void)
{
    /* 1. Start HLS IPs BEFORE DMA fires */
    hls_start(NORM_BASE);
    hls_start(DOT_BASE);
    hls_start(ARGMAX_BASE);

    /* 2. Flush CPU cache to DDR3 */
    Xil_DCacheFlushRange((UINTPTR)src_buf,
                          N_FEATURES * sizeof(float));
    Xil_DCacheFlushRange((UINTPTR)dst_buf,
                          sizeof(dst_buf));

    /* 3. START timestamp */
    u32 t_start = timer_now();

    /* 4. DMA MM2S — send src_buf to HLS pipeline */
    XAxiDma_SimpleTransfer(&dma,
        (UINTPTR)src_buf,
        N_FEATURES * sizeof(float),
        XAXIDMA_DMA_TO_DEVICE);

    /* 5. DMA S2MM — receive result into dst_buf */
    XAxiDma_SimpleTransfer(&dma,
        (UINTPTR)dst_buf,
        sizeof(dst_buf),
        XAXIDMA_DEVICE_TO_DMA);

    /* 6. Poll until receive is complete */
    while(XAxiDma_Busy(&dma, XAXIDMA_DEVICE_TO_DMA));

    /* 7. STOP timestamp */
    u32 t_stop = timer_now();

    /* 8. Invalidate cache so CPU reads fresh DDR3 */
    Xil_DCacheInvalidateRange((UINTPTR)dst_buf,
                               sizeof(dst_buf));

    return (t_stop - t_start);
}

/* ════════════════════════════════════════════════
   Print float without %f (MicroBlaze xil_printf
   does not support floating point format)
   ════════════════════════════════════════════════ */
static void print_float_2dp(float v)
{
    int whole = (int)v;
    int frac  = (int)((v - (float)whole) * 100.0f);
    if(frac < 0) frac = -frac;
    xil_printf("%d.%02d", whole, frac);
}

/* ════════════════════════════════════════════════
   Main
   ════════════════════════════════════════════════ */
int main(void)
{
    /* ── Init UART ── */
    XUartLite_Initialize(&uart, XPAR_XUARTLITE_0_BASEADDR);

    xil_printf("\r\n");
    xil_printf("================================================\r\n");
    xil_printf(" Project 10: Multi-Accelerator Pipeline\r\n");
    xil_printf(" Board  : Arty A7-100T\r\n");
    xil_printf(" Clock  : 100 MHz -> 1 tick = 10 ns\r\n");
    xil_printf(" Chain  : Normalize->DotProduct->Argmax\r\n");
    xil_printf(" N      : %d features\r\n", N_FEATURES);
    xil_printf(" Runs   : %d\r\n", N_RUNS);
    xil_printf("================================================\r\n\r\n");

    /* ── DDR3 calibration ── */
    wait_for_ddr();

    /* ── Init DMA ── */
    XAxiDma_Config *dma_cfg = XAxiDma_LookupConfig(0);
    if(!dma_cfg){
        xil_printf("ERROR: DMA config not found!\r\n");
        return -1;
    }
    XAxiDma_CfgInitialize(&dma, dma_cfg);
    XAxiDma_Reset(&dma);
    while(!XAxiDma_ResetIsDone(&dma));
    xil_printf("DMA initialized.\r\n");

    /* ── Init Timer ── */
    timer_init();
    xil_printf("Timer initialized.\r\n");

    /* ── Configure HLS IPs ── */
    configure_hls_ips();
    xil_printf("HLS IPs configured.\r\n");

    /* ── Address map confirmation ── */
    xil_printf("\r\nAddress map:\r\n");
    xil_printf("  Normalize  : 0x%08X\r\n", (u32)NORM_BASE);
    xil_printf("  DotProduct : 0x%08X\r\n", (u32)DOT_BASE);
    xil_printf("  Argmax     : 0x%08X\r\n", (u32)ARGMAX_BASE);
    xil_printf("  DMA        : 0x%08X\r\n", (u32)DMA_BASE);
    xil_printf("  Timer      : 0x%08X\r\n", (u32)TIMER_BASE);
    xil_printf("  DDR3       : 0x%08X\r\n", (u32)MIG_BASE);
    xil_printf("\r\n");

    /* ── Fill test input data ── */
    for(int i = 0; i < N_FEATURES; i++)
        src_buf[i] = (float)i * 0.1f;

    xil_printf("Input: 0.0, 0.1, 0.2 ... ");
    print_float_2dp((float)(N_FEATURES-1) * 0.1f);
    xil_printf("\r\n\r\n");

    /* ════════════════════════════════════════════
       Profiling loop
       ════════════════════════════════════════════ */
    u32 times[N_RUNS];
    u32 sum = 0;
    u32 mn  = 0xFFFFFFFF;
    u32 mx  = 0;

    xil_printf("Running %d iterations...\r\n", N_RUNS);

    for(int r = 0; r < N_RUNS; r++)
    {
        configure_hls_ips();
        times[r] = run_pipeline();

        sum += times[r];
        if(times[r] < mn) mn = times[r];
        if(times[r] > mx) mx = times[r];

        if((r + 1) % 10 == 0)
            xil_printf("  %d/%d done\r\n", r+1, N_RUNS);
    }

    /* ════════════════════════════════════════════
       Statistics
       ════════════════════════════════════════════ */
    u32 avg = sum / N_RUNS;

    /* cycles to microseconds (100MHz clock) */
    u32 mn_i  = mn  / 100;  u32 mn_f  = mn  % 100;
    u32 avg_i = avg / 100;  u32 avg_f = avg % 100;
    u32 mx_i  = mx  / 100;  u32 mx_f  = mx  % 100;

    u32 throughput = (avg_i > 0) ? (1000000 / avg_i) : 999999;

    int decision = dst_buf[0];

    /* ════════════════════════════════════════════
       Print results
       ════════════════════════════════════════════ */
    xil_printf("\r\n");
    xil_printf("================================================\r\n");
    xil_printf(" RESULTS\r\n");
    xil_printf("================================================\r\n");
    xil_printf(" Decision        : %d\r\n", decision);
    xil_printf("\r\n");
    xil_printf(" Latency MIN     : %lu cycles  (%lu.%02lu us)\r\n",
               mn,  mn_i,  mn_f);
    xil_printf(" Latency AVG     : %lu cycles  (%lu.%02lu us)\r\n",
               avg, avg_i, avg_f);
    xil_printf(" Latency MAX     : %lu cycles  (%lu.%02lu us)\r\n",
               mx,  mx_i,  mx_f);
    xil_printf("\r\n");
    xil_printf(" Throughput      : ~%lu inf/sec\r\n", throughput);
    xil_printf("\r\n");
    xil_printf("================================================\r\n");
    xil_printf(" Per-stage breakdown (theoretical at II=1)\r\n");
    xil_printf("================================================\r\n");
    xil_printf(" Normalize       : ~%d cycles\r\n", N_FEATURES);
    xil_printf(" DotProduct      : ~%d cycles\r\n", N_FEATURES);
    xil_printf(" Argmax          : ~%d cycles\r\n", N_FEATURES);
    xil_printf(" HLS total       : ~%d cycles\r\n", N_FEATURES * 3);
    xil_printf(" DMA + overhead  : ~%lu cycles\r\n",
               (avg > (u32)(N_FEATURES*3)) ?
               avg - (u32)(N_FEATURES*3) : 0);
    xil_printf("================================================\r\n\r\n");

    /* ════════════════════════════════════════════
       Heartbeat — re-run every 2 seconds
       ════════════════════════════════════════════ */
    xil_printf("Heartbeat loop (re-runs every ~2s)...\r\n\r\n");

    int run_count = 0;
    while(1)
    {
        for(volatile int d = 0; d < 20000000; d++);

        /* Rotate input data so output changes */
        for(int i = 0; i < N_FEATURES; i++)
            src_buf[i] = (float)((i + run_count) % N_FEATURES)
                         * 0.1f;

        configure_hls_ips();
        u32 t   = run_pipeline();
        int dec = dst_buf[0];

        xil_printf("[%d] Decision=%d  %lu cycles (%lu.%02lu us)\r\n",
                   ++run_count, dec, t, t/100, t%100);
    }

    return 0;
}