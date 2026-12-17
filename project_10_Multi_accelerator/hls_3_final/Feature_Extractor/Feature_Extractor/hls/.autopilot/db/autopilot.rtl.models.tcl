set SynModuleInfo {
  {SRCNAME dotproduct_Pipeline_VITIS_LOOP_15_1 MODELNAME dotproduct_Pipeline_VITIS_LOOP_15_1 RTLNAME dotproduct_dotproduct_Pipeline_VITIS_LOOP_15_1
    SUBMODULES {
      {MODELNAME dotproduct_fadd_32ns_32ns_32_6_no_dsp_1 RTLNAME dotproduct_fadd_32ns_32ns_32_6_no_dsp_1 BINDTYPE op TYPE fadd IMPL fabric LATENCY 5 ALLOW_PRAGMA 1}
      {MODELNAME dotproduct_fmul_32ns_32ns_32_4_max_dsp_1 RTLNAME dotproduct_fmul_32ns_32ns_32_4_max_dsp_1 BINDTYPE op TYPE fmul IMPL maxdsp LATENCY 3 ALLOW_PRAGMA 1}
      {MODELNAME dotproduct_sparsemux_9_2_32_1_1 RTLNAME dotproduct_sparsemux_9_2_32_1_1 BINDTYPE op TYPE sparsemux IMPL compactencoding_dontcare}
      {MODELNAME dotproduct_flow_control_loop_pipe_sequential_init RTLNAME dotproduct_flow_control_loop_pipe_sequential_init BINDTYPE interface TYPE internal_upc_flow_control INSTNAME dotproduct_flow_control_loop_pipe_sequential_init_U}
    }
  }
  {SRCNAME dotproduct MODELNAME dotproduct RTLNAME dotproduct IS_TOP 1
    SUBMODULES {
      {MODELNAME dotproduct_control_s_axi RTLNAME dotproduct_control_s_axi BINDTYPE interface TYPE interface_s_axilite}
      {MODELNAME dotproduct_regslice_both RTLNAME dotproduct_regslice_both BINDTYPE interface TYPE adapter IMPL reg_slice}
    }
  }
}
