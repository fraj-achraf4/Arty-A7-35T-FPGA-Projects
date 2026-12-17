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
#include "xargmax.h"

extern XArgmax_Config XArgmax_ConfigTable[];

#ifdef SDT
XArgmax_Config *XArgmax_LookupConfig(UINTPTR BaseAddress) {
	XArgmax_Config *ConfigPtr = NULL;

	int Index;

	for (Index = (u32)0x0; XArgmax_ConfigTable[Index].Name != NULL; Index++) {
		if (!BaseAddress || XArgmax_ConfigTable[Index].Control_BaseAddress == BaseAddress) {
			ConfigPtr = &XArgmax_ConfigTable[Index];
			break;
		}
	}

	return ConfigPtr;
}

int XArgmax_Initialize(XArgmax *InstancePtr, UINTPTR BaseAddress) {
	XArgmax_Config *ConfigPtr;

	Xil_AssertNonvoid(InstancePtr != NULL);

	ConfigPtr = XArgmax_LookupConfig(BaseAddress);
	if (ConfigPtr == NULL) {
		InstancePtr->IsReady = 0;
		return (XST_DEVICE_NOT_FOUND);
	}

	return XArgmax_CfgInitialize(InstancePtr, ConfigPtr);
}
#else
XArgmax_Config *XArgmax_LookupConfig(u16 DeviceId) {
	XArgmax_Config *ConfigPtr = NULL;

	int Index;

	for (Index = 0; Index < XPAR_XARGMAX_NUM_INSTANCES; Index++) {
		if (XArgmax_ConfigTable[Index].DeviceId == DeviceId) {
			ConfigPtr = &XArgmax_ConfigTable[Index];
			break;
		}
	}

	return ConfigPtr;
}

int XArgmax_Initialize(XArgmax *InstancePtr, u16 DeviceId) {
	XArgmax_Config *ConfigPtr;

	Xil_AssertNonvoid(InstancePtr != NULL);

	ConfigPtr = XArgmax_LookupConfig(DeviceId);
	if (ConfigPtr == NULL) {
		InstancePtr->IsReady = 0;
		return (XST_DEVICE_NOT_FOUND);
	}

	return XArgmax_CfgInitialize(InstancePtr, ConfigPtr);
}
#endif

#endif

