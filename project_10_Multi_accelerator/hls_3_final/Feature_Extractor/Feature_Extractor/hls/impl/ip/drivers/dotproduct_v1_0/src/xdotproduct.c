// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2024.2 (64-bit)
// Tool Version Limit: 2024.11
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
/***************************** Include Files *********************************/
#include "xdotproduct.h"

/************************** Function Implementation *************************/
#ifndef __linux__
int XDotproduct_CfgInitialize(XDotproduct *InstancePtr, XDotproduct_Config *ConfigPtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(ConfigPtr != NULL);

    InstancePtr->Control_BaseAddress = ConfigPtr->Control_BaseAddress;
    InstancePtr->IsReady = XIL_COMPONENT_IS_READY;

    return XST_SUCCESS;
}
#endif

void XDotproduct_Start(XDotproduct *InstancePtr) {
    u32 Data;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XDotproduct_ReadReg(InstancePtr->Control_BaseAddress, XDOTPRODUCT_CONTROL_ADDR_AP_CTRL) & 0x80;
    XDotproduct_WriteReg(InstancePtr->Control_BaseAddress, XDOTPRODUCT_CONTROL_ADDR_AP_CTRL, Data | 0x01);
}

u32 XDotproduct_IsDone(XDotproduct *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XDotproduct_ReadReg(InstancePtr->Control_BaseAddress, XDOTPRODUCT_CONTROL_ADDR_AP_CTRL);
    return (Data >> 1) & 0x1;
}

u32 XDotproduct_IsIdle(XDotproduct *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XDotproduct_ReadReg(InstancePtr->Control_BaseAddress, XDOTPRODUCT_CONTROL_ADDR_AP_CTRL);
    return (Data >> 2) & 0x1;
}

u32 XDotproduct_IsReady(XDotproduct *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XDotproduct_ReadReg(InstancePtr->Control_BaseAddress, XDOTPRODUCT_CONTROL_ADDR_AP_CTRL);
    // check ap_start to see if the pcore is ready for next input
    return !(Data & 0x1);
}

void XDotproduct_EnableAutoRestart(XDotproduct *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XDotproduct_WriteReg(InstancePtr->Control_BaseAddress, XDOTPRODUCT_CONTROL_ADDR_AP_CTRL, 0x80);
}

void XDotproduct_DisableAutoRestart(XDotproduct *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XDotproduct_WriteReg(InstancePtr->Control_BaseAddress, XDOTPRODUCT_CONTROL_ADDR_AP_CTRL, 0);
}

void XDotproduct_Set_N(XDotproduct *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XDotproduct_WriteReg(InstancePtr->Control_BaseAddress, XDOTPRODUCT_CONTROL_ADDR_N_DATA, Data);
}

u32 XDotproduct_Get_N(XDotproduct *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XDotproduct_ReadReg(InstancePtr->Control_BaseAddress, XDOTPRODUCT_CONTROL_ADDR_N_DATA);
    return Data;
}

u32 XDotproduct_Get_weights_0_BaseAddress(XDotproduct *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Control_BaseAddress + XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_0_BASE);
}

u32 XDotproduct_Get_weights_0_HighAddress(XDotproduct *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Control_BaseAddress + XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_0_HIGH);
}

u32 XDotproduct_Get_weights_0_TotalBytes(XDotproduct *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_0_HIGH - XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_0_BASE + 1);
}

u32 XDotproduct_Get_weights_0_BitWidth(XDotproduct *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XDOTPRODUCT_CONTROL_WIDTH_WEIGHTS_0;
}

u32 XDotproduct_Get_weights_0_Depth(XDotproduct *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XDOTPRODUCT_CONTROL_DEPTH_WEIGHTS_0;
}

u32 XDotproduct_Write_weights_0_Words(XDotproduct *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_0_HIGH - XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_0_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Control_BaseAddress + XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_0_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XDotproduct_Read_weights_0_Words(XDotproduct *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_0_HIGH - XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_0_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Control_BaseAddress + XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_0_BASE + (offset + i)*4);
    }
    return length;
}

u32 XDotproduct_Write_weights_0_Bytes(XDotproduct *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_0_HIGH - XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_0_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Control_BaseAddress + XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_0_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XDotproduct_Read_weights_0_Bytes(XDotproduct *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_0_HIGH - XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_0_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Control_BaseAddress + XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_0_BASE + offset + i);
    }
    return length;
}

u32 XDotproduct_Get_weights_1_BaseAddress(XDotproduct *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Control_BaseAddress + XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_1_BASE);
}

u32 XDotproduct_Get_weights_1_HighAddress(XDotproduct *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Control_BaseAddress + XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_1_HIGH);
}

u32 XDotproduct_Get_weights_1_TotalBytes(XDotproduct *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_1_HIGH - XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_1_BASE + 1);
}

u32 XDotproduct_Get_weights_1_BitWidth(XDotproduct *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XDOTPRODUCT_CONTROL_WIDTH_WEIGHTS_1;
}

u32 XDotproduct_Get_weights_1_Depth(XDotproduct *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XDOTPRODUCT_CONTROL_DEPTH_WEIGHTS_1;
}

u32 XDotproduct_Write_weights_1_Words(XDotproduct *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_1_HIGH - XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_1_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Control_BaseAddress + XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_1_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XDotproduct_Read_weights_1_Words(XDotproduct *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_1_HIGH - XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_1_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Control_BaseAddress + XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_1_BASE + (offset + i)*4);
    }
    return length;
}

u32 XDotproduct_Write_weights_1_Bytes(XDotproduct *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_1_HIGH - XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_1_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Control_BaseAddress + XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_1_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XDotproduct_Read_weights_1_Bytes(XDotproduct *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_1_HIGH - XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_1_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Control_BaseAddress + XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_1_BASE + offset + i);
    }
    return length;
}

u32 XDotproduct_Get_weights_2_BaseAddress(XDotproduct *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Control_BaseAddress + XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_2_BASE);
}

u32 XDotproduct_Get_weights_2_HighAddress(XDotproduct *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Control_BaseAddress + XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_2_HIGH);
}

u32 XDotproduct_Get_weights_2_TotalBytes(XDotproduct *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_2_HIGH - XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_2_BASE + 1);
}

u32 XDotproduct_Get_weights_2_BitWidth(XDotproduct *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XDOTPRODUCT_CONTROL_WIDTH_WEIGHTS_2;
}

u32 XDotproduct_Get_weights_2_Depth(XDotproduct *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XDOTPRODUCT_CONTROL_DEPTH_WEIGHTS_2;
}

u32 XDotproduct_Write_weights_2_Words(XDotproduct *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_2_HIGH - XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_2_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Control_BaseAddress + XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_2_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XDotproduct_Read_weights_2_Words(XDotproduct *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_2_HIGH - XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_2_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Control_BaseAddress + XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_2_BASE + (offset + i)*4);
    }
    return length;
}

u32 XDotproduct_Write_weights_2_Bytes(XDotproduct *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_2_HIGH - XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_2_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Control_BaseAddress + XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_2_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XDotproduct_Read_weights_2_Bytes(XDotproduct *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_2_HIGH - XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_2_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Control_BaseAddress + XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_2_BASE + offset + i);
    }
    return length;
}

u32 XDotproduct_Get_weights_3_BaseAddress(XDotproduct *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Control_BaseAddress + XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_3_BASE);
}

u32 XDotproduct_Get_weights_3_HighAddress(XDotproduct *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (InstancePtr->Control_BaseAddress + XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_3_HIGH);
}

u32 XDotproduct_Get_weights_3_TotalBytes(XDotproduct *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return (XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_3_HIGH - XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_3_BASE + 1);
}

u32 XDotproduct_Get_weights_3_BitWidth(XDotproduct *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XDOTPRODUCT_CONTROL_WIDTH_WEIGHTS_3;
}

u32 XDotproduct_Get_weights_3_Depth(XDotproduct *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XDOTPRODUCT_CONTROL_DEPTH_WEIGHTS_3;
}

u32 XDotproduct_Write_weights_3_Words(XDotproduct *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_3_HIGH - XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_3_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(int *)(InstancePtr->Control_BaseAddress + XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_3_BASE + (offset + i)*4) = *(data + i);
    }
    return length;
}

u32 XDotproduct_Read_weights_3_Words(XDotproduct *InstancePtr, int offset, word_type *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length)*4 > (XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_3_HIGH - XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_3_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(int *)(InstancePtr->Control_BaseAddress + XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_3_BASE + (offset + i)*4);
    }
    return length;
}

u32 XDotproduct_Write_weights_3_Bytes(XDotproduct *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_3_HIGH - XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_3_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(char *)(InstancePtr->Control_BaseAddress + XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_3_BASE + offset + i) = *(data + i);
    }
    return length;
}

u32 XDotproduct_Read_weights_3_Bytes(XDotproduct *InstancePtr, int offset, char *data, int length) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr -> IsReady == XIL_COMPONENT_IS_READY);

    int i;

    if ((offset + length) > (XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_3_HIGH - XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_3_BASE + 1))
        return 0;

    for (i = 0; i < length; i++) {
        *(data + i) = *(char *)(InstancePtr->Control_BaseAddress + XDOTPRODUCT_CONTROL_ADDR_WEIGHTS_3_BASE + offset + i);
    }
    return length;
}

void XDotproduct_InterruptGlobalEnable(XDotproduct *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XDotproduct_WriteReg(InstancePtr->Control_BaseAddress, XDOTPRODUCT_CONTROL_ADDR_GIE, 1);
}

void XDotproduct_InterruptGlobalDisable(XDotproduct *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XDotproduct_WriteReg(InstancePtr->Control_BaseAddress, XDOTPRODUCT_CONTROL_ADDR_GIE, 0);
}

void XDotproduct_InterruptEnable(XDotproduct *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XDotproduct_ReadReg(InstancePtr->Control_BaseAddress, XDOTPRODUCT_CONTROL_ADDR_IER);
    XDotproduct_WriteReg(InstancePtr->Control_BaseAddress, XDOTPRODUCT_CONTROL_ADDR_IER, Register | Mask);
}

void XDotproduct_InterruptDisable(XDotproduct *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XDotproduct_ReadReg(InstancePtr->Control_BaseAddress, XDOTPRODUCT_CONTROL_ADDR_IER);
    XDotproduct_WriteReg(InstancePtr->Control_BaseAddress, XDOTPRODUCT_CONTROL_ADDR_IER, Register & (~Mask));
}

void XDotproduct_InterruptClear(XDotproduct *InstancePtr, u32 Mask) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XDotproduct_WriteReg(InstancePtr->Control_BaseAddress, XDOTPRODUCT_CONTROL_ADDR_ISR, Mask);
}

u32 XDotproduct_InterruptGetEnabled(XDotproduct *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XDotproduct_ReadReg(InstancePtr->Control_BaseAddress, XDOTPRODUCT_CONTROL_ADDR_IER);
}

u32 XDotproduct_InterruptGetStatus(XDotproduct *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XDotproduct_ReadReg(InstancePtr->Control_BaseAddress, XDOTPRODUCT_CONTROL_ADDR_ISR);
}

