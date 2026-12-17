# MicroBlaze DDR3 Memory Read Speed Benchmark

A bare-metal benchmarking application for measuring DDR3 memory read throughput on a MicroBlaze soft-core processor. Designed for the **Arty A7** FPGA board as part of the [MicroBlaze-DDR3-tutorial](https://github.com/viktor-nikolov/MicroBlaze-DDR3-tutorial) project, but portable to any MicroBlaze-based design.

---

## Overview

The application reads a configurable-size buffer sequentially using hand-written MicroBlaze assembly, while toggling a GPIO pin high/low around the hot loop. An oscilloscope connected to that pin measures the exact elapsed time, giving a direct, overhead-free reading of memory bandwidth.

---

## Hardware Requirements

| Item | Details |
|---|---|
| FPGA board | Arty A7 (or any board with a MicroBlaze + DDR3) |
| HW design files | `project_DDR.xpr` (Vivado), `system_wrapper.xsa` (exported HW) |
| Oscilloscope | Required to measure the GPIO pulse width |
| UART | 9600 baud (AXI UART Lite IP) |

---

## Project Files

| File | Description |
|---|---|
| `project_DDR.xpr` | Vivado project — MicroBlaze + DDR3 + AXI GPIO + AXI UART Lite |
| `system_wrapper.xsa` | Exported hardware description for Vitis |
| `main.c` | Benchmark application source |

---

## How It Works

1. **Initialization** — Optionally enables instruction and data caches; initializes the AXI GPIO peripheral.
2. **Buffer fill** — `fill_buff()` populates a `volatile uint32_t` array with a walking pattern. The function is compiled with `-O0` to prevent the compiler from eliminating it.
3. **Benchmark loop** — Runs forever:
   - GPIO pin → **HIGH**
   - Inline MicroBlaze assembly reads all words in the buffer four at a time (`lwi` × 4 per iteration).
   - GPIO pin → **LOW**
   - `usleep(10)` pause before the next iteration.
4. **Measurement** — The oscilloscope pulse width ÷ number of words = time per word → memory bandwidth.

---

## Configuration

All tuning is done via macros at the top of `main.c`.

### Buffer size

Uncomment exactly one `BUFF_WORDS` line. The buffer size determines whether data fits in the cache or must be fetched from DDR3.

```c
//#define BUFF_WORDS 1792   // ~7 kB
//#define BUFF_WORDS 2560   // ~10 kB
//#define BUFF_WORDS 6400   // ~25 kB
#define  BUFF_WORDS 7680    // ~30 kB  ← default
//#define BUFF_WORDS 7936   // ~31 kB
//#define BUFF_WORDS 8704   // ~34 kB
//#define BUFF_WORDS 12800  // ~50 kB
```

> **Note:** `BUFF_WORDS` must be divisible by 4 (the assembly loop unrolls 4 words per iteration).

### Cache mode

```c
#define CACHES_DISABLED   // comment out to run with I-cache and D-cache enabled
```

When defined, both instruction and data caches are left disabled and a compiler `#warning` is emitted to remind you. Comparing oscilloscope readings with and without this macro shows the cache speedup.

---

## Build Instructions

1. Open `project_DDR.xpr` in **Vivado** and generate the bitstream (if not already done).
2. Export hardware → `system_wrapper.xsa`.
3. Open **Vitis** (Classic or Unified):
   - Create a platform project from `system_wrapper.xsa`.
   - Create an application project and add `main.c`.
   - **Important:** Build in **Release** configuration so all surrounding code is optimized. The hot assembly loop is unaffected, but Release reduces measurement noise from peripheral code.
4. Program the FPGA and run/debug the application.

### SDT (Vitis Unified) vs. Classic Vitis

The code handles both automatically:

```c
#ifdef SDT
    XGpio_Initialize(&GpioInstance, XPAR_AXI_GPIO_0_BASEADDR);
#else
    XGpio_Initialize(&GpioInstance, XPAR_GPIO_0_DEVICE_ID);
#endif
```

---

## Taking a Measurement

1. Connect an oscilloscope probe to the GPIO pin defined by `GPIO_PIN_MASK` (bit 0 by default).
2. Trigger on the rising edge.
3. Measure the pulse width **T**.
4. Calculate bandwidth:

```
reads      = BUFF_WORDS      (one 32-bit read per word)
time/read  = T / BUFF_WORDS
bandwidth  = 4 bytes / (T / BUFF_WORDS)  =  4 × BUFF_WORDS / T
```

---

## Assembly Hot Loop (annotated)

```asm
xor  r0,  r0,  r0       // ensure r0 == 0
addi r10, %0            // r10 = base address of buff
addi r11, r0, %1        // r11 = BUFF_WORDS/4  (loop counter)
addi r13, r0, -1        // r13 = -1  (decrement constant)
1:
lwi  r12, r10, 0        // read word  0
lwi  r12, r10, 4        // read word  1
lwi  r12, r10, 8        // read word  2
lwi  r12, r10, 12       // read word  3
addi r10, r10, 16       // advance pointer by 4 words
add  r11, r11, r13      // counter--
bgti r11, 1b            // if counter > 0, loop
```

All four loads target the same register (`r12`), preventing false data dependencies while still forcing real memory reads on the `volatile` array.

---

## License

BSD 2-Clause License — © 2025 Viktor Nikolov. See source file header for full text.
