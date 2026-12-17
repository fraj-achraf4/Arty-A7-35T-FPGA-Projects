set SynModuleInfo {
  {SRCNAME argmax_Pipeline_VITIS_LOOP_13_1 MODELNAME argmax_Pipeline_VITIS_LOOP_13_1 RTLNAME argmax_argmax_Pipeline_VITIS_LOOP_13_1
    SUBMODULES {
      {MODELNAME argmax_fcmp_32ns_32ns_1_2_no_dsp_1 RTLNAME argmax_fcmp_32ns_32ns_1_2_no_dsp_1 BINDTYPE op TYPE fcmp IMPL auto LATENCY 1 ALLOW_PRAGMA 1}
      {MODELNAME argmax_flow_control_loop_pipe_sequential_init RTLNAME argmax_flow_control_loop_pipe_sequential_init BINDTYPE interface TYPE internal_upc_flow_control INSTNAME argmax_flow_control_loop_pipe_sequential_init_U}
    }
  }
  {SRCNAME argmax MODELNAME argmax RTLNAME argmax IS_TOP 1
    SUBMODULES {
      {MODELNAME argmax_control_s_axi RTLNAME argmax_control_s_axi BINDTYPE interface TYPE interface_s_axilite}
      {MODELNAME argmax_regslice_both RTLNAME argmax_regslice_both BINDTYPE interface TYPE adapter IMPL reg_slice}
    }
  }
}
