// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2024.2 (64-bit)
// Tool Version Limit: 2024.11
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
#ifndef XDOTPRODUCT_H
#define XDOTPRODUCT_H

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
#include "xdotproduct_hw.h"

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
} XDotproduct_Config;
#endif

typedef struct {
    u64 Control_BaseAddress;
    u32 IsReady;
} XDotproduct;

typedef u32 word_type;

/***************** Macros (Inline Functions) Definitions *********************/
#ifndef __linux__
#define XDotproduct_WriteReg(BaseAddress, RegOffset, Data) \
    Xil_Out32((BaseAddress) + (RegOffset), (u32)(Data))
#define XDotproduct_ReadReg(BaseAddress, RegOffset) \
    Xil_In32((BaseAddress) + (RegOffset))
#else
#define XDotproduct_WriteReg(BaseAddress, RegOffset, Data) \
    *(volatile u32*)((BaseAddress) + (RegOffset)) = (u32)(Data)
#define XDotproduct_ReadReg(BaseAddress, RegOffset) \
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
int XDotproduct_Initialize(XDotproduct *InstancePtr, UINTPTR BaseAddress);
XDotproduct_Config* XDotproduct_LookupConfig(UINTPTR BaseAddress);
#else
int XDotproduct_Initialize(XDotproduct *InstancePtr, u16 DeviceId);
XDotproduct_Config* XDotproduct_LookupConfig(u16 DeviceId);
#endif
int XDotproduct_CfgInitialize(XDotproduct *InstancePtr, XDotproduct_Config *ConfigPtr);
#else
int XDotproduct_Initialize(XDotproduct *InstancePtr, const char* InstanceName);
int XDotproduct_Release(XDotproduct *InstancePtr);
#endif

void XDotproduct_Start(XDotproduct *InstancePtr);
u32 XDotproduct_IsDone(XDotproduct *InstancePtr);
u32 XDotproduct_IsIdle(XDotproduct *InstancePtr);
u32 XDotproduct_IsReady(XDotproduct *InstancePtr);
void XDotproduct_EnableAutoRestart(XDotproduct *InstancePtr);
void XDotproduct_DisableAutoRestart(XDotproduct *InstancePtr);

void XDotproduct_Set_N(XDotproduct *InstancePtr, u32 Data);
u32 XDotproduct_Get_N(XDotproduct *InstancePtr);
u32 XDotproduct_Get_weights_0_BaseAddress(XDotproduct *InstancePtr);
u32 XDotproduct_Get_weights_0_HighAddress(XDotproduct *InstancePtr);
u32 XDotproduct_Get_weights_0_TotalBytes(XDotproduct *InstancePtr);
u32 XDotproduct_Get_weights_0_BitWidth(XDotproduct *InstancePtr);
u32 XDotproduct_Get_weights_0_Depth(XDotproduct *InstancePtr);
u32 XDotproduct_Write_weights_0_Words(XDotproduct *InstancePtr, int offset, word_type *data, int length);
u32 XDotproduct_Read_weights_0_Words(XDotproduct *InstancePtr, int offset, word_type *data, int length);
u32 XDotproduct_Write_weights_0_Bytes(XDotproduct *InstancePtr, int offset, char *data, int length);
u32 XDotproduct_Read_weights_0_Bytes(XDotproduct *InstancePtr, int offset, char *data, int length);
u32 XDotproduct_Get_weights_1_BaseAddress(XDotproduct *InstancePtr);
u32 XDotproduct_Get_weights_1_HighAddress(XDotproduct *InstancePtr);
u32 XDotproduct_Get_weights_1_TotalBytes(XDotproduct *InstancePtr);
u32 XDotproduct_Get_weights_1_BitWidth(XDotproduct *InstancePtr);
u32 XDotproduct_Get_weights_1_Depth(XDotproduct *InstancePtr);
u32 XDotproduct_Write_weights_1_Words(XDotproduct *InstancePtr, int offset, word_type *data, int length);
u32 XDotproduct_Read_weights_1_Words(XDotproduct *InstancePtr, int offset, word_type *data, int length);
u32 XDotproduct_Write_weights_1_Bytes(XDotproduct *InstancePtr, int offset, char *data, int length);
u32 XDotproduct_Read_weights_1_Bytes(XDotproduct *InstancePtr, int offset, char *data, int length);
u32 XDotproduct_Get_weights_2_BaseAddress(XDotproduct *InstancePtr);
u32 XDotproduct_Get_weights_2_HighAddress(XDotproduct *InstancePtr);
u32 XDotproduct_Get_weights_2_TotalBytes(XDotproduct *InstancePtr);
u32 XDotproduct_Get_weights_2_BitWidth(XDotproduct *InstancePtr);
u32 XDotproduct_Get_weights_2_Depth(XDotproduct *InstancePtr);
u32 XDotproduct_Write_weights_2_Words(XDotproduct *InstancePtr, int offset, word_type *data, int length);
u32 XDotproduct_Read_weights_2_Words(XDotproduct *InstancePtr, int offset, word_type *data, int length);
u32 XDotproduct_Write_weights_2_Bytes(XDotproduct *InstancePtr, int offset, char *data, int length);
u32 XDotproduct_Read_weights_2_Bytes(XDotproduct *InstancePtr, int offset, char *data, int length);
u32 XDotproduct_Get_weights_3_BaseAddress(XDotproduct *InstancePtr);
u32 XDotproduct_Get_weights_3_HighAddress(XDotproduct *InstancePtr);
u32 XDotproduct_Get_weights_3_TotalBytes(XDotproduct *InstancePtr);
u32 XDotproduct_Get_weights_3_BitWidth(XDotproduct *InstancePtr);
u32 XDotproduct_Get_weights_3_Depth(XDotproduct *InstancePtr);
u32 XDotproduct_Write_weights_3_Words(XDotproduct *InstancePtr, int offset, word_type *data, int length);
u32 XDotproduct_Read_weights_3_Words(XDotproduct *InstancePtr, int offset, word_type *data, int length);
u32 XDotproduct_Write_weights_3_Bytes(XDotproduct *InstancePtr, int offset, char *data, int length);
u32 XDotproduct_Read_weights_3_Bytes(XDotproduct *InstancePtr, int offset, char *data, int length);

void XDotproduct_InterruptGlobalEnable(XDotproduct *InstancePtr);
void XDotproduct_InterruptGlobalDisable(XDotproduct *InstancePtr);
void XDotproduct_InterruptEnable(XDotproduct *InstancePtr, u32 Mask);
void XDotproduct_InterruptDisable(XDotproduct *InstancePtr, u32 Mask);
void XDotproduct_InterruptClear(XDotproduct *InstancePtr, u32 Mask);
u32 XDotproduct_InterruptGetEnabled(XDotproduct *InstancePtr);
u32 XDotproduct_InterruptGetStatus(XDotproduct *InstancePtr);

#ifdef __cplusplus
}
#endif

#endif
