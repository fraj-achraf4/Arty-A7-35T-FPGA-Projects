// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2024.2 (64-bit)
// Tool Version Limit: 2024.11
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
#ifndef XARGMAX_H
#define XARGMAX_H

#ifdef __cplusplus
extern "C" {
#endif

/***************************** Include Files *********************************/
#ifndef __linux__
#include "xil_types.h"
#include "xil_assert.h"
#include "xstatus.h"
#include "xil_io.h"
#else
#include <stdint.h>
#include <assert.h>
#include <dirent.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <unistd.h>
#include <stddef.h>
#endif
#include "xargmax_hw.h"

/**************************** Type Definitions ******************************/
#ifdef __linux__
typedef uint8_t u8;
typedef uint16_t u16;
typedef uint32_t u32;
typedef uint64_t u64;
#else
typedef struct {
#ifdef SDT
    char *Name;
#else
    u16 DeviceId;
#endif
    u64 Control_BaseAddress;
} XArgmax_Config;
#endif

typedef struct {
    u64 Control_BaseAddress;
    u32 IsReady;
} XArgmax;

typedef u32 word_type;

/***************** Macros (Inline Functions) Definitions *********************/
#ifndef __linux__
#define XArgmax_WriteReg(BaseAddress, RegOffset, Data) \
    Xil_Out32((BaseAddress) + (RegOffset), (u32)(Data))
#define XArgmax_ReadReg(BaseAddress, RegOffset) \
    Xil_In32((BaseAddress) + (RegOffset))
#else
#define XArgmax_WriteReg(BaseAddress, RegOffset, Data) \
    *(volatile u32*)((BaseAddress) + (RegOffset)) = (u32)(Data)
#define XArgmax_ReadReg(BaseAddress, RegOffset) \
    *(volatile u32*)((BaseAddress) + (RegOffset))

#define Xil_AssertVoid(expr)    assert(expr)
#define Xil_AssertNonvoid(expr) assert(expr)

#define XST_SUCCESS             0
#define XST_DEVICE_NOT_FOUND    2
#define XST_OPEN_DEVICE_FAILED  3
#define XIL_COMPONENT_IS_READY  1
#endif

/************************** Function Prototypes *****************************/
#ifndef __linux__
#ifdef SDT
int XArgmax_Initialize(XArgmax *InstancePtr, UINTPTR BaseAddress);
XArgmax_Config* XArgmax_LookupConfig(UINTPTR BaseAddress);
#else
int XArgmax_Initialize(XArgmax *InstancePtr, u16 DeviceId);
XArgmax_Config* XArgmax_LookupConfig(u16 DeviceId);
#endif
int XArgmax_CfgInitialize(XArgmax *InstancePtr, XArgmax_Config *ConfigPtr);
#else
int XArgmax_Initialize(XArgmax *InstancePtr, const char* InstanceName);
int XArgmax_Release(XArgmax *InstancePtr);
#endif

void XArgmax_Start(XArgmax *InstancePtr);
u32 XArgmax_IsDone(XArgmax *InstancePtr);
u32 XArgmax_IsIdle(XArgmax *InstancePtr);
u32 XArgmax_IsReady(XArgmax *InstancePtr);
void XArgmax_EnableAutoRestart(XArgmax *InstancePtr);
void XArgmax_DisableAutoRestart(XArgmax *InstancePtr);

void XArgmax_Set_N(XArgmax *InstancePtr, u32 Data);
u32 XArgmax_Get_N(XArgmax *InstancePtr);

void XArgmax_InterruptGlobalEnable(XArgmax *InstancePtr);
void XArgmax_InterruptGlobalDisable(XArgmax *InstancePtr);
void XArgmax_InterruptEnable(XArgmax *InstancePtr, u32 Mask);
void XArgmax_InterruptDisable(XArgmax *InstancePtr, u32 Mask);
void XArgmax_InterruptClear(XArgmax *InstancePtr, u32 Mask);
u32 XArgmax_InterruptGetEnabled(XArgmax *InstancePtr);
u32 XArgmax_InterruptGetStatus(XArgmax *InstancePtr);

#ifdef __cplusplus
}
#endif

#endif
