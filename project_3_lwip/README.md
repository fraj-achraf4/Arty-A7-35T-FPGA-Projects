# Arty A7-35 lwIP TCP Echo Server

A bare-metal embedded networking application running on a **MicroBlaze** soft-core processor targeting the **Digilent Arty A7-35** FPGA board. The firmware initialises a TCP/IP stack (lwIP) over an AXI Ethernet Lite peripheral and continuously echoes received data back to the sender.

---

## Hardware Platform

| Item | Value |
|---|---|
| Board | Digilent Arty A7-35 |
| FPGA Part | `xc7a35ticsg324-1L` (Artix-7) |
| Processor | MicroBlaze v11.0 |
| Toolchain | Vivado / Vitis 2024.2 |
| Generated | 2026-05-11 |

### IP Blocks

| IP | Instance | Base Address |
|---|---|---|
| AXI EthernetLite 3.0 | `axi_ethernetlite_0` | `0x40E0_0000` |
| AXI UART Lite 2.0 | `axi_uartlite_0` | `0x4060_0000` |
| AXI Timer 2.0 | `axi_timer_0` | `0x41C0_0000` |
| AXI Interrupt Controller 4.1 | `microblaze_0_axi_intc` | `0x4120_0000` |
| MIG 7-Series DDR3 4.2 | `mig_7series_0` | `0x8000_0000 – 0x8FFF_FFFF` |
| CLK Wizard 6.0 | `clk_wiz_0` | — |
| MDM (debug) 3.2 | `mdm_1` | — |
| LMB BRAM (local) | `microblaze_0_local_memory_*` | `0x0000_0000 – 0x0000_7FFF` |

### Resource Utilisation (post-implementation)

| Resource | Available | Used |
|---|---|---|
| LUTs | ~20 800 | 6 904 |
| Flip-Flops | ~41 600 | 27 468 |
| BRAMs | 50 | 24 |
| DSPs | 90 | 90 |

---

## Software Overview

### Network Configuration

By default the board uses a **static IP** (no DHCP). The values are set in `main.c`:

```c
IP4_ADDR(&ipaddr,  192, 168,   1, 10);
IP4_ADDR(&netmask, 255, 255, 255,  0);
IP4_ADDR(&gw,      192, 168,   1,  1);
```

MAC address: `00:0A:35:00:01:02`

To enable DHCP, set `LWIP_DHCP=1` in your BSP settings. The code will fall back to the static address above after a 240-iteration timeout.

IPv6 is supported: set `LWIP_IPV6=1` to enable link-local auto-configuration.

### Application Flow

```
init_platform()
    │
    ├─ lwip_init()
    ├─ xemac_add()          ← attach AXI EthernetLite to lwIP netif
    ├─ netif_set_default()
    ├─ platform_enable_interrupts()
    ├─ netif_set_up()
    ├─ [DHCP or static IP]
    ├─ print_ip_settings()
    └─ start_application()  ← open TCP listen socket (defined elsewhere)

loop:
    ├─ tcp_fasttmr()        ← called when TcpFastTmrFlag set by timer ISR
    ├─ tcp_slowtmr()        ← called when TcpSlowTmrFlag set by timer ISR
    ├─ xemacif_input()      ← receive & feed packets into lwIP
    └─ transfer_data()      ← application-level send/receive logic
```

The TCP timer flags (`TcpFastTmrFlag`, `TcpSlowTmrFlag`) are driven by `axi_timer_0` interrupts routed through `microblaze_0_axi_intc`.

---

## Project Structure

```
project_1/
├── sources_1/
│   ├── bd/system/
│   │   ├── system.bd               # Block Design
│   │   ├── hdl/system_wrapper.v    # Top-level Verilog wrapper
│   │   └── ip/system_mig_7series_0_0/
│   └── ...
├── constrs_1/
│   ├── new/eth_ref_clk.xdc         # Ethernet reference clock constraint
│   └── Arty-A7-100-Master.xdc      # Board master constraints
├── utils_1/
│   └── imports/synth_1/
│       └── system_wrapper.dcp      # Incremental synthesis checkpoint
├── system_wrapper.xsa              # Exported hardware platform (Vivado → Vitis)
└── main.c                          # Application entry point (Vitis / SDK)
```

---

## Getting Started

### Prerequisites

- Vivado & Vitis 2024.2 (or later)
- Digilent board files installed in Vivado
- USB-UART driver (for UART console at 9600 baud by default)

### Build & Program

1. **Open the hardware project** in Vivado:
   ```
   File → Open Project → project_1.xpr
   ```

2. **Generate bitstream** (if not already done):
   ```
   Flow Navigator → Generate Bitstream
   ```

3. **Export hardware** to update `system_wrapper.xsa` (if you made changes):
   ```
   File → Export → Export Hardware → Include Bitstream
   ```

4. **Open Vitis**, create a platform project from `system_wrapper.xsa`, then add `main.c` and the remaining application sources to a new application project targeting MicroBlaze.

5. **Program & Run**:
   - Connect the Arty A7 via USB.
   - Program the device from Vitis (`Xilinx → Program Device`).
   - Open a serial terminal at **9600 8N1** to see IP settings printed on boot.

### Test the TCP Echo

Once the board is running, connect a host on the same subnet (e.g. `192.168.1.x`):

```bash
# Linux / macOS
nc 192.168.1.10 7        # port 7 is the default echo port
```

Type any text and press Enter — the board will echo it back.

---

## Key Source Files

| File | Purpose |
|---|---|
| `main.c` | Platform init, lwIP setup, main polling loop |
| `platform.c / platform.h` | Board-level init (cache, interrupts) |
| `platform_config.h` | `PLATFORM_EMAC_BASEADDR` and compile-time options |
| `echo.c` (typical) | `start_application()` / `transfer_data()` — TCP echo logic |
| `netif/xadapter.c` | Xilinx lwIP Ethernet adapter glue |

---

## Configuration Macros

| Macro | Default | Description |
|---|---|---|
| `LWIP_DHCP` | `0` | Enable DHCP (set to `1` in BSP settings) |
| `LWIP_IPV6` | `0` | Enable IPv6 link-local auto-config |
| `PLATFORM_EMAC_BASEADDR` | `XPAR_AXI_ETHERNETLITE_0_BASEADDR` | Ethernet peripheral base address |

---

## License

Source files are distributed under the **BSD 3-Clause License** as stated in the file headers.  
Copyright © 2009–2022 Xilinx, Inc. / © 2022–2024 Advanced Micro Devices, Inc.
