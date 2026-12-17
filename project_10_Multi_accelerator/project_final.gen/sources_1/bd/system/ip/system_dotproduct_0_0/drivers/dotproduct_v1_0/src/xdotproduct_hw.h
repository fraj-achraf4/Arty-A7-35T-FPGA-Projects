// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2024.2 (64-bit)
// Tool Version Limit: 2024.11
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
// control
// 0x000 : Control signals
//         bit 0  - ap_start (Read/Write/COH)
//         bit 1  - ap_done (Read/COR)
//         bit 2  - ap_idle (Read)
//         bit 3  - ap_ready (Read/COR)
//         bit 7  - auto_restart (Read/Write)
//         bit 9  - interrupt (Read)
//         others - reserved
// 0x004 : Global Interrupt Enable Register
//         bit 0  - Global Interrupt Enable (Read/Write)
//         others - reserved
// 0x008 : IP Interrupt Enable Register (Read/Write)
//         bit 0 - enable ap_done interrupt (Read/Write)
//         bit 1 - enable ap_ready interrupt (Read/Write)
//         others - reserved
// 0x00c : IP Interrupt Status Register (Read/TOW)
//         bit 0 - ap_done (Read/TOW)
//         bit 1 - ap_ready (Read/TOW)
//         others - reserved
// 0x010 : Data signal of N
//         bit 31~0 - N[31:0] (Read/Write)
// 0x014 : reserved
// 0x040 ~
// 0x07f : Memory 'weights_0' (16 * 32b)
//         Word n : bit [31:0] - weights_0[n]
// 0x080 ~
// 0x0bf : Memory 'weights_1' (16 * 32b)
//         Word n : bit [31:0] - weights_1[n]
// 0x0c0 ~
// 0x0ff : Memory 'weights_2' (16 * 32b)
//         Word n : bit [31:0] - weights_2[n]
// 0x100 ~
// 0x13f : Memory 'weights_3' (16 * 32b)
//         Word n : bit [31:0] - weights_3[n]
// (SC = Self Clear, COR = Clear on Read, TOW = Toggle on Write, COH = Clear on Handshake)

#define XDOTPRODUCT_CONTROL_ADDR_AP_CTRL        0x000
#define XDOTPRODUCT_CONTROL_ADDR_GIE            0x004
#define XDOTPRODUCT_CONTROL_ADDR_IER            0x008
#define XDOTPRODUCT_CONTROL_ADDR_ISR            0x00c
#define XDOTPRODUCT_CONTROL_ADDR_N_DATA         0x010
#define XDOTPRODUCT_CONTROL_BITS_N_DATA         32
#define XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_0_BASE 0x040
#define XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_0_HIGH 0x07f
#define XDOTPRODUCT_CONTROL_WIDTH_WEIGHTS_0     32
#define XDOTPRODUCT_CONTROL_DEPTH_WEIGHTS_0     16
#define XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_1_BASE 0x080
#define XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_1_HIGH 0x0bf
#define XDOTPRODUCT_CONTROL_WIDTH_WEIGHTS_1     32
#define XDOTPRODUCT_CONTROL_DEPTH_WEIGHTS_1     16
#define XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_2_BASE 0x0c0
#define XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_2_HIGH 0x0ff
#define XDOTPRODUCT_CONTROL_WIDTH_WEIGHTS_2     32
#define XDOTPRODUCT_CONTROL_DEPTH_WEIGHTS_2     16
#define XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_3_BASE 0x100
#define XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_3_HIGH 0x13f
#define XDOTPRODUCT_CONTROL_WIDTH_WEIGHTS_3     32
#define XDOTPRODUCT_CONTROL_DEPTH_WEIGHTS_3     16

