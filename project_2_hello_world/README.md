# Hello World — MicroBlaze on Arty A7-35T

A bare-metal "Hello World" project targeting the **Digilent Arty A7-35T** FPGA board. It runs a MicroBlaze soft-core processor configured in Vivado 2024.2 and prints a message over AXI UARTLite.

---

## Hardware

| Item | Value |
|---|---|
| Board | Digilent Arty A7-35T (`digilentinc.com:arty-a7-35:part0:1.1`) |
| FPGA Part | `xc7a35ticsg324-1L` (Artix-7, speed grade -1L) |
| Processor | MicroBlaze soft-core (`system_microblaze_0_0`) |
| UART | AXI UARTLite (`system_axi_uartlite_0_0`) |
| Memory | MIG 7-Series DDR (`system_mig_7series_0_0`) |
| Clock | Clocking Wizard @ 166 MHz (`system_clk_wiz_0_0`) |
| Debug | MDM — MicroBlaze Debug Module (`system_mdm_1_0`) |
| Interconnect | AXI SmartConnect × 2 (`axi_smc`, `axi_smc_1`) |

### Resource Utilization (post-synthesis)

| Resource | Used | Available |
|---|---|---|
| LUTs | 10,786 | 20,800 |
| Flip-Flops | 11,585 | 41,600 |
| BRAM | 18 | 50 |
| DSP | 3 | 90 |

---

## Project Files

| File | Description |
|---|---|
| `hello_world.xpr` | Vivado 2024.2 project file |
| `system_wrapper.xsa` | Exported hardware platform (bitstream + HWH) |
| `helloworld.c` | Bare-metal application source |

---

## Software

The application (`helloworld.c`) is a minimal Xilinx SDK / Vitis bare-metal program:

```c
#include <stdio.h>
#include "platform.h"
#include "xil_printf.h"

int main() {
    init_platform();
    print("Hello World\n\r");
    print("Successfully ran Hello World application");
    cleanup_platform();
    return 0;
}
```

- Uses `xil_printf` (lightweight printf from the BSP) over **AXI UARTLite** — baud rate is configured in the hardware design (UARTLite baud is fixed at synthesis time).
- `init_platform()` / `cleanup_platform()` are BSP helpers that set up caches and the UART.

---

## Prerequisites

- **Vivado 2024.2** (with Artix-7 device support installed)
- **Vitis 2024.2** (or Vitis Classic / SDK) for software build
- Digilent board files installed in Vivado ([Digilent board-files repo](https://github.com/Digilent/vivado-boards))
- USB-JTAG driver (built into Arty A7 via FTDI)

---

## Getting Started

### 1. Open the Hardware Project

```bash
vivado hello_world.xpr
```

The bitstream (`system_wrapper.bit`) is already included in `system_wrapper.xsa` — re-synthesizing is not required unless you modify the block design.

### 2. Create a Vitis Platform & Application

1. Launch **Vitis 2024.2**.
2. Create a new platform project from `system_wrapper.xsa`.
3. Create a new application project targeting the platform, selecting the **standalone** domain and MicroBlaze processor.
4. Add `helloworld.c` to the application source (or use the "Hello World" template and replace the generated file).
5. Build the project.

### 3. Program the Board & Run

1. Connect the Arty A7-35T via USB.
2. Open a serial terminal (e.g., PuTTY, Tera Term, or `minicom`) on the board's COM port — match the baud rate set in your UARTLite IP configuration.
3. In Vitis, right-click the application → **Run As → Launch on Hardware**.
4. The terminal should display:

```
Hello World
Successfully ran Hello World application
```

---

## Block Design IPs

| IP | Instance |
|---|---|
| MicroBlaze | `system_microblaze_0_0` |
| AXI UARTLite | `system_axi_uartlite_0_0` |
| MIG 7-Series | `system_mig_7series_0_0` |
| Clocking Wizard | `system_clk_wiz_0_0` |
| MDM (Debug) | `system_mdm_1_0` |
| Proc Sys Reset (166 MHz) | `system_rst_clk_wiz_0_166M_0` |
| Proc Sys Reset (81 MHz) | `system_rst_mig_7series_0_81M_0` |
| LMB v1.0 (D/I) | `system_dlmb_v10_0` / `system_ilmb_v10_0` |
| LMB BRAM IF Controller (D/I) | `system_dlmb_bram_if_cntlr_0` / `system_ilmb_bram_if_cntlr_0` |
| LMB BRAM | `system_lmb_bram_0` |
| Utility DS Buffer | `system_util_ds_buf_0_0` |
| AXI SmartConnect | `axi_smc`, `axi_smc_1` |

---

## License

Copyright (C) 2023 Advanced Micro Devices, Inc. All Rights Reserved.  
SPDX-License-Identifier: MIT
