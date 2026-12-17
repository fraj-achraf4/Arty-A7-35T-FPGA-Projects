// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2024.2 (64-bit)
// Tool Version Limit: 2024.11
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
/***************************** Include Files *********************************/
#include "xargmax.h"

/************************** Function Implementation *************************/
#ifndef __linux__
int XArgmax_CfgInitialize(XArgmax *InstancePtr, XArgmax_Config *ConfigPtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(ConfigPtr != NULL);

    InstancePtr->Control_BaseAddress = ConfigPtr->Control_BaseAddress;
    InstancePtr->IsReady = XIL_COMPONENT_IS_READY;

    return XST_SUCCESS;
}
#endif

void XArgmax_Start(XArgmax *InstancePtr) {
    u32 Data;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XArgmax_ReadReg(InstancePtr->Control_BaseAddress, XARGMAX_CONTROL_ADDR_AP_CTRL) & 0x80;
    XArgmax_WriteReg(InstancePtr->Control_BaseAddress, XARGMAX_CONTROL_ADDR_AP_CTRL, Data | 0x01);
}

u32 XArgmax_IsDone(XArgmax *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XArgmax_ReadReg(InstancePtr->Control_BaseAddress, XARGMAX_CONTROL_ADDR_AP_CTRL);
    return (Data >> 1) & 0x1;
}

u32 XArgmax_IsIdle(XArgmax *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XArgmax_ReadReg(InstancePtr->Control_BaseAddress, XARGMAX_CONTROL_ADDR_AP_CTRL);
    return (Data >> 2) & 0x1;
}

u32 XArgmax_IsReady(XArgmax *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XArgmax_ReadReg(InstancePtr->Control_BaseAddress, XARGMAX_CONTROL_ADDR_AP_CTRL);
    // check ap_start to see if the pcore is ready for next input
    return !(Data & 0x1);
}

void XArgmax_EnableAutoRestart(XArgmax *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XArgmax_WriteReg(InstancePtr->Control_BaseAddress, XARGMAX_CONTROL_ADDR_AP_CTRL, 0x80);
}

void XArgmax_DisableAutoRestart(XArgmax *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XArgmax_WriteReg(InstancePtr->Control_BaseAddress, XARGMAX_CONTROL_ADDR_AP_CTRL, 0);
}

void XArgmax_Set_N(XArgmax *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XArgmax_WriteReg(InstancePtr->Control_BaseAddress, XARGMAX_CONTROL_ADDR_N_DATA, Data);
}

u32 XArgmax_Get_N(XArgmax *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XArgmax_ReadReg(InstancePtr->Control_BaseAddress, XARGMAX_CONTROL_ADDR_N_DATA);
    return Data;
}

void XArgmax_InterruptGlobalEnable(XArgmax *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XArgmax_WriteReg(InstancePtr->Control_BaseAddress, XARGMAX_CONTROL_ADDR_GIE, 1);
}

void XArgmax_InterruptGlobalDisable(XArgmax *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XArgmax_WriteReg(InstancePtr->Control_BaseAddress, XARGMAX_CONTROL_ADDR_GIE, 0);
}

void XArgmax_InterruptEnable(XArgmax *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XArgmax_ReadReg(InstancePtr->Control_BaseAddress, XARGMAX_CONTROL_ADDR_IER);
    XArgmax_WriteReg(InstancePtr->Control_BaseAddress, XARGMAX_CONTROL_ADDR_IER, Register | Mask);
}

void XArgmax_InterruptDisable(XArgmax *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XArgmax_ReadReg(InstancePtr->Control_BaseAddress, XARGMAX_CONTROL_ADDR_IER);
    XArgmax_WriteReg(InstancePtr->Control_BaseAddress, XARGMAX_CONTROL_ADDR_IER, Register & (~Mask));
}

void XArgmax_InterruptClear(XArgmax *InstancePtr, u32 Mask) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XArgmax_WriteReg(InstancePtr->Control_BaseAddress, XARGMAX_CONTROL_ADDR_ISR, Mask);
}

u32 XArgmax_InterruptGetEnabled(XArgmax *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XArgmax_ReadReg(InstancePtr->Control_BaseAddress, XARGMAX_CONTROL_ADDR_IER);
}

u32 XArgmax_InterruptGetStatus(XArgmax *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XArgmax_ReadReg(InstancePtr->Control_BaseAddress, XARGMAX_CONTROL_ADDR_ISR);
}

