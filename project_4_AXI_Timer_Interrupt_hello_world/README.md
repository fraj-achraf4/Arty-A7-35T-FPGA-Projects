# MicroBlaze AXI Timer Interrupt Demo

A bare-metal Vitis/Vivado project for MicroBlaze that demonstrates interrupt-driven periodic execution using the AXI Timer IP. Every second a tick is logged over UART; every 5 seconds a "Hello World" message is printed.

---

## Project Structure

```
project_1.xpr          # Vivado hardware project
system_wrapper.xsa     # Exported hardware description (bitstream + metadata)
main.c                 # Application source (Vitis / standalone BSP)
```

---

## Hardware Requirements

| Component | Details |
|-----------|---------|
| FPGA Board | Any board supported by the Vivado project (check `project_1.xpr`) |
| Processor | MicroBlaze soft-core |
| Timer IP | AXI Timer 0 — 100 MHz clock |
| Interrupt Controller | AXI Interrupt Controller (INTC) |
| UART | For `xil_printf` output (115200 baud, 8N1) |

---

## Software Requirements

- Xilinx Vivado (for hardware, matching the `.xpr` version)
- Xilinx Vitis IDE (for the software project)
- Standalone (bare-metal) BSP generated from `system_wrapper.xsa`

---

## How It Works

1. **AXI Timer** is loaded with `XPAR_AXI_TIMER_0_CLOCK_FREQUENCY` (100,000,000 counts = 1 second) and configured in auto-reload, down-count, interrupt mode.
2. **AXI INTC** connects the timer interrupt line and routes it to the MicroBlaze interrupt input.
3. **MicroBlaze exceptions** are enabled; `XIntc_InterruptHandler` is registered as the global exception handler.
4. On every timer expiry the ISR `Timer_Interrupt_Handler` fires:
   - Increments a `second_counter`.
   - Prints `Tick: N s` via UART.
   - At 5 seconds, prints `Hello World from Interrupt! (5s passed)` and resets the counter.
5. `main()` spins in an empty `while(1)` — all work is done in the ISR.

```
┌─────────────┐  interrupt  ┌──────┐  exception  ┌────────────┐
│  AXI Timer  │ ──────────▶ │ INTC │ ───────────▶ │ MicroBlaze │
│  (1 s tick) │             └──────┘              │    ISR     │
└─────────────┘                                   └────────────┘
                                                       │
                                                  xil_printf → UART
```

---

## Getting Started

### 1. Open the Hardware Project
```
Vivado → Open Project → project_1.xpr
```
Verify the block design and re-generate the bitstream if needed, then re-export:
```
File → Export → Export Hardware → Include Bitstream → system_wrapper.xsa
```

### 2. Create a Vitis Platform Project
```
Vitis → Create Platform Project
  XSA file : system_wrapper.xsa
  OS       : standalone
  CPU      : microblaze_0
```

### 3. Create the Application Project
```
Vitis → Create Application Project
  Platform : (platform from step 2)
  Template : Empty Application
```
Add `main.c` to the `src/` folder of the application project.

### 4. Build & Run
1. **Build** the platform and application (`Project → Build All`).
2. Connect the board and open a serial terminal at **115200 8N1**.
3. **Program** the FPGA with the bitstream.
4. **Run / Debug** the application.

Expected UART output:
```
Timer started. Counting to 5s...
Tick: 1 s
Tick: 2 s
Tick: 3 s
Tick: 4 s
Tick: 5 s
Hello World from Interrupt! (5s passed)
Tick: 1 s
...
```

---

## Key Parameters

| Macro | Value | Description |
|-------|-------|-------------|
| `TIMER_DEVICE_ID` | `0` | First AXI Timer instance |
| `INTC_DEVICE_ID` | `0` | First AXI INTC instance |
| `TIMER_INTR_ID` | `XPAR_FABRIC_AXI_TIMER_0_INTR` | Interrupt ID (= 0) |
| `TIMER_LOAD_VALUE` | `XPAR_AXI_TIMER_0_CLOCK_FREQUENCY` | 100,000,000 → 1 s period |

To change the tick interval, replace `TIMER_LOAD_VALUE` with the desired count (e.g. `50000000` for 500 ms at 100 MHz).

---

## Troubleshooting

| Symptom | Likely Cause |
|---------|-------------|
| No UART output | Wrong COM port / baud rate; check board UART-USB connection |
| `Timer init failed!` | `TIMER_DEVICE_ID` mismatch; verify `xparameters.h` |
| `INTC init/connect failed!` | `INTC_DEVICE_ID` or `TIMER_INTR_ID` mismatch |
| Timer fires immediately / never | Clock frequency mismatch; confirm `XPAR_AXI_TIMER_0_CLOCK_FREQUENCY` |
| Application hangs before first tick | Exception handler not registered; check `Xil_ExceptionEnable()` call |

---

## License

This project is provided as-is for educational and reference purposes.
