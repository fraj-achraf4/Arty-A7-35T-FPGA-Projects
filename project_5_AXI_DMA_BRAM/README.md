# DMA BRAM Test — Vivado/Vitis Project

A bare-metal MicroBlaze application that validates **AXI DMA** transfers to and from an **AXI BRAM Controller** on a Xilinx Artix-7 FPGA, built with Vitis Unified IDE 2024.2.

---

## Hardware Platform

| Parameter | Value |
|---|---|
| FPGA Part | `xc7a35ticsg324-1L` (Artix-7) |
| Processor | MicroBlaze v11.0 @ **100 MHz** |
| Input Clock | 100 MHz (differential) |
| DMA Clock | **~81.25 MHz** (MIG UI clock) |
| DDR3 | MIG 7-Series v4.2 — 256 MB @ `0x8000_0000` |
| AXI DMA | v7.1 — Simple mode (no Scatter-Gather), 32-bit, burst size 16 |
| AXI BRAM Controller | v4.1 — 8 KB @ `0xC000_0000–0xC000_1FFF` |
| LMB BRAM (program) | 16 KB @ `0x0000_0000` |
| UART Lite | v2.0 @ `0x4060_0000` |
| AXI Interrupt Controller | v4.1 @ `0x4120_0000` |

### Memory Map

| Region | Base Address | Size | Purpose |
|---|---|---|---|
| LMB BRAM | `0x0000_0000` | 16 KB | MicroBlaze program (text/data/bss/stack) |
| DDR3 | `0x8000_0000` | 256 MB | DMA source/destination buffers |
| AXI BRAM | `0xC000_0000` | 8 KB | Target memory for DMA test |
| AXI DMA | `0x41E0_0000` | 64 KB | DMA register space |
| UART Lite | `0x4060_0000` | 64 KB | Serial console |

---

## Software Application

**File:** `dma_bram_test/src/main.c`  
**Toolchain:** Vitis 2024.2, `mb-gcc` 13.3.0, SDT flow (`-DSDT`)

### What the test does

The application runs three sequential checks, printing a checksum result for each:

**1. BRAM write/read (CPU-direct)**  
MicroBlaze fills 256 × `u32` words with the pattern `i * 0x1234 + 0xABCD`, writes them word-by-word to the AXI BRAM via `Xil_Out32`, then reads them back and compares checksums.

**2. AXI DMA transfer (MM2S + S2MM)**  
The same source array is transferred from DDR3 to the AXI BRAM (MM2S), while the S2MM channel simultaneously fills a destination array in DDR3. D-cache is flushed/invalidated around the transfer. Completion is polled (no interrupts).

**3. Destination checksum verification**  
The destination array is summed and compared against the known source checksum. A matching checksum confirms end-to-end DMA integrity.

### Key defines

```c
#define DMA_BASE   XPAR_XAXIDMA_0_BASEADDR      // 0x41E00000
#define BRAM_BASE  XPAR_AXI_BRAM_CTRL_0_BASEADDR // 0xC0000000
#define N          256                            // words (1 KB per array)
#define BYTES      (N * sizeof(u32))             // 1024 bytes
```

### Expected serial output (115200 8N1)

```
=== DMA BRAM Test ===
Source checksum: 0x________
BRAM checksum:   0x________ PASS
DMA dst checksum:0x________ PASS
```

---

## Repository Structure

```
project_2_dma2/
├── project_2_dma2.xpr          # Vivado project file
├── system_wrapper.xsa          # Exported hardware (bitstream + HWH)
└── vitis_workspace/
    ├── platform/               # Generated BSP / standalone platform
    └── dma_bram_test/
        └── src/
            ├── main.c          # Application source
            └── lscript.ld      # Linker script
```

---

## Build & Run

### Prerequisites

- Vivado 2024.2 and Vitis 2024.2 installed
- Artix-7 board connected via JTAG
- Serial terminal at **115200 8N1** on the board's UART port

### Steps

**1. Open the Vivado project** (to regenerate the bitstream if needed)
```
Vivado → Open Project → project_2_dma2.xpr
```

**2. Open the Vitis workspace**
```
Vitis → Open Workspace → vitis_workspace/
```

**3. Build**

In the FLOW panel, select the `dma_bram_test` component and click **Build**.  
Or from the terminal:
```bash
cd vitis_workspace/dma_bram_test/build
ninja
```

**4. Program and run**

Click **Run** in the FLOW panel. Vitis will program the bitstream and elf in one step.

---

## Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `XPAR_AXIDMA_0_DEVICE_ID` undeclared | Old non-SDT macro | Use `XPAR_XAXIDMA_0_BASEADDR` and pass it to `XAxiDma_LookupConfig()` |
| `XPAR_AXI_BRAM_CTRL_0_S_AXI_BASEADDR` undeclared | Wrong SDT macro name | Use `XPAR_AXI_BRAM_CTRL_0_BASEADDR` |
| `.bss` overflows `lmb_bram_0` | Arrays too large for 16 KB LMB | Keep `N ≤ 256`; for larger buffers, place arrays in DDR3 via a custom linker section |
| DMA dst checksum FAIL | Cache coherency issue | Ensure `Xil_DCacheFlushRange` (src) and `Xil_DCacheInvalidateRange` (dst) are called before the transfer |
| Hangs in poll loop | DMA not started or misconfigured | Verify S2MM is armed **before** MM2S is kicked; check that `XAxiDma_CfgInitialize` returned `XST_SUCCESS` |

---

## IP Core Versions

| IP | Version |
|---|---|
| microblaze | v11.0 |
| axi_dma | v7.1 |
| axi_bram_ctrl | v4.1 |
| blk_mem_gen | v8.4 |
| mig_7series | v4.2 |
| axi_uartlite | v2.0 |
| axi_intc | v4.1 |
| clk_wiz | v6.0 |
| proc_sys_reset | v5.0 |
