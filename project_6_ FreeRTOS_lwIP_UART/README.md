# Project 6 — FreeRTOS + lwIP UART Monitor

> **Real-time OS mastery on MicroBlaze**: UDP packet counter with FreeRTOS task pipeline, lwIP socket-mode networking, and live UART stats output.

---

## Overview

This project implements a network packet counter running on a MicroBlaze soft-processor inside a Xilinx FPGA. UDP packets are received via lwIP, passed through a FreeRTOS queue to a monitor task, and statistics are printed every second over UART. This architecture is the direct skeleton of an IDS (Intrusion Detection System) inference pipeline.

```
UDP Packet In
     │
     ▼
Task_Ethernet_RX  (Priority 3)
     │  lwip_recvfrom() blocks until packet arrives
     │  xQueueSend() → pushes byte count
     ▼
  xPacketQueue  (depth: 10, element: uint32_t)
     │
     ▼
Task_Monitor  (Priority 2)
     │  xQueueReceive() blocks until data ready
     │  xil_printf() → UART output
     ▼
[UART Terminal]  115200 baud
```

---

## Hardware Platform

| IP Block | Purpose |
|---|---|
| MicroBlaze | Soft processor (64 KB local memory, I/D cache) |
| AXI EthernetLite | MAC + PHY interface, ping-pong RX/TX buffers |
| AXI UART Lite | Serial monitor at 115200 baud |
| AXI Timer | FreeRTOS tick source |
| AXI Interrupt Controller | Aggregates EthernetLite + Timer IRQs → MicroBlaze |
| Clocking Wizard | 100 MHz system clock |

**Board:** Nexys A7 / Arty A7 (or any Xilinx 7-Series with PHY)

---

## Project Files

```
project_3_rtos_lwip/
├── project_3_rtos_lwip.xpr      # Vivado project file
├── system_wrapper.xsa           # Exported hardware (bitstream + memory map)
└── main.c                       # FreeRTOS + lwIP application entry point
```

---

## Software Architecture

### Tasks

| Task | Stack | Priority | Role |
|---|---|---|---|
| `Task_Ethernet_RX` | 2048 words | 3 (highest) | Producer — blocks on UDP recv, pushes to queue |
| `Task_Monitor` | 2048 words | 2 | Consumer — reads queue, prints stats over UART |

### Queue

```c
QueueHandle_t xPacketQueue;
// Created with: xQueueCreate(10, sizeof(uint32_t))
// Carries: number of bytes received per packet
```

### Networking

- **Mode:** lwIP socket API (`SOCK_DGRAM`)
- **Port:** 7 (UDP echo/monitor)
- **IP assignment:** static (configured in BSP)
- `lwip_recvfrom()` blocks `Task_Ethernet_RX` until a packet arrives — no busy-waiting

---

## BSP Configuration (Vitis)

| Setting | Value | Notes |
|---|---|---|
| OS | `freertos10_xilinx` | |
| Library | `lwip213` | Enable in BSP settings |
| `lwip_dhcp` | `false` | Use static IP |
| `configTOTAL_HEAP_SIZE` | `65536` | Minimum for lwIP + 2 tasks |
| FreeRTOS heap scheme | `heap_4` | Best for embedded use |
| `checksum_offload_icmp` | `true` | |

---

## Build & Run

### 1. Open hardware in Vitis

```
File → Open Workspace
Platform Project → New → select system_wrapper.xsa
```

### 2. Create application project

```
File → New → Application Project
OS Platform: freertos10_xilinx
Template: Empty Application
```

### 3. Add source & configure BSP

- Copy `main.c` into `src/`
- BSP Settings → enable `lwip213`
- Set static IP in `xadapter` network init (add before `vTaskStartScheduler()`)

### 4. Build & program

```
Project → Build All
Xilinx → Program FPGA  (loads bitstream from .xsa)
Run As → Launch on Hardware
```

### 5. Open serial terminal

```
115200 baud, 8N1, no flow control
```

### 6. Send test UDP packets from PC

```bash
# Single packet
echo -n "hello" | nc -u 192.168.1.10 7

# High-rate traffic (stress test)
yes "data" | nc -u 192.168.1.10 7
```

Expected UART output:

```
[1] Packet RX: 5 bytes
[2] Packet RX: 5 bytes
[3] Packet RX: 5 bytes
...
```

---

## Extending to an IDS Pipeline

The queue-based producer/consumer pattern maps directly onto an inference pipeline. Replace `Task_Monitor` with `Task_AI_Inference`:

```c
// In Task_Ethernet_RX — change queue payload to carry the buffer pointer
char *buf_copy = pvPortMalloc(nBytes);
memcpy(buf_copy, buffer, nBytes);
xQueueSend(xPacketQueue, &buf_copy, portMAX_DELAY);

// In Task_AI_Inference (replaces Task_Monitor)
void Task_AI_Inference(void *p) {
    char *pkt;
    while (1) {
        if (xQueueReceive(xPacketQueue, &pkt, portMAX_DELAY)) {
            run_model(pkt);          // your inference call
            vPortFree(pkt);
        }
    }
}
```

Key considerations:
- Allocate packet buffers from the FreeRTOS heap (`pvPortMalloc`) — never pass stack pointers through a queue
- Set `Task_AI_Inference` priority **lower** than `Task_Ethernet_RX` so the NIC is never starved
- Increase `configTOTAL_HEAP_SIZE` if inference model weights are loaded into RAM

---

## Reference

- Xilinx **XAPP1026** — FreeRTOS + lwIP on MicroBlaze
- [FreeRTOS Queue API](https://www.freertos.org/a00018.html)
- [lwIP socket API](https://www.nongnu.org/lwip/2_1_x/group__socket.html)
- [Xilinx EthernetLite PG135](https://docs.xilinx.com/r/en-US/pg135-axi-ethernetlite)
