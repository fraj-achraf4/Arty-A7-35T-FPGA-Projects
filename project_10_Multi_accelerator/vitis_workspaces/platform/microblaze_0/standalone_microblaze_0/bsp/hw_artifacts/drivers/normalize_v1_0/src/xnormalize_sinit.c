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
#include "xnormalize.h"

extern XNormalize_Config XNormalize_ConfigTable[];

#ifdef SDT
XNormalize_Config *XNormalize_LookupConfig(UINTPTR BaseAddress) {
	XNormalize_Config *ConfigPtr = NULL;

	int Index;

	for (Index = (u32)0x0; XNormalize_ConfigTable[Index].Name != NULL; Index++) {
		if (!BaseAddress || XNormalize_ConfigTable[Index].Control_BaseAddress == BaseAddress) {
			ConfigPtr = &XNormalize_ConfigTable[Index];
			break;
		}
	}

	return ConfigPtr;
}

int XNormalize_Initialize(XNormalize *InstancePtr, UINTPTR BaseAddress) {
	XNormalize_Config *ConfigPtr;

	Xil_AssertNonvoid(InstancePtr != NULL);

	ConfigPtr = XNormalize_LookupConfig(BaseAddress);
	if (ConfigPtr == NULL) {
		InstancePtr->IsReady = 0;
		return (XST_DEVICE_NOT_FOUND);
	}

	return XNormalize_CfgInitialize(InstancePtr, ConfigPtr);
}
#else
XNormalize_Config *XNormalize_LookupConfig(u16 DeviceId) {
	XNormalize_Config *ConfigPtr = NULL;

	int Index;

	for (Index = 0; Index < XPAR_XNORMALIZE_NUM_INSTANCES; Index++) {
		if (XNormalize_ConfigTable[Index].DeviceId == DeviceId) {
			ConfigPtr = &XNormalize_ConfigTable[Index];
			break;
		}
	}

	return ConfigPtr;
}

int XNormalize_Initialize(XNormalize *InstancePtr, u16 DeviceId) {
	XNormalize_Config *ConfigPtr;

	Xil_AssertNonvoid(InstancePtr != NULL);

	ConfigPtr = XNormalize_LookupConfig(DeviceId);
	if (ConfigPtr == NULL) {
		InstancePtr->IsReady = 0;
		return (XST_DEVICE_NOT_FOUND);
	}

	return XNormalize_CfgInitialize(InstancePtr, ConfigPtr);
}
#endif

#endif

