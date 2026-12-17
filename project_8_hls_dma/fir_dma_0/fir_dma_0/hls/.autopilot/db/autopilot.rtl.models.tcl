set SynModuleInfo {
  {SRCNAME fir_filter MODELNAME fir_filter RTLNAME fir_filter IS_TOP 1
    SUBMODULES {
      {MODELNAME fir_filter_am_addmul_16s_16s_7ns_25_4_1 RTLNAME fir_filter_am_addmul_16s_16s_7ns_25_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME fir_filter_ama_addmuladd_16s_16s_7ns_21s_25_4_1 RTLNAME fir_filter_ama_addmuladd_16s_16s_7ns_21s_25_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME fir_filter_ama_addmuladd_16s_16s_7ns_25s_25_4_1 RTLNAME fir_filter_ama_addmuladd_16s_16s_7ns_25s_25_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME fir_filter_ama_addmuladd_17s_17s_8ns_25s_26_4_1 RTLNAME fir_filter_ama_addmuladd_17s_17s_8ns_25s_26_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME fir_filter_regslice_both RTLNAME fir_filter_regslice_both BINDTYPE interface TYPE adapter IMPL reg_slice}
    }
  }
}
