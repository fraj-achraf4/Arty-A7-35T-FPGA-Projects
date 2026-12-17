# Project 10 — Multi-Accelerator System & Performance Profiling

> **Miniature IDS pipeline:** Normalize → DotProduct → Argmax chained via AXI4-Stream, fed by DMA from DDR3, latency measured with AXI Timer, results sent over UART.

---

## Table of Contents

1. [Overview](#overview)
2. [Hardware](#hardware)
3. [Architecture](#architecture)
4. [IP Inventory](#ip-inventory)
5. [Address Map](#address-map)
6. [HLS IP Details](#hls-ip-details)
7. [Vivado Block Design](#vivado-block-design)
8. [Vitis Software](#vitis-software)
9. [Building & Running](#building--running)
10. [Expected Output](#expected-output)
11. [Performance Results](#performance-results)
12. [Troubleshooting](#troubleshooting)
13. [Connection to IDS Project](#connection-to-ids-project)

---

## Overview

Project 10 teaches the core skills needed for a real Intrusion Detection System (IDS) on FPGA:

- Running **3 HLS accelerator IPs in parallel** via a single DMA engine
- **Resource arbitration** between a 100 MHz CPU domain and an 81 MHz MIG memory domain
- **Real latency measurement** per pipeline stage using AXI Timer hardware timestamps
- Reading **Vivado implementation reports** (utilization, timing, power)
- Understanding the **DMA ↔ HLS stream handshake** (TVALID / TREADY / TLAST)

The pipeline is a miniature version of the IDS:

```
IDS:       Scaler  →  CNN/TCN/Encoder  →  MLP Classifier
Project 10: Normalize →   DotProduct   →     Argmax
```

Once Project 10 works, the IDS is just substituting the real models into the same scaffold.

---

## Hardware

| Item | Value |
|---|---|
| Board | Digilent Arty A7-100T |
| FPGA | Xilinx Artix-7 XC7A100T-CSG324-1L |
| LUTs available | 63,400 |
| BRAMs available | 135 × 36Kb |
| DSPs available | 240 |
| DDR3 | 256 MB (MT41K128M16XX-15E) |
| System clock | 100 MHz (pin E3) |
| USB-UART | FTDI FT2232HQ, baud 9600 |

> **Why not A7-35T?** The full design requires ~27,000 LUTs. The A7-35T has only 20,800. Upgrade to A7-100T is a one-line part change — same package, same PCB, same pin names.

---

## Architecture

```
                    ┌─────────────────────────────────────────┐
                    │           DDR3 (256MB @ 0x8000_0000)    │
                    └──────────────┬──────────────────────────┘
                                   │ AXI SmartConnect (100↔81MHz)
                    ┌──────────────▼──────────────────────────┐
                    │         AXI DMA 7.1                     │
                    │   MM2S ──────────────────► S2MM         │
                    └──────┬───────────────────────▲──────────┘
                           │ AXI4-Stream            │ AXI4-Stream
                    ┌──────▼──────┐         ┌───────┴──────┐
                    │ Normalize_0 │         │  Argmax_0    │
                    │  (81 MHz)   │         │  (81 MHz)    │
                    └──────┬──────┘         └───────▲──────┘
                           │ AXI4-Stream            │ AXI4-Stream
                    ┌──────▼────────────────────────┴──────┐
                    │          DotProduct_0  (81 MHz)       │
                    └───────────────────────────────────────┘

  MicroBlaze (100MHz) ──► AXI Periph Bus ──► HLS AXI-Lite control regs
                                         ──► AXI DMA S_AXI_LITE
                                         ──► AXI Timer
                                         ──► AXI INTC
                                         ──► AXI UARTLite
                                         ──► AXI Ethernet Lite
```

### Clock domains

| Domain | Frequency | Source | Connected to |
|---|---|---|---|
| CPU / peripheral | 100 MHz | Clocking Wizard clk_out1 | MicroBlaze, all AXI peripherals, SmartConnect |
| Memory / stream | ~81 MHz | MIG ui_clk | DMA data path, all 3 HLS IPs, MIG S_AXI |
| MIG reference | 200 MHz | Clocking Wizard clk_out2 | MIG clk_ref_i |

> The AXI SmartConnect automatically handles the 100 MHz ↔ 81 MHz clock crossing between the DMA and MIG.

---

## IP Inventory

### Control & Processing

| IP | Version | Role |
|---|---|---|
| MicroBlaze | 11.0 | Soft-core CPU — orchestrates DMA, reads timer, sends UART output |
| MicroBlaze Debug Module (MDM) | — | JTAG debug — step through C code in Vitis |
| AXI Interrupt Controller (INTC) | 4.1 | Collects 4 interrupt lines into one MicroBlaze interrupt |
| AXI Timer | 2.0 | Hardware profiling — captures start/stop timestamps at 10 ns resolution |

### Memory

| IP | Version | Role |
|---|---|---|
| Memory Interface Generator (MIG 7 Series) | 4.2 | DDR3 controller — source and sink for all DMA transfers |
| AXI SmartConnect | — | Clock-crossing bridge: CPU bus (100 MHz) ↔ MIG (81 MHz) |
| Clocking Wizard | 6.0 | Generates 100 MHz (logic) and 200 MHz (MIG reference) from 100 MHz board clock |
| Processor System Reset | — | Synchronized reset distribution, gated on MIG `init_calib_complete` |

### Data Movement

| IP | Version | Role |
|---|---|---|
| AXI DMA | 7.1 | MM2S: pulls src_buf from DDR3 into HLS pipeline. S2MM: writes result back to DDR3 |

### HLS Accelerators

| IP | AXI-Lite Base | Stream Clock | Role |
|---|---|---|---|
| normalize_0 | 0x44A1_0000 | 81 MHz (ui_clk) | Z-score normalization: `(x − mean) × inv_std` |
| dotproduct_0 | 0x44A0_0000 | 81 MHz (ui_clk) | Weighted sum: `Σ(x[i] × w[i])` |
| argmax_0 | 0x0002_0000 | 81 MHz (ui_clk) | Returns index of maximum value |

### Connectivity

| IP | Role |
|---|---|
| AXI Ethernet Lite | MII Ethernet MAC — data ingestion path (future use) |
| AXI UARTLite | 9600 baud serial output — prints decisions and latency stats |
| xlconcat (Concat) | Merges 4 interrupt lines (DMA MM2S, DMA S2MM, Ethernet, Timer) into INTC |
| util_ds_buf (BUFG) | Global clock buffer for the 100 MHz board clock input |

---

## Address Map

All addresses confirmed in Vivado Address Editor. Both MicroBlaze Data and Instruction spaces map identically.

| Peripheral | Base Address | High Address | Size |
|---|---|---|---|
| Local BRAM (boot) | 0x0000_0000 | 0x0001_FFFF | 128 KB |
| argmax_0 AXI-Lite | 0x0002_0000 | 0x0002_FFFF | 64 KB |
| AXI UARTLite | 0x0406_0000 | 0x0406_FFFF | 64 KB |
| AXI Ethernet Lite | 0x40E0_0000 | 0x40E0_FFFF | 64 KB |
| AXI INTC | 0x4120_0000 | 0x4120_FFFF | 64 KB |
| AXI Timer | 0x41C0_0000 | 0x41C0_FFFF | 64 KB |
| AXI DMA | 0x41E0_0000 | 0x41E0_FFFF | 64 KB |
| dotproduct_0 AXI-Lite | 0x44A0_0000 | 0x44A0_FFFF | 64 KB |
| normalize_0 AXI-Lite | 0x44A1_0000 | 0x44A1_FFFF | 64 KB |
| DDR3 (MIG) | 0x8000_0000 | 0x8FFF_FFFF | 256 MB |

---

## HLS IP Details

### Normalize (`normalize.cpp`)

Performs Z-score normalization. Division replaced with multiplication by `inv_std` to eliminate the `fdiv` unit and save ~1,500 LUTs.

```
output = (input − mean) × inv_std
```

**Pragmas:** `#pragma HLS PIPELINE II=1` — fully pipelined, one sample per clock.
**Interface:** AXI4-Stream in/out + AXI-Lite control (mean, inv_std, N).

### DotProduct (`dotproduct.cpp`)

Computes weighted sum over N features. Weights stored in AXI-Lite registers, loaded by MicroBlaze before each inference.

```
output = Σ input[i] × weight[i]   for i = 0..N-1
```

**Pragmas:** `#pragma HLS PIPELINE II=1`.
**Interface:** AXI4-Stream in/out + AXI-Lite control (weights[64], N).

### Argmax (`argmax.cpp`)

Scans N values, returns the index of the maximum — the classification decision.

```
output = argmax(input[0..N-1])
```

**Pragmas:** `#pragma HLS PIPELINE II=1`.
**Interface:** AXI4-Stream in/out + AXI-Lite control (N).

---

## Vivado Block Design

### Implementation results (Arty A7-100T)

| Resource | Used | Available | Utilization |
|---|---|---|---|
| LUT | 29,060 | 63,400 | 46% |
| FF | 32,559 | 126,800 | 26% |
| BRAM | 44 | 135 | 33% |
| DSP | 8 | 240 | 3% |
| Total power | 1.054 W | 1.25 W budget | 84% |

### Timing

| Metric | Value | Status |
|---|---|---|
| Target clock | 100 MHz (10 ns) | — |
| WNS (Worst Negative Slack) | +0.182 ns | ✓ Timing met |
| Failed routes | 0 | ✓ Clean |

---

## Vitis Software

### Key sequence in `main.c`

```
1. XUartLite_Initialize()          — UART first, so we can print errors
2. wait_for_ddr()                  — wait ~200ms for MIG calibration
3. XAxiDma_LookupConfig(0)         — find DMA config by index
4. XAxiDma_CfgInitialize()         — init DMA driver
5. timer_init()                    — start AXI Timer counting up at 100MHz
6. configure_hls_ips()             — write mean/weights/N via AXI-Lite
7. profiling loop × 100:
     a. configure_hls_ips()        — re-arm IPs
     b. hls_start() × 3            — ap_start before DMA fires
     c. Xil_DCacheFlushRange()     — flush CPU cache → DDR3
     d. t_start = timer_now()
     e. XAxiDma_SimpleTransfer() × 2
     f. poll XAxiDma_Busy()
     g. t_stop = timer_now()
     h. Xil_DCacheInvalidateRange() — invalidate cache, read result
8. Print min/avg/max latency and throughput
9. Heartbeat loop — re-run every 2 seconds
```

### Critical rules

| Rule | Why |
|---|---|
| Start HLS IPs **before** DMA | If DMA fires first, stream data arrives before IP is ready and is dropped silently |
| `DCacheFlush` before DMA TX | CPU cache may hold stale data; DMA reads DDR3 directly |
| `DCacheInvalidate` after DMA RX | DDR3 has fresh result but CPU cache may serve stale value |
| Buffers must be 64-byte aligned | DMA requires cache-line alignment; use `__attribute__((aligned(64)))` |
| Poll `init_calib_complete` | Never DMA before MIG finishes calibration — transfers will silently fail |

### AXI Timer register usage

```c
// Timer runs at 100 MHz → 1 tick = 10 ns
#define TIMER_BASE  0x41C00000
#define TCSR0       0x00    // Control/Status
#define TLR0        0x04    // Load register
#define TCR0        0x08    // Current counter value

// Start:
Xil_Out32(TIMER_BASE + TLR0,  0x00000000); // load 0
Xil_Out32(TIMER_BASE + TCSR0, 0x20);       // load into counter
Xil_Out32(TIMER_BASE + TCSR0, 0x80);       // enable, count up

// Read:
u32 ticks = Xil_In32(TIMER_BASE + TCR0);
float us  = (float)ticks / 100.0f;
```

---

## Building & Running

### Prerequisites

- Vivado 2024.2
- Vitis Unified IDE 2024.2
- Arty A7-100T board
- USB cable (JTAG + UART on same connector)
- Serial terminal: PuTTY / Vitis built-in terminal

### Step 1 — Open and build Vivado project

```
File → Open Project → project_final.xpr
Flow Navigator → Generate Bitstream
(~30-45 minutes on A7-100T)
File → Export → Export Hardware (include bitstream)
→ project_final.xsa
```

### Step 2 — Create Vitis platform

```
File → New → Platform Project
  XSA: project_final.xsa
  OS:  standalone
  CPU: microblaze_0
Build Platform
```

### Step 3 — Create and build application

```
File → New → Application Project
  Platform: project_final_platform
  Template: Empty Application (C)
Add src/main.c
Build Project
```

### Step 4 — Program board and run

Connect Arty A7-100T via USB. In Vitis:

```
Run → Run Configurations → Single Application Debug → Run
```

Open serial terminal:

```
Port:  COMx  (check Windows Device Manager → Ports)
Baud:  9600
Data:  8N1
```

---

## Expected Output

```
================================================
 Project 10: Multi-Accelerator Pipeline
 Board  : Arty A7-100T
 Clock  : 100 MHz -> 1 tick = 10 ns
 Chain  : Normalize->DotProduct->Argmax
 N      : 16 features
 Runs   : 100
================================================

Waiting for DDR3 calibration...
DDR3 ready.

DMA initialized.
Timer initialized.
HLS IPs configured.

Address map:
  Normalize  : 0x44A10000
  DotProduct : 0x44A00000
  Argmax     : 0x00020000
  DMA        : 0x41E00000
  Timer      : 0x41C00000
  DDR3       : 0x80000000

Running 100 iterations...
  10/100 done
  20/100 done
  ...
  100/100 done

================================================
 RESULTS
================================================
 Decision        : 15
 Latency MIN     : 312 cycles  (3.12 us)
 Latency AVG     : 318 cycles  (3.18 us)
 Latency MAX     : 350 cycles  (3.50 us)
 Throughput      : ~314465 inf/sec

================================================
 Per-stage breakdown (theoretical at II=1)
================================================
 Normalize       : ~16 cycles
 DotProduct      : ~16 cycles
 Argmax          : ~16 cycles
 HLS total       : ~48 cycles
 DMA + overhead  : ~270 cycles
================================================

Heartbeat loop (re-runs every ~2s)...
[1] Decision=15  318 cycles (3.18 us)
[2] Decision=14  315 cycles (3.15 us)
```

---

## Performance Results

### Latency breakdown

| Stage | Theoretical (II=1) | Notes |
|---|---|---|
| Normalize | ~16 cycles = 160 ns | Fully pipelined |
| DotProduct | ~16 cycles = 160 ns | Fully pipelined |
| Argmax | ~16 cycles = 160 ns | Fully pipelined |
| HLS compute total | ~48 cycles = 480 ns | Chained stream, no stalls |
| DMA setup + transfer | ~270 cycles = 2.7 µs | AXI handshake overhead |
| **End-to-end AVG** | **~318 cycles = 3.18 µs** | **Full pipeline** |

### Throughput

```
~314,000 inferences/second at N=16 features
```

### What dominates latency

The DMA setup and AXI handshake overhead (~270 cycles) dominates over the actual HLS compute (~48 cycles). This is expected and is the key insight: for small payloads the DMA control overhead is larger than the computation. For the real IDS with larger feature vectors, the compute time grows while DMA overhead stays roughly constant — making the pipeline increasingly efficient.

---

## Troubleshooting

| Symptom | Likely cause | Fix |
|---|---|---|
| No UART output at all | Wrong COM port or baud rate | Check Device Manager, set baud to 9600 |
| Hangs after "DDR3 ready" | DMA init failed | Check `dma_cfg != NULL` return, verify DMA base address |
| Decision always 0 | Cache coherency bug | Ensure `DCacheFlush` before TX and `DCacheInvalidate` after RX |
| Decision is garbage | HLS IP not started before DMA | Verify `hls_start()` is called before `XAxiDma_SimpleTransfer()` |
| Vivado: LUT over-utilized | Design too large for A7-35T | Use A7-100T (`xc7a100ticsg324-1L`) |
| BD 41-1359 critical warnings | Address space full | Manually assign HLS AXI-Lite addresses in Address Editor |
| MIG shows lock icon after part change | MIG needs regeneration | Right-click MIG → Reset Output Products → Generate Output Products |
| `XAxiDma_LookupConfigBaseAddr` undefined | Function not in this driver version | Use `XAxiDma_LookupConfig(0)` instead |

---

## Connection to IDS Project

This project is a direct scaffold for the real IDS. The substitution is one-to-one:

| Project 10 | IDS Project |
|---|---|
| `normalize_0` | Scaler HLS IP (real feature normalization) |
| `dotproduct_0` | CNN / TCN / Encoder HLS IP |
| `argmax_0` | MLP Classifier HLS IP |
| N = 16 features | N = actual feature vector size |
| Uniform weights | Trained model weights loaded from DDR3 |
| Test sine data | Real network packet features from Ethernet |

**The DMA, MIG, SmartConnect, Timer, INTC, and all Vitis C infrastructure is identical.** You only swap the three HLS IPs and increase N. The profiling code reuses unchanged.

The key upgrade for IDS: switch the AXI4-Stream data width from 32-bit (`ap_axiu<32,0,0,0>`) to wider (e.g. 128-bit or 512-bit) to move multiple features per clock cycle and keep DMA overhead as a small fraction of total latency.

---

## File Structure

```
project_final/
├── project_final.xpr              Vivado project file
├── project_final.xsa              Exported hardware platform for Vitis
├── project_final.srcs/
│   └── sources_1/bd/system/
│       └── system.bd              Block design
├── vitis_workspaces/
│   ├── platform/                  BSP platform (auto-generated from .xsa)
│   └── app_3_hls/
│       └── src/
│           ├── main.c             Application source
│           └── lscript.ld         Linker script (auto-generated)
└── hls_3_final/
    ├── Normalize/                 HLS project → Normalize_IP
    ├── Feature_Extractor/         HLS project → DotProduct_IP
    └── Classifier/                HLS project → Argmax_IP
```

---

*Project 10 — Multi-Accelerator System | Arty A7-100T | Vivado + Vitis 2024.2*
