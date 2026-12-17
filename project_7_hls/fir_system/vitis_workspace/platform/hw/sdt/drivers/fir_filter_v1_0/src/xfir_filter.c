// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2024.2 (64-bit)
// Tool Version Limit: 2024.11
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
/***************************** Include Files *********************************/
#include "xfir_filter.h"

/************************** Function Implementation *************************/
#ifndef __linux__
int XFir_filter_CfgInitialize(XFir_filter *InstancePtr, XFir_filter_Config *ConfigPtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(ConfigPtr != NULL);

    InstancePtr->Ctrl_BaseAddress = ConfigPtr->Ctrl_BaseAddress;
    InstancePtr->IsReady = XIL_COMPONENT_IS_READY;

    return XST_SUCCESS;
}
#endif

void XFir_filter_Start(XFir_filter *InstancePtr) {
    u32 Data;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XFir_filter_ReadReg(InstancePtr->Ctrl_BaseAddress, XFIR_FILTER_CTRL_ADDR_AP_CTRL) & 0x80;
    XFir_filter_WriteReg(InstancePtr->Ctrl_BaseAddress, XFIR_FILTER_CTRL_ADDR_AP_CTRL, Data | 0x01);
}

u32 XFir_filter_IsDone(XFir_filter *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XFir_filter_ReadReg(InstancePtr->Ctrl_BaseAddress, XFIR_FILTER_CTRL_ADDR_AP_CTRL);
    return (Data >> 1) & 0x1;
}

u32 XFir_filter_IsIdle(XFir_filter *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XFir_filter_ReadReg(InstancePtr->Ctrl_BaseAddress, XFIR_FILTER_CTRL_ADDR_AP_CTRL);
    return (Data >> 2) & 0x1;
}

u32 XFir_filter_IsReady(XFir_filter *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XFir_filter_ReadReg(InstancePtr->Ctrl_BaseAddress, XFIR_FILTER_CTRL_ADDR_AP_CTRL);
    // check ap_start to see if the pcore is ready for next input
    return !(Data & 0x1);
}

void XFir_filter_EnableAutoRestart(XFir_filter *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XFir_filter_WriteReg(InstancePtr->Ctrl_BaseAddress, XFIR_FILTER_CTRL_ADDR_AP_CTRL, 0x80);
}

void XFir_filter_DisableAutoRestart(XFir_filter *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XFir_filter_WriteReg(InstancePtr->Ctrl_BaseAddress, XFIR_FILTER_CTRL_ADDR_AP_CTRL, 0);
}

void XFir_filter_Set_x(XFir_filter *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XFir_filter_WriteReg(InstancePtr->Ctrl_BaseAddress, XFIR_FILTER_CTRL_ADDR_X_DATA, Data);
}

u32 XFir_filter_Get_x(XFir_filter *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XFir_filter_ReadReg(InstancePtr->Ctrl_BaseAddress, XFIR_FILTER_CTRL_ADDR_X_DATA);
    return Data;
}

u32 XFir_filter_Get_y(XFir_filter *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XFir_filter_ReadReg(InstancePtr->Ctrl_BaseAddress, XFIR_FILTER_CTRL_ADDR_Y_DATA);
    return Data;
}

u32 XFir_filter_Get_y_vld(XFir_filter *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XFir_filter_ReadReg(InstancePtr->Ctrl_BaseAddress, XFIR_FILTER_CTRL_ADDR_Y_CTRL);
    return Data & 0x1;
}

void XFir_filter_InterruptGlobalEnable(XFir_filter *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XFir_filter_WriteReg(InstancePtr->Ctrl_BaseAddress, XFIR_FILTER_CTRL_ADDR_GIE, 1);
}

void XFir_filter_InterruptGlobalDisable(XFir_filter *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XFir_filter_WriteReg(InstancePtr->Ctrl_BaseAddress, XFIR_FILTER_CTRL_ADDR_GIE, 0);
}

void XFir_filter_InterruptEnable(XFir_filter *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XFir_filter_ReadReg(InstancePtr->Ctrl_BaseAddress, XFIR_FILTER_CTRL_ADDR_IER);
    XFir_filter_WriteReg(InstancePtr->Ctrl_BaseAddress, XFIR_FILTER_CTRL_ADDR_IER, Register | Mask);
}

void XFir_filter_InterruptDisable(XFir_filter *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XFir_filter_ReadReg(InstancePtr->Ctrl_BaseAddress, XFIR_FILTER_CTRL_ADDR_IER);
    XFir_filter_WriteReg(InstancePtr->Ctrl_BaseAddress, XFIR_FILTER_CTRL_ADDR_IER, Register & (~Mask));
}

void XFir_filter_InterruptClear(XFir_filter *InstancePtr, u32 Mask) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XFir_filter_WriteReg(InstancePtr->Ctrl_BaseAddress, XFIR_FILTER_CTRL_ADDR_ISR, Mask);
}

u32 XFir_filter_InterruptGetEnabled(XFir_filter *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XFir_filter_ReadReg(InstancePtr->Ctrl_BaseAddress, XFIR_FILTER_CTRL_ADDR_IER);
}

u32 XFir_filter_InterruptGetStatus(XFir_filter *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XFir_filter_ReadReg(InstancePtr->Ctrl_BaseAddress, XFIR_FILTER_CTRL_ADDR_ISR);
}

