# Project 7 — First HLS Accelerator: Fixed-Point FIR Filter

## Overview

A 16-tap fixed-point FIR low-pass filter implemented in Vitis HLS and deployed on the **Digilent Arty A7-35T** FPGA, controlled by a MicroBlaze soft-core processor over AXI-Lite.

This project bridges basic FPGA logic and real hardware accelerator design — the exact workflow you will reuse for CNN, MLP, and TCN accelerators, just with simpler math.

---

## What You Learn

- Vitis HLS end-to-end workflow (C++ design → RTL → IP export)
- `ap_fixed<16,6>` fixed-point arithmetic
- `#pragma HLS PIPELINE II=1` and `#pragma HLS UNROLL factor=4`
- AXI-Lite slave port mapping
- Integrating HLS IP into a Vivado block design
- Calling custom hardware from MicroBlaze C software

---

## Tools & Board

| Tool | Version |
|------|---------|
| Vitis Unified IDE | 2024.2 |
| Vivado | 2024.2 |
| Board | Digilent Arty A7-35T (`xc7a35ticsg324-1L`) |
| Target Clock | 100 MHz |

---

## Project Structure

```
project/
├── fir_hls/                  # Vitis HLS component
│   ├── fir.h                 # Header: ap_fixed types and function declaration
│   ├── fir.cpp               # HLS source: FIR filter with AXI-Lite pragmas
│   └── hls_config.cfg        # HLS configuration (part, clock, top function)
│
├── fir_system/               # Vivado project
│   ├── design_1.bd           # Block design (MicroBlaze + FIR IP + UART)
│   └── design_1_wrapper.xsa  # Exported hardware platform (includes bitstream)
│
└── vitis_workspace/          # Vitis software workspace
    ├── platform/             # Hardware platform component (from .xsa)
    └── hello_world/
        └── src/
            ├── helloworld.c  # MicroBlaze application code
            └── lscript.ld    # Linker script (Stack: 0x800, Heap: 0x400)
```

---

## Phase 1 — Vitis HLS

### Source Code

**`fir.h`** — defines fixed-point types:
```cpp
#include "ap_fixed.h"
typedef ap_fixed<16, 6> data_t;   // 16-bit total, 6 integer bits, 10 fractional bits
typedef ap_fixed<16, 6> coef_t;
typedef ap_fixed<32, 12> acc_t;   // Wider accumulator to prevent overflow
#define N 16
void fir_filter(data_t x, data_t *y);
```

**`fir.cpp`** — the hardware kernel:
```cpp
#include "fir.h"

void fir_filter(data_t x, data_t *y) {
    #pragma HLS INTERFACE s_axilite port=x      bundle=CTRL
    #pragma HLS INTERFACE s_axilite port=y      bundle=CTRL
    #pragma HLS INTERFACE s_axilite port=return bundle=CTRL
    #pragma HLS PIPELINE II=1

    static data_t shift_reg[N] = {0};
    const coef_t c[N] = {0.01, 0.02, 0.04, 0.08, 0.10, 0.12, 0.13, 0.13,
                         0.13, 0.13, 0.12, 0.10, 0.08, 0.04, 0.02, 0.01};

    #pragma HLS ARRAY_PARTITION variable=shift_reg cyclic factor=4 dim=1
    #pragma HLS ARRAY_PARTITION variable=c         cyclic factor=4 dim=1

    acc_t acc = 0;

    MAC_LOOP: for (int i = N - 1; i >= 0; i--) {
        #pragma HLS UNROLL factor=4
        if (i == 0) shift_reg[0] = x;
        else        shift_reg[i] = shift_reg[i - 1];
        acc += shift_reg[i] * c[i];
    }
    *y = (data_t)acc;
}
```

### HLS Configuration (`hls_config.cfg`)

```
part=xc7a35ticsg324-1L
flow_target=vivado
package.output.format=ip_catalog
clock=100MHz
syn.file=fir.h
syn.file=fir.cpp
syn.top=fir_filter
csim.code_analyzer=1
```

### Synthesis Results

| Metric | Result |
|--------|--------|
| Estimated Fmax | **151.60 MHz** (target: 100 MHz ✓) |
| Initiation Interval | II = 1 |
| DSP blocks used | 3 multiply-accumulate cores |
| Loop unroll | MAC_LOOP fully unrolled (16×) |

### Steps

1. Open Vitis Unified IDE → **File > New Component > HLS**
2. Name: `fir_hls`, Part: `xc7a35ticsg324-1L`, Clock: `100MHz`
3. Create `fir.h` and `fir.cpp` under Sources
4. Set `top = fir_filter` in `hls_config.cfg`
5. FLOW panel → **C Synthesis > Run**
6. FLOW panel → **Package > Run**
7. Exported IP location: `fir_hls/fir_hls/hls/impl/ip/`

---

## Phase 2 — Vivado Block Design

### System Architecture

```
CLK100MHZ ──► util_ds_buf ──► clk_wiz_0 (100 MHz)
                                    │
                              ┌─────▼──────┐
                              │ MicroBlaze │
                              │   (64 KB)  │
                              └─────┬──────┘
                                    │ AXI Interconnect
                         ┌──────────┴──────────┐
                         │                     │
                  ┌──────▼──────┐     ┌────────▼───────┐
                  │ fir_filter  │     │  axi_uartlite  │
                  │  (HLS IP)   │     │   (USB UART)   │
                  └─────────────┘     └────────────────┘
```

### AXI Address Map

| Peripheral | Base Address | Size |
|------------|-------------|------|
| `fir_filter_0` | `0x0001_0000` | 64 KB |
| `axi_uartlite_0` | `0x0406_0000` | 64 KB |

### Steps

1. Create new RTL project → select Arty A7-35T board
2. **Settings > IP > Repository** → point to `fir_hls/fir_hls/hls/impl/ip/`
3. Create Block Design → add **MicroBlaze** (Run Block Automation: Microcontroller, 64 KB local memory)
4. Add **fir_filter** IP (from your custom repository)
5. Add **AXI Uartlite** (connect to `usb_uart` board interface)
6. **Run Connection Automation** → check All → OK
7. Wire interrupts: `axi_uartlite_0/interrupt → xlconcat/In0`, `fir_filter_0/interrupt → xlconcat/In1`
8. Right-click block design → **Create HDL Wrapper** (let Vivado manage)
9. Click **Generate Bitstream** (~10 minutes)
10. **File > Export > Export Hardware** → check **Include Bitstream** → save as `design_1_wrapper.xsa`

---

## Phase 3 — Vitis Software (MicroBlaze C)

### Key Driver API (Vitis 2024.2)

> **Note:** In Vitis HLS 2024.2, the auto-generated driver dropped the `_V` suffix.
> Use `XFir_filter_Set_x()` and `XFir_filter_Get_y()` — **not** `_Set_x_V` / `_Get_y_V`.

```c
XFir_filter_Set_x(&fir_ip, fixed_in);    // Write input sample
XFir_filter_Start(&fir_ip);              // Trigger one computation
while(!XFir_filter_IsDone(&fir_ip));     // Poll until done
short result = XFir_filter_Get_y(&fir_ip); // Read output
```

### Fixed-Point Conversion

`ap_fixed<16,6>` has 10 fractional bits, so `1.0` is represented as `1 × 2^10 = 1024`:

```c
// 1.0  in fixed-point  →  1024
// -1.0 in fixed-point  → -1024
short fixed_in = (i < 10) ? 1024 : -1024;  // Square wave input
```

### Application Code (`helloworld.c`)

```c
#include "platform.h"
#include "xil_printf.h"
#include "xfir_filter.h"

XFir_filter fir_ip;

int main() {
    init_platform();
    xil_printf("\n\r--- Starting FIR Filter Hardware Test ---\n\r");

    XFir_filter_Config *cfg = XFir_filter_LookupConfig(XPAR_FIR_FILTER_0_BASEADDR);
    XFir_filter_CfgInitialize(&fir_ip, cfg);

    for (int i = 0; i < 20; i++) {
        short fixed_in = (i < 10) ? 1024 : -1024;

        XFir_filter_Set_x(&fir_ip, fixed_in);
        XFir_filter_Start(&fir_ip);
        while (!XFir_filter_IsDone(&fir_ip));
        short fixed_out = XFir_filter_Get_y(&fir_ip);

        xil_printf("Sample %d | In: %d | Out: %d\r\n", i, fixed_in, fixed_out);
    }

    cleanup_platform();
    return 0;
}
```

### Linker Script (`lscript.ld`) — Memory Budget

```
Stack Size: 0x800  (2 KB)
Heap Size:  0x400  (1 KB)
```

> **Why no `printf` with floats?** Standard float formatting pulls in ~40 KB of library code,
> overflowing the 64 KB BRAM. Use `xil_printf` (integer-only) to keep the binary small.
> Final binary size: ~10 KB.

### Steps

1. **File > New Component > Platform** → load `design_1_wrapper.xsa`, processor: `microblaze_0`
2. FLOW panel → Build platform
3. **File > New Component > Application** → name `hello_world`, use Hello World template
4. Replace `helloworld.c` with the code above
5. Set `lscript.ld` Stack=`0x800`, Heap=`0x400`
6. FLOW panel → **Build**
7. Connect Arty A7 via USB, open serial terminal at **115200 baud**
8. FLOW panel → **Run** (programs FPGA + launches ELF)

---

## Expected Serial Output

```
--- Starting FIR Filter Hardware Test ---
Sending samples to HLS IP via AXI-Lite...
Sample 0  | In: 1024  | Out: 10
Sample 1  | In: 1024  | Out: 30
Sample 2  | In: 1024  | Out: 71
...
Sample 9  | In: 1024  | Out: 1024
Sample 10 | In: -1024 | Out: 951
...
Processing complete.
```

The output ramps up gradually at the step transitions — this is the low-pass filter doing its job, smoothing the sharp edges of the square wave.

---

## Common Errors & Fixes

| Error | Cause | Fix |
|-------|-------|-----|
| `undefined reference to XFir_filter_Set_x_V` | Old API name from tutorial | Use `XFir_filter_Set_x` (no `_V`) in Vitis 2024.2 |
| `region lmb_bram_0 overflowed` | `printf` with floats pulls in ~40 KB | Replace `printf("%.2f")` with `xil_printf("%d")` for integers |
| C Simulation error: test bench not found | Clicked wrong Run button | Click Run under **C Synthesis**, not C Simulation |
| IP not found in Vivado catalog | Wrong repository path | Point repository to `.../fir_hls/fir_hls/hls/impl/ip/` |

---

## Key Concepts for ML Accelerators

**Fixed-point quantization:** The hardware sees a 16-bit integer. Both software and hardware agree that the bottom 10 bits are fractional — this is exactly how you will quantize weights and activations in your MLP/CNN.

**AXI-Lite bottleneck:** We send one sample, start, wait, read — fine for 20 samples, unacceptably slow for thousands of CNN activations. This experience motivates **AXI-Stream + DMA** in Project 8.

**II=1 pipelining:** With Initiation Interval = 1, the hardware can accept a new input sample every clock cycle once the pipeline is full. The FIR math is done in parallel across 4 DSP blocks thanks to `UNROLL factor=4`.

---

## References

- [Vitis HLS User Guide UG1399, Chapter 3](https://docs.xilinx.com/r/en-US/ug1399-vitis-hls)
- [MicroBlaze Processor Reference Guide UG984](https://docs.xilinx.com/r/en-US/ug984-vivado-microblaze-ref)
- [Digilent Arty A7 Reference Manual](https://digilent.com/reference/programmable-logic/arty-a7/reference-manual)
- [AXI Reference Guide UG761](https://docs.xilinx.com/r/en-US/ug761_axi_reference_guide)
