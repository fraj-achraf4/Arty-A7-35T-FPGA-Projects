// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2024.2 (64-bit)
// Tool Version Limit: 2024.11
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
#ifndef __linux__

#include "xstatus.h"
#ifdef SDT
#include "xparameters.h"
#endif
#include "xdotproduct.h"

extern XDotproduct_Config XDotproduct_ConfigTable[];

#ifdef SDT
XDotproduct_Config *XDotproduct_LookupConfig(UINTPTR BaseAddress) {
	XDotproduct_Config *ConfigPtr = NULL;

	int Index;

	for (Index = (u32)0x0; XDotproduct_ConfigTable[Index].Name != NULL; Index++) {
		if (!BaseAddress || XDotproduct_ConfigTable[Index].Control_BaseAddress == BaseAddress) {
			ConfigPtr = &XDotproduct_ConfigTable[Index];
			break;
		}
	}

	return ConfigPtr;
}

int XDotproduct_Initialize(XDotproduct *InstancePtr, UINTPTR BaseAddress) {
	XDotproduct_Config *ConfigPtr;

	Xil_AssertNonvoid(InstancePtr != NULL);

	ConfigPtr = XDotproduct_LookupConfig(BaseAddress);
	if (ConfigPtr == NULL) {
		InstancePtr->IsReady = 0;
		return (XST_DEVICE_NOT_FOUND);
	}

	return XDotproduct_CfgInitialize(InstancePtr, ConfigPtr);
}
#else
XDotproduct_Config *XDotproduct_LookupConfig(u16 DeviceId) {
	XDotproduct_Config *ConfigPtr = NULL;

	int Index;

	for (Index = 0; Index < XPAR_XDOTPRODUCT_NUM_INSTANCES; Index++) {
		if (XDotproduct_ConfigTable[Index].DeviceId == DeviceId) {
			ConfigPtr = &XDotproduct_ConfigTable[Index];
			break;
		}
	}

	return ConfigPtr;
}

int XDotproduct_Initialize(XDotproduct *InstancePtr, u16 DeviceId) {
	XDotproduct_Config *ConfigPtr;

	Xil_AssertNonvoid(InstancePtr != NULL);

	ConfigPtr = XDotproduct_LookupConfig(DeviceId);
	if (ConfigPtr == NULL) {
		InstancePtr->IsReady = 0;
		return (XST_DEVICE_NOT_FOUND);
	}

	return XDotproduct_CfgInitialize(InstancePtr, ConfigPtr);
}
#endif

#endif

