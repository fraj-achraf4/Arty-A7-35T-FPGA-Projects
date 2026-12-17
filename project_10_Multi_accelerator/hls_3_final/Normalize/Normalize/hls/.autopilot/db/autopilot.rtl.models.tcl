set SynModuleInfo {
  {SRCNAME normalize MODELNAME normalize RTLNAME normalize IS_TOP 1
    SUBMODULES {
      {MODELNAME normalize_fsub_32ns_32ns_32_7_full_dsp_1 RTLNAME normalize_fsub_32ns_32ns_32_7_full_dsp_1 BINDTYPE op TYPE fsub IMPL fulldsp LATENCY 6 ALLOW_PRAGMA 1}
      {MODELNAME normalize_fdiv_32ns_32ns_32_16_no_dsp_1 RTLNAME normalize_fdiv_32ns_32ns_32_16_no_dsp_1 BINDTYPE op TYPE fdiv IMPL fabric LATENCY 15 ALLOW_PRAGMA 1}
      {MODELNAME normalize_control_s_axi RTLNAME normalize_control_s_axi BINDTYPE interface TYPE interface_s_axilite}
      {MODELNAME normalize_regslice_both RTLNAME normalize_regslice_both BINDTYPE interface TYPE adapter IMPL reg_slice}
      {MODELNAME normalize_flow_control_loop_pipe RTLNAME normalize_flow_control_loop_pipe BINDTYPE interface TYPE internal_upc_flow_control INSTNAME normalize_flow_control_loop_pipe_U}
    }
  }
}
