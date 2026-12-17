# ==============================================================
# Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2024.2 (64-bit)
# Tool Version Limit: 2024.11
# Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
# Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
# 
# ==============================================================
source -notrace "C:/Users/fraj/Vitis/2024.2/common/scripts/ipxhls.tcl"
set ip_dir "C:/project_test_vivado/projet_hls_dma/fir_filter/fir_filtre/hls/impl/ip"
set data_file "C:/project_test_vivado/projet_hls_dma/fir_filter/fir_filtre/hls/hls_data.json"
set ip_types "vitis sysgen"
if { [catch {::ipx::utils::package_hls_ip $ip_dir $data_file $ip_types } res] } {
  puts "Caught error:\n$::errorInfo"
  error $res
}
