# Project 9 — FreeRTOS + AXI DMA + HLS FIR Accelerator Pipeline

A real-time signal processing pipeline running on the **Digilent Arty A7-35T** FPGA board. Three FreeRTOS tasks cooperate via binary semaphores to generate data, trigger a hardware FIR filter through AXI DMA, and analyze the results — all coordinated by hardware interrupts rather than polling.

---

## What This Project Demonstrates

- **FreeRTOS on MicroBlaze**: task creation, binary semaphores, priority-based preemption
- **Interrupt-driven DMA**: ISRs give semaphores to sleeping tasks — CPU never busy-waits
- **Hardware/software pipeline**: Task A → DDR3 → DMA → HLS FIR → DDR3 → Task C
- **Cache coherency with DMA**: flush before TX, invalidate after RX
- **AXI Interrupt Controller**: connecting DMA interrupts through xlconcat to MicroBlaze

This architecture is structurally identical to a CNN/MLP inference pipeline — replacing the FIR filter with a neural network accelerator is straightforward once this works.

---

## System Architecture

```
                    ┌─────────────────────────────────────────┐
                    │           FreeRTOS Scheduler             │
                    │                                          │
                    │  Task A (P1)    Task B (P2)   Task C (P1)│
                    │  GenerateData   RunAccel       Analyze   │
                    │      │              │              │      │
                    │      │ data_ready   │ analysis     │      │
                    │      └────────────►│ _ready       │      │
                    │                   └─────────────►│      │
                    └─────────────────────────────────────────┘
                                        │
                              ┌─────────▼──────────┐
                              │    AXI DMA (81MHz)  │
                              │  MM2S ◄── DDR3 TX   │
                              │  S2MM ──► DDR3 RX   │
                              └────────┬───────────┘
                                       │ AXI4-Stream
                              ┌────────▼───────────┐
                              │  HLS FIR Filter     │
                              │  16-tap, ap_fixed   │
                              │  ap_ctrl_none       │
                              └────────────────────┘
                                       │
                              ┌────────▼───────────┐
                              │  AXI Interrupt Ctrl │
                              │  mm2s_intr (ID=1)   │
                              │  s2mm_intr (ID=2)   │
                              └────────┬───────────┘
                                       │ XIL_EXCEPTION_ID_INT
                              ┌────────▼───────────┐
                              │     MicroBlaze      │
                              │     ISR wakes       │
                              │     sleeping tasks  │
                              └────────────────────┘
```

---

## Hardware Block Design (Vivado)

Built on top of Project 8's block design with these additions:

| Added Block | Purpose |
|---|---|
| `axi_intc` | AXI Interrupt Controller — collects interrupt lines |
| `xlconcat` (3 inputs) | Concatenates timer + DMA mm2s + DMA s2mm interrupts |

### Interrupt Wiring (from `xparameters.h`)

| xlconcat Port | Source | Vector ID |
|---|---|---|
| `In0` | `axi_timer_0/interrupt` | 0 |
| `In1` | `axi_dma_0/mm2s_introut` | 1 |
| `In2` | `axi_dma_0/s2mm_introut` | 2 |

### Full Component List

| IP Block | Version | Clock | Role |
|---|---|---|---|
| MicroBlaze | 11.0 | 100 MHz | Soft-core processor |
| MIG 7-Series | 4.2 | 81 MHz ui_clk | DDR3 memory controller |
| AXI DMA | 7.1 | 81 MHz | Simple mode, no SG |
| FIR Filter (HLS) | 1.0 | 81 MHz | 16-tap streaming filter |
| AXI SmartConnect | — | — | AXI interconnect/CDC |
| AXI Interrupt Controller | 4.1 | 100 MHz | 3-input interrupt aggregator |
| xlconcat | — | — | Wire bundler for INTC |
| AXI Timer | 2.0 | 100 MHz | Performance measurement |
| AXI UartLite | 2.0 | 100 MHz | USB UART @ 9600 baud |
| Clocking Wizard | 6.0 | — | 100 MHz + 200 MHz outputs |

---

## Address Map

| Peripheral | Base Address | Size |
|---|---|---|
| DDR3 (MIG) | `0x8000_0000` | 256 MB |
| AXI DMA | `0x41E0_0000` | 64 KB |
| AXI Timer | `0x41C0_0000` | 64 KB |
| AXI INTC | `0x4120_0000` | 64 KB |
| AXI UartLite | `0x0406_0000` | 64 KB |

---

## FreeRTOS Task Design

### Task A — `Task_GenerateData` (Priority 1)

Runs every 2 seconds. Fills `TxBuffer` with a 1000-sample square wave and clears `RxBuffer`. Flushes CPU cache to DDR3, then gives `data_ready_sem` to wake Task B.

```
Square wave: +1024 for samples 0–9, -1024 for samples 10–19, repeating
1024 = 1.0 in ap_fixed<16,6> format
```

### Task B — `Task_RunAccelerator` (Priority 2)

Waits on `data_ready_sem`. Arms the DMA S2MM channel first (receiver), then MM2S (transmitter). Goes to sleep — no polling. Hardware interrupts from the DMA completion signals wake it via `dma_tx_sem` and `dma_rx_sem`. Invalidates the RX cache region, then gives `analysis_ready_sem`.

**Why Priority 2?** Task B must preempt Task A and C immediately when a semaphore fires, minimizing DMA latency.

### Task C — `Task_AnalyzeResults` (Priority 1)

Waits on `analysis_ready_sem`. Computes signal power, peak positive and negative values, and prints selected samples over UART.

### Semaphore Flow

```
[ISR: TxIntrHandler] ──xSemaphoreGiveFromISR──► dma_tx_sem
[ISR: RxIntrHandler] ──xSemaphoreGiveFromISR──► dma_rx_sem

Task A ──give──► data_ready_sem    ──► wakes Task B
Task B ──take──► dma_tx_sem + dma_rx_sem  (sleeps until both ISRs fire)
Task B ──give──► analysis_ready_sem ──► wakes Task C
```

---

## Cache Coherency — Critical Rules

MicroBlaze has an 8KB data cache. DMA bypasses the cache and reads/writes DDR3 directly. Without proper management, DMA reads stale cache data or the CPU reads stale cache instead of fresh DMA results.

```c
// BEFORE starting DMA TX:
Xil_DCacheFlushRange((UINTPTR)TxBuffer, BYTES_TO_TRANSFER);   // cache → DDR3
Xil_DCacheFlushRange((UINTPTR)RxBuffer, BYTES_TO_TRANSFER);   // clear stale RX

// AFTER DMA RX completes (after semaphore received):
Xil_DCacheInvalidateRange((UINTPTR)RxBuffer, BYTES_TO_TRANSFER); // DDR3 → CPU
```

---

## DMA Transfer Order — Critical Rule

**S2MM (receive) must be armed before MM2S (transmit).**

```c
// CORRECT
XAxiDma_SimpleTransfer(&AxiDma, RxBuffer, size, XAXIDMA_DEVICE_TO_DMA);  // RX first
XAxiDma_SimpleTransfer(&AxiDma, TxBuffer, size, XAXIDMA_DMA_TO_DEVICE);  // TX second

// WRONG — TX first causes filter output to have nowhere to go → DMA hangs forever
```

---

## Interrupt Setup

```c
// Connect ISRs to INTC using vector IDs from xparameters.h
XIntc_Connect(&Intc, XPAR_FABRIC_AXI_DMA_0_INTR,   TxIntrHandler, &AxiDma); // ID=1
XIntc_Connect(&Intc, XPAR_FABRIC_AXI_DMA_0_INTR_1, RxIntrHandler, &AxiDma); // ID=2

// Hook INTC into MicroBlaze exception system
Xil_ExceptionRegisterHandler(XIL_EXCEPTION_ID_INT,
                              XIntc_InterruptHandler, &Intc);
Xil_ExceptionEnable();

// Enable interrupt outputs on DMA hardware itself
XAxiDma_IntrEnable(&AxiDma, XAXIDMA_IRQ_IOC_MASK, XAXIDMA_DMA_TO_DEVICE);
XAxiDma_IntrEnable(&AxiDma, XAXIDMA_IRQ_IOC_MASK, XAXIDMA_DEVICE_TO_DMA);
```

---

## Repository Structure

```
projet_rtos_hls_dma/
│
├── hls_dma/                        # Vivado project (reused from Project 8 + INTC)
│   ├── hls_dma.xpr
│   └── hls_dma.srcs/sources_1/bd/design_1/
│
└── vitis_workspace/
    ├── platform/                   # FreeRTOS platform (from XSA)
    │   └── microblaze_0/
    │       └── freertos_microblaze_0/
    └── app_rtos_hls_dma/
        └── src/
            └── main.c              # FreeRTOS application
```

---

## Build Instructions

### Phase 1: Vivado — Add Interrupt Controller

Starting from Project 8's block design:

1. Add `AXI Interrupt Controller` IP → run Connection Automation
2. Add `xlconcat` → set Number of Ports to **3**
3. Connect wires:
   - `axi_timer_0/interrupt` → `xlconcat/In0`
   - `axi_dma_0/mm2s_introut` → `xlconcat/In1`
   - `axi_dma_0/s2mm_introut` → `xlconcat/In2`
   - `xlconcat/dout` → `axi_intc/intr`
   - `axi_intc/interrupt` → `microblaze_0/INTERRUPT`
4. Generate Bitstream
5. Export Hardware → include bitstream → save `.xsa`

### Phase 2: Vitis — FreeRTOS Platform

1. **File → New Component → Platform**
2. Select XSA file
3. **Operating System**: change `standalone` → `freertos10_xilinx`
4. Build Platform

> **Note for Windows users**: If platform build fails with `No such file or directory` on `portmicroblaze.c`, the Windows 260-char path limit is exceeded. Enable long paths:
> ```powershell
> # Run as Administrator
> New-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Control\FileSystem" `
>   -Name "LongPathsEnabled" -Value 1 -PropertyType DWORD -Force
> ```
> Then restart and move workspace to a short path like `C:\rtos\`.

### Phase 3: Vitis — Application

1. **File → New Component → Application**
2. Select FreeRTOS platform
3. Template: **Empty Application (C)**
4. Replace `main.c` with provided source
5. **Build** → **Run As → Launch Hardware**

---

## Expected Serial Output (115200 baud)

```
=== FreeRTOS + DMA + HLS FIR Pipeline ===
DMA OK
Hardware setup complete.
Starting scheduler...

[Task A] Generating square wave...
[Task B] Triggering DMA...
[Task B] Done. Invalidating cache...
[Task C] Power=1048576000 Max=1024 Min=-1024
[Task C] [0]=10 [8]=1024 [499]=1024 [500]=0 [999]=-1024

[Task A] Generating square wave...
...  (repeats every 2 seconds)
```

Sample `[0]` ≈ 10 is expected — the FIR filter's 16-tap delay line is filling up. By sample `[8]` the filter has settled to the correct value.

---

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| Platform build fails (`portmicroblaze.c`) | Windows MAX_PATH exceeded | Enable long paths + shorten project path |
| Hangs after "Triggering DMA" | DMA interrupt never fires | Check xlconcat wiring in Vivado block design |
| Hangs after "Triggering DMA" | MIG not calibrated | Add 2s delay before first DMA transfer |
| `[Task B] Done` prints but `[Task C]` never prints | `analysis_ready_sem` not given | Check cache invalidate and semaphore give in Task B |
| `Out: 0` for all samples | Cache not invalidated after RX | Verify `Xil_DCacheInvalidateRange` called after both semaphores taken |
| Build error: `XPAR_XINTC_0_AXIDMA_0_*_VEC_ID` undeclared | Wrong define name | Use `XPAR_FABRIC_AXI_DMA_0_INTR` and `XPAR_FABRIC_AXI_DMA_0_INTR_1` |
| Scheduler returns immediately | FreeRTOS heap too small | Increase `configTOTAL_HEAP_SIZE` in `FreeRTOSConfig.h` |

---

## Key Concepts Learned

**FreeRTOS semaphores as hardware signals**: `xSemaphoreGiveFromISR` in an ISR is the correct way to wake a sleeping task — never call blocking functions from an ISR.

**Interrupt-driven vs polling**: Task B sleeps while the FPGA processes 1000 samples. The CPU is free to run other tasks. With polling (`while (XAxiDma_Busy(...)) {}`), the CPU is locked out for the entire transfer duration.

**portYIELD_FROM_ISR**: After giving a semaphore from an ISR, this macro triggers an immediate context switch if the woken task has higher priority than the interrupted task — essential for real-time response.

**Cache alignment**: DMA buffers must be 32-byte aligned to prevent partial cache-line corruption on flush/invalidate operations.

---

## Tools & Versions

| Tool | Version |
|---|---|
| Vivado | 2024.2 |
| Vitis IDE | 2024.2 |
| FreeRTOS | freertos10_xilinx (Xilinx port) |
| Board | Digilent Arty A7-35T |
| FPGA Part | xc7a35ticsg324-1L |
| MicroBlaze | v11.0 |
| mb-gcc | 13.3.0 |

---

## License

MIT License — free to use for educational and research purposes.
