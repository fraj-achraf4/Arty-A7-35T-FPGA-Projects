# HLS DMA FIR Filter — Arty A7-35 (Vivado/Vitis 2024.2)

A complete FPGA accelerator project implementing a 16-tap FIR filter using Vitis HLS, connected to a MicroBlaze soft-core processor via AXI DMA for high-throughput streaming. Built for the **Digilent Arty A7-35T** board.

---

## Project Overview

This project demonstrates the full hardware/software co-design flow:

- **HLS IP**: A 16-tap FIR low-pass filter written in C++ with `hls::stream` AXI4-Stream interfaces
- **AXI DMA**: Transfers arrays of 1000 samples between DDR3 and the FIR filter at full bus speed
- **MicroBlaze**: Soft-core processor that controls the DMA, measures throughput, and prints results over UART
- **DDR3**: External memory (MIG 7-Series) used as the DMA source/destination buffer

---

## Hardware Architecture

```
CLK100MHZ ──► util_ds_buf ──► clk_wiz_0 ──► 100 MHz ──► MicroBlaze
                                        └──► 200 MHz ──► MIG clk_ref_i
                                                         MIG ui_clk (81 MHz) ──► AXI DMA
                                                                              └──► FIR Filter

MicroBlaze (100 MHz)
    │
    ├── M_AXI_DP ──► AXI SmartConnect ──► MIG DDR3 (S_AXI)
    ├── S_AXI_LITE ◄── AXI DMA control registers
    ├── S_AXI ◄── AXI Timer
    └── S_AXI ◄── AXI UartLite ──► USB UART

AXI DMA (81 MHz)
    ├── M_AXI_MM2S ──► AXI SmartConnect ──► MIG DDR3  (read TX data)
    ├── M_AXI_S2MM ──► AXI SmartConnect ──► MIG DDR3  (write RX data)
    ├── M_AXIS_MM2S ──► FIR Filter in_stream
    └── S_AXIS_S2MM ◄── FIR Filter out_stream
```

---

## Block Diagram Components

| IP Block | Version | Role |
|---|---|---|
| MicroBlaze | 11.0 | Soft-core processor (100 MHz, 8KB cache, 64KB local memory) |
| MIG 7-Series | 4.2 | DDR3 memory controller (256 MB @ 81 MHz ui_clk) |
| AXI DMA | 7.1 | Simple mode, no Scatter-Gather |
| FIR Filter (HLS) | 1.0 | 16-tap low-pass filter, AXI4-Stream I/O |
| AXI SmartConnect | — | AXI interconnect/clock-crossing |
| AXI Timer | 2.0 | 32-bit performance counter |
| AXI UartLite | 2.0 | USB UART @ 115200 baud |
| Clocking Wizard | 6.0 | 100 MHz + 200 MHz from 100 MHz input |
| Processor System Reset | — | Two reset domains (100 MHz, 81 MHz) |

---

## Repository Structure

```
projet_hls_dma/
│
├── fir_filter/                  # Vitis HLS project
│   └── fir_filtre/hls/
│       ├── fir.h                # Type definitions, function prototype
│       ├── fir.cpp              # FIR filter implementation
│       ├── fir_tb.cpp           # C simulation testbench
│       └── impl/ip/             # Exported IP for Vivado
│
├── hls_dma/                     # Vivado project
│   ├── hls_dma.xpr              # Vivado project file
│   ├── hls_dma.srcs/
│   │   └── sources_1/bd/design_1/   # Block design
│   ├── hls_dma.runs/            # Synthesis/implementation runs
│   └── hls_dma.gen/             # Generated sources + HWH file
│
└── vitis_workspace/             # Vitis 2024.2 workspace
    ├── platform/                # Hardware platform (from XSA)
    └── dma_hls_app/
        └── src/main.c           # MicroBlaze application
```

---

## FIR Filter Design

### Coefficients (16-tap low-pass)

```
h = [0.01, 0.02, 0.04, 0.08, 0.10, 0.12, 0.13, 0.13,
     0.13, 0.13, 0.12, 0.10, 0.08, 0.04, 0.02, 0.01]
```

### Fixed-Point Types

| Type | Definition | Range |
|---|---|---|
| `data_t` | `ap_fixed<16, 6>` | ±32, 10 fractional bits |
| `coef_t` | `ap_fixed<16, 6>` | ±32, 10 fractional bits |
| `acc_t` | `ap_fixed<32, 12>` | ±2048, 20 fractional bits |

### HLS Pragmas Used

```cpp
#pragma HLS INTERFACE axis port=in_stream
#pragma HLS INTERFACE axis port=out_stream
#pragma HLS INTERFACE ap_ctrl_none port=return   // fully data-driven
#pragma HLS ARRAY_PARTITION variable=shift_reg complete
#pragma HLS ARRAY_PARTITION variable=c complete
#pragma HLS UNROLL                               // parallel MAC
```

### Key Design Decisions

- `ap_ctrl_none`: No AXI-Lite control port — the filter runs purely on stream data
- Separate shift and MAC loops to avoid write-after-read race conditions under full unrolling
- `out_pkt.data = acc.range(31, 0)` — preserves all fractional bits (no precision loss)
- TLAST passthrough ensures DMA S2MM transaction closes correctly

---

## Software Design (MicroBlaze)

### Cache Coherency — Critical Concept

MicroBlaze has an 8KB data cache. Without proper cache management, DMA transfers read/write stale data:

```
BEFORE DMA TX:  Xil_DCacheFlushRange(TxBuffer)     // CPU → DDR3
BEFORE DMA TX:  Xil_DCacheFlushRange(RxBuffer)     // clear stale RX cache
AFTER  DMA RX:  Xil_DCacheInvalidateRange(RxBuffer) // DDR3 → CPU
```

### DMA Transfer Order — Critical

S2MM (receive) **must** be armed before MM2S (transmit):

```c
// CORRECT — arm receiver first
XAxiDma_SimpleTransfer(&AxiDma, RxBuffer, size, XAXIDMA_DEVICE_TO_DMA);   // RX
XAxiDma_SimpleTransfer(&AxiDma, TxBuffer, size, XAXIDMA_DMA_TO_DEVICE);   // TX

// WRONG — MM2S first causes S2MM to miss data → DMA hangs
```

### Address Map (from TCL build log)

| Peripheral | Base Address | Size |
|---|---|---|
| DDR3 (MIG) | `0x8000_0000` | 256 MB |
| AXI DMA | `0x41E0_0000` | 64 KB |
| AXI Timer | `0x41C0_0000` | 64 KB |
| AXI UartLite | `0x0406_0000` | 64 KB |

---

## Build Instructions

### Phase 1: Vitis HLS — Synthesize FIR Filter

1. Open **Vitis HLS 2024.2**
2. Create new component: top function `fir_filter`, clock 10 ns (100 MHz), part `xc7a35ticsg324-1L`
3. Add `fir.h` and `fir.cpp`
4. Run **C Simulation** — verify impulse response matches coefficients
5. Run **C Synthesis**
6. **Export RTL** → Package IP

### Phase 2: Vivado — Build Block Design

1. Open **Vivado 2024.2**, create project for `xc7a35ticsg324-1L`
2. Set board to `digilentinc.com:arty-a7-35:part0:1.1`
3. Add IP repository: path to exported HLS IP (`impl/ip`)
4. Import constraints: `Arty-A7-100-Master.xdc`
5. Build block design (or use the provided TCL script)
6. Generate Bitstream

### Phase 3: Vitis IDE — MicroBlaze Application

1. Open **Vitis 2024.2**, create workspace
2. **File → New → Platform** from XSA file
3. **File → New → Application** → Empty Application (C)
4. Replace `main.c` with the provided source
5. **Build** → **Run As → Launch Hardware**

---

## Expected Serial Output

Connect at **115200 baud** via USB UART:

```
--- Starting DMA + FIR Filter Test ---
DMA OK
Timer OK
Waiting for MIG calibration...
Ready!
Starting transfer of 1000 samples...
Done! Cycles: ~12000 | Time: ~148 us

Sample Verification:
[0]   In: 1024  Out: ~10       (filter ramping up — expected)
[8]   In: 1024  Out: ~1024     (filter settled at +1.0)
[499] In: 1024  Out: ~1024     (steady state)
[500] In:-1024  Out: ~0        (transition — expected)
[999] In:-1024  Out: ~-1024    (settled at -1.0)
```

The ramp-up at samples 0–15 is expected — the FIR filter fills its 16-tap delay line.

---

## Troubleshooting

| Symptom | Likely Cause | Fix |
|---|---|---|
| No UART output | Wrong COM port / baud rate | Try 115200 baud; check Device Manager |
| Hangs after "DMA OK" | MIG not calibrated | Add 2-second delay before DMA start |
| `Out: 0` for all samples | Cache not flushed/invalidated | Verify `Xil_DCacheFlushRange` calls |
| Wrong filter output | Shift register race condition | Ensure shift and MAC are in separate loops |
| Build error: `XPAR_*_DEVICE_ID` | SDT mode renames defines | Use `XPAR_XAXIDMA_0_BASEADDR` etc. |
| `platform.h` not found | Old template — removed in 2024.2 | Remove `#include "platform.h"` and `init_platform()` |

---

## Key Concepts Learned

- **AXI4-Stream vs AXI-Lite**: Stream for high-throughput data paths; Lite for control registers
- **DMA throughput**: 1000 × 32-bit samples processed in ~148 µs at 81 MHz ≈ **6.75 Msamples/sec**
- **Cache coherency**: The most common bug in MicroBlaze DMA designs
- **ap_ctrl_none**: Makes HLS IP fully data-driven — no software start/stop needed
- **TLAST**: Required by AXI DMA to close S2MM transactions — must be set on last sample
- **SDT flow**: Vitis 2024.2 uses System Device Tree — `XPAR_*_DEVICE_ID` replaced by `XPAR_*_BASEADDR`

---

## Tools & Versions

| Tool | Version |
|---|---|
| Vivado | 2024.2 |
| Vitis HLS | 2024.2 |
| Vitis IDE | 2024.2 |
| Board | Digilent Arty A7-35T |
| FPGA Part | xc7a35ticsg324-1L |
| MicroBlaze | v11.0 |
| mb-gcc | 13.3.0 |

---

## License

MIT License — free to use for educational and research purposes.
