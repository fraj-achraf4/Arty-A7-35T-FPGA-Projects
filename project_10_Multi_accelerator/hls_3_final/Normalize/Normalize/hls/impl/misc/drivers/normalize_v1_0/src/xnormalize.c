// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2024.2 (64-bit)
// Tool Version Limit: 2024.11
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
/***************************** Include Files *********************************/
#include "xnormalize.h"

/************************** Function Implementation *************************/
#ifndef __linux__
int XNormalize_CfgInitialize(XNormalize *InstancePtr, XNormalize_Config *ConfigPtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(ConfigPtr != NULL);

    InstancePtr->Control_BaseAddress = ConfigPtr->Control_BaseAddress;
    InstancePtr->IsReady = XIL_COMPONENT_IS_READY;

    return XST_SUCCESS;
}
#endif

void XNormalize_Start(XNormalize *InstancePtr) {
    u32 Data;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XNormalize_ReadReg(InstancePtr->Control_BaseAddress, XNORMALIZE_CONTROL_ADDR_AP_CTRL) & 0x80;
    XNormalize_WriteReg(InstancePtr->Control_BaseAddress, XNORMALIZE_CONTROL_ADDR_AP_CTRL, Data | 0x01);
}

u32 XNormalize_IsDone(XNormalize *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XNormalize_ReadReg(InstancePtr->Control_BaseAddress, XNORMALIZE_CONTROL_ADDR_AP_CTRL);
    return (Data >> 1) & 0x1;
}

u32 XNormalize_IsIdle(XNormalize *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XNormalize_ReadReg(InstancePtr->Control_BaseAddress, XNORMALIZE_CONTROL_ADDR_AP_CTRL);
    return (Data >> 2) & 0x1;
}

u32 XNormalize_IsReady(XNormalize *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XNormalize_ReadReg(InstancePtr->Control_BaseAddress, XNORMALIZE_CONTROL_ADDR_AP_CTRL);
    // check ap_start to see if the pcore is ready for next input
    return !(Data & 0x1);
}

void XNormalize_EnableAutoRestart(XNormalize *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XNormalize_WriteReg(InstancePtr->Control_BaseAddress, XNORMALIZE_CONTROL_ADDR_AP_CTRL, 0x80);
}

void XNormalize_DisableAutoRestart(XNormalize *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XNormalize_WriteReg(InstancePtr->Control_BaseAddress, XNORMALIZE_CONTROL_ADDR_AP_CTRL, 0);
}

void XNormalize_Set_N(XNormalize *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XNormalize_WriteReg(InstancePtr->Control_BaseAddress, XNORMALIZE_CONTROL_ADDR_N_DATA, Data);
}

u32 XNormalize_Get_N(XNormalize *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XNormalize_ReadReg(InstancePtr->Control_BaseAddress, XNORMALIZE_CONTROL_ADDR_N_DATA);
    return Data;
}

void XNormalize_Set_mean(XNormalize *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XNormalize_WriteReg(InstancePtr->Control_BaseAddress, XNORMALIZE_CONTROL_ADDR_MEAN_DATA, Data);
}

u32 XNormalize_Get_mean(XNormalize *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XNormalize_ReadReg(InstancePtr->Control_BaseAddress, XNORMALIZE_CONTROL_ADDR_MEAN_DATA);
    return Data;
}

void XNormalize_Set_std_dev(XNormalize *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XNormalize_WriteReg(InstancePtr->Control_BaseAddress, XNORMALIZE_CONTROL_ADDR_STD_DEV_DATA, Data);
}

u32 XNormalize_Get_std_dev(XNormalize *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XNormalize_ReadReg(InstancePtr->Control_BaseAddress, XNORMALIZE_CONTROL_ADDR_STD_DEV_DATA);
    return Data;
}

void XNormalize_InterruptGlobalEnable(XNormalize *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XNormalize_WriteReg(InstancePtr->Control_BaseAddress, XNORMALIZE_CONTROL_ADDR_GIE, 1);
}

void XNormalize_InterruptGlobalDisable(XNormalize *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XNormalize_WriteReg(InstancePtr->Control_BaseAddress, XNORMALIZE_CONTROL_ADDR_GIE, 0);
}

void XNormalize_InterruptEnable(XNormalize *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XNormalize_ReadReg(InstancePtr->Control_BaseAddress, XNORMALIZE_CONTROL_ADDR_IER);
    XNormalize_WriteReg(InstancePtr->Control_BaseAddress, XNORMALIZE_CONTROL_ADDR_IER, Register | Mask);
}

void XNormalize_InterruptDisable(XNormalize *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XNormalize_ReadReg(InstancePtr->Control_BaseAddress, XNORMALIZE_CONTROL_ADDR_IER);
    XNormalize_WriteReg(InstancePtr->Control_BaseAddress, XNORMALIZE_CONTROL_ADDR_IER, Register & (~Mask));
}

void XNormalize_InterruptClear(XNormalize *InstancePtr, u32 Mask) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XNormalize_WriteReg(InstancePtr->Control_BaseAddress, XNORMALIZE_CONTROL_ADDR_ISR, Mask);
}

u32 XNormalize_InterruptGetEnabled(XNormalize *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XNormalize_ReadReg(InstancePtr->Control_BaseAddress, XNORMALIZE_CONTROL_ADDR_IER);
}

u32 XNormalize_InterruptGetStatus(XNormalize *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XNormalize_ReadReg(InstancePtr->Control_BaseAddress, XNORMALIZE_CONTROL_ADDR_ISR);
}

