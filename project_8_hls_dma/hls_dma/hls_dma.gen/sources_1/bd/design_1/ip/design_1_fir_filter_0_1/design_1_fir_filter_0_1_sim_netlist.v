// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
// Date        : Wed May 13 17:20:39 2026
// Host        : DESKTOP-2F8F5S8 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top design_1_fir_filter_0_1 -prefix
//               design_1_fir_filter_0_1_ design_1_fir_filter_0_1_sim_netlist.v
// Design      : design_1_fir_filter_0_1
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35ticsg324-1L
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_fir_filter_0_1,fir_filter,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "HLS" *) 
(* X_CORE_INFO = "fir_filter,Vivado 2024.2" *) (* hls_module = "yes" *) 
(* NotValidForBitStream *)
module design_1_fir_filter_0_1
   (ap_clk,
    ap_rst_n,
    in_stream_TDATA,
    in_stream_TKEEP,
    in_stream_TLAST,
    in_stream_TREADY,
    in_stream_TSTRB,
    in_stream_TVALID,
    out_stream_TDATA,
    out_stream_TKEEP,
    out_stream_TLAST,
    out_stream_TREADY,
    out_stream_TSTRB,
    out_stream_TVALID);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 ap_clk CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME ap_clk, ASSOCIATED_BUSIF in_stream:out_stream, ASSOCIATED_RESET ap_rst_n, FREQ_HZ 81247969, FREQ_TOLERANCE_HZ 0, PHASE 0, CLK_DOMAIN design_1_mig_7series_0_0_ui_clk, INSERT_VIP 0" *) input ap_clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 ap_rst_n RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME ap_rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input ap_rst_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 in_stream TDATA" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME in_stream, TUSER_WIDTH 0, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 1, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 81247969, PHASE 0, CLK_DOMAIN design_1_mig_7series_0_0_ui_clk, LAYERED_METADATA undef, INSERT_VIP 0" *) input [31:0]in_stream_TDATA;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 in_stream TKEEP" *) input [3:0]in_stream_TKEEP;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 in_stream TLAST" *) input [0:0]in_stream_TLAST;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 in_stream TREADY" *) output in_stream_TREADY;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 in_stream TSTRB" *) input [3:0]in_stream_TSTRB;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 in_stream TVALID" *) input in_stream_TVALID;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 out_stream TDATA" *) (* X_INTERFACE_MODE = "master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME out_stream, TUSER_WIDTH 0, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 1, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 81247969, PHASE 0, CLK_DOMAIN design_1_mig_7series_0_0_ui_clk, LAYERED_METADATA undef, INSERT_VIP 0" *) output [31:0]out_stream_TDATA;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 out_stream TKEEP" *) output [3:0]out_stream_TKEEP;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 out_stream TLAST" *) output [0:0]out_stream_TLAST;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 out_stream TREADY" *) input out_stream_TREADY;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 out_stream TSTRB" *) output [3:0]out_stream_TSTRB;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 out_stream TVALID" *) output out_stream_TVALID;

  wire ap_clk;
  wire ap_rst_n;
  wire [31:0]in_stream_TDATA;
  wire [0:0]in_stream_TLAST;
  wire in_stream_TREADY;
  wire in_stream_TVALID;
  wire [31:0]out_stream_TDATA;
  wire [3:0]out_stream_TKEEP;
  wire [0:0]out_stream_TLAST;
  wire out_stream_TREADY;
  wire [3:0]out_stream_TSTRB;
  wire out_stream_TVALID;

  (* SDX_KERNEL = "true" *) 
  (* SDX_KERNEL_SYNTH_INST = "inst" *) 
  (* SDX_KERNEL_TYPE = "hls" *) 
  (* ap_ST_fsm_state1 = "7'b0000001" *) 
  (* ap_ST_fsm_state2 = "7'b0000010" *) 
  (* ap_ST_fsm_state3 = "7'b0000100" *) 
  (* ap_ST_fsm_state4 = "7'b0001000" *) 
  (* ap_ST_fsm_state5 = "7'b0010000" *) 
  (* ap_ST_fsm_state6 = "7'b0100000" *) 
  (* ap_ST_fsm_state7 = "7'b1000000" *) 
  design_1_fir_filter_0_1_fir_filter inst
       (.ap_clk(ap_clk),
        .ap_rst_n(ap_rst_n),
        .in_stream_TDATA({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,in_stream_TDATA[5:0]}),
        .in_stream_TKEEP({1'b0,1'b0,1'b0,1'b0}),
        .in_stream_TLAST(in_stream_TLAST),
        .in_stream_TREADY(in_stream_TREADY),
        .in_stream_TSTRB({1'b0,1'b0,1'b0,1'b0}),
        .in_stream_TVALID(in_stream_TVALID),
        .out_stream_TDATA(out_stream_TDATA),
        .out_stream_TKEEP(out_stream_TKEEP),
        .out_stream_TLAST(out_stream_TLAST),
        .out_stream_TREADY(out_stream_TREADY),
        .out_stream_TSTRB(out_stream_TSTRB),
        .out_stream_TVALID(out_stream_TVALID));
endmodule

(* ap_ST_fsm_state1 = "7'b0000001" *) (* ap_ST_fsm_state2 = "7'b0000010" *) (* ap_ST_fsm_state3 = "7'b0000100" *) 
(* ap_ST_fsm_state4 = "7'b0001000" *) (* ap_ST_fsm_state5 = "7'b0010000" *) (* ap_ST_fsm_state6 = "7'b0100000" *) 
(* ap_ST_fsm_state7 = "7'b1000000" *) (* hls_module = "yes" *) 
module design_1_fir_filter_0_1_fir_filter
   (ap_clk,
    ap_rst_n,
    in_stream_TDATA,
    in_stream_TVALID,
    in_stream_TREADY,
    in_stream_TKEEP,
    in_stream_TSTRB,
    in_stream_TLAST,
    out_stream_TDATA,
    out_stream_TVALID,
    out_stream_TREADY,
    out_stream_TKEEP,
    out_stream_TSTRB,
    out_stream_TLAST);
  input ap_clk;
  input ap_rst_n;
  input [31:0]in_stream_TDATA;
  input in_stream_TVALID;
  output in_stream_TREADY;
  input [3:0]in_stream_TKEEP;
  input [3:0]in_stream_TSTRB;
  input [0:0]in_stream_TLAST;
  output [31:0]out_stream_TDATA;
  output out_stream_TVALID;
  input out_stream_TREADY;
  output [3:0]out_stream_TKEEP;
  output [3:0]out_stream_TSTRB;
  output [0:0]out_stream_TLAST;

  wire [22:13]add_ln32_3_fu_499_p2;
  wire \add_ln32_3_reg_624[12]_i_2_n_0 ;
  wire \add_ln32_3_reg_624[12]_i_3_n_0 ;
  wire \add_ln32_3_reg_624[12]_i_4_n_0 ;
  wire \add_ln32_3_reg_624[12]_i_5_n_0 ;
  wire \add_ln32_3_reg_624[12]_i_6_n_0 ;
  wire \add_ln32_3_reg_624[12]_i_7_n_0 ;
  wire \add_ln32_3_reg_624[12]_i_8_n_0 ;
  wire \add_ln32_3_reg_624[18]_i_10_n_0 ;
  wire \add_ln32_3_reg_624[18]_i_11_n_0 ;
  wire \add_ln32_3_reg_624[18]_i_12_n_0 ;
  wire \add_ln32_3_reg_624[18]_i_13_n_0 ;
  wire \add_ln32_3_reg_624[18]_i_2_n_0 ;
  wire \add_ln32_3_reg_624[18]_i_3_n_0 ;
  wire \add_ln32_3_reg_624[18]_i_4_n_0 ;
  wire \add_ln32_3_reg_624[18]_i_5_n_0 ;
  wire \add_ln32_3_reg_624[18]_i_6_n_0 ;
  wire \add_ln32_3_reg_624[18]_i_7_n_0 ;
  wire \add_ln32_3_reg_624[18]_i_8_n_0 ;
  wire \add_ln32_3_reg_624[18]_i_9_n_0 ;
  wire \add_ln32_3_reg_624[22]_i_10_n_0 ;
  wire \add_ln32_3_reg_624[22]_i_11_n_0 ;
  wire \add_ln32_3_reg_624[22]_i_12_n_0 ;
  wire \add_ln32_3_reg_624[22]_i_13_n_0 ;
  wire \add_ln32_3_reg_624[22]_i_14_n_0 ;
  wire \add_ln32_3_reg_624[22]_i_15_n_0 ;
  wire \add_ln32_3_reg_624[22]_i_16_n_0 ;
  wire \add_ln32_3_reg_624[22]_i_17_n_0 ;
  wire \add_ln32_3_reg_624[22]_i_2_n_0 ;
  wire \add_ln32_3_reg_624[22]_i_3_n_0 ;
  wire \add_ln32_3_reg_624[22]_i_4_n_0 ;
  wire \add_ln32_3_reg_624[22]_i_5_n_0 ;
  wire \add_ln32_3_reg_624[22]_i_6_n_0 ;
  wire \add_ln32_3_reg_624[22]_i_7_n_0 ;
  wire \add_ln32_3_reg_624[22]_i_9_n_0 ;
  wire \add_ln32_3_reg_624_reg[12]_i_1_n_0 ;
  wire \add_ln32_3_reg_624_reg[12]_i_1_n_1 ;
  wire \add_ln32_3_reg_624_reg[12]_i_1_n_2 ;
  wire \add_ln32_3_reg_624_reg[12]_i_1_n_3 ;
  wire \add_ln32_3_reg_624_reg[12]_i_1_n_4 ;
  wire \add_ln32_3_reg_624_reg[12]_i_1_n_5 ;
  wire \add_ln32_3_reg_624_reg[12]_i_1_n_6 ;
  wire \add_ln32_3_reg_624_reg[12]_i_1_n_7 ;
  wire \add_ln32_3_reg_624_reg[18]_i_1_n_0 ;
  wire \add_ln32_3_reg_624_reg[18]_i_1_n_1 ;
  wire \add_ln32_3_reg_624_reg[18]_i_1_n_2 ;
  wire \add_ln32_3_reg_624_reg[18]_i_1_n_3 ;
  wire \add_ln32_3_reg_624_reg[22]_i_1_n_1 ;
  wire \add_ln32_3_reg_624_reg[22]_i_1_n_2 ;
  wire \add_ln32_3_reg_624_reg[22]_i_1_n_3 ;
  wire \add_ln32_3_reg_624_reg[22]_i_8_n_2 ;
  wire \add_ln32_3_reg_624_reg[22]_i_8_n_3 ;
  wire \add_ln32_3_reg_624_reg[22]_i_8_n_6 ;
  wire \add_ln32_3_reg_624_reg[22]_i_8_n_7 ;
  wire \add_ln32_3_reg_624_reg_n_0_[12] ;
  wire \add_ln32_3_reg_624_reg_n_0_[13] ;
  wire \add_ln32_3_reg_624_reg_n_0_[14] ;
  wire \add_ln32_3_reg_624_reg_n_0_[15] ;
  wire \add_ln32_3_reg_624_reg_n_0_[16] ;
  wire \add_ln32_3_reg_624_reg_n_0_[17] ;
  wire \add_ln32_3_reg_624_reg_n_0_[18] ;
  wire \add_ln32_3_reg_624_reg_n_0_[19] ;
  wire \add_ln32_3_reg_624_reg_n_0_[20] ;
  wire \add_ln32_3_reg_624_reg_n_0_[21] ;
  wire \add_ln32_3_reg_624_reg_n_0_[22] ;
  wire [24:12]add_ln32_4_fu_511_p2;
  wire [24:0]add_ln32_4_reg_634;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_0;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_1;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_10;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_11;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_12;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_13;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_14;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_15;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_16;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_17;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_18;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_19;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_2;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_20;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_21;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_22;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_23;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_24;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_25;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_26;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_27;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_28;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_29;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_3;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_30;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_31;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_32;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_33;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_34;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_35;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_36;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_37;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_38;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_39;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_4;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_40;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_41;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_42;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_43;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_44;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_45;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_46;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_47;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_5;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_6;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_7;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_8;
  wire am_addmul_16s_16s_7ns_25_4_1_U1_n_9;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_0;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_1;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_10;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_11;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_12;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_13;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_14;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_15;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_16;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_17;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_18;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_19;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_2;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_20;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_21;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_22;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_23;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_24;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_3;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_4;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_5;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_6;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_7;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_8;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_9;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_13;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_14;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_15;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_16;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_17;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_18;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_19;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_20;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_21;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_22;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_23;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_24;
  wire ap_CS_fsm_state1;
  wire ap_CS_fsm_state2;
  wire ap_CS_fsm_state3;
  wire ap_CS_fsm_state4;
  wire ap_CS_fsm_state5;
  wire ap_CS_fsm_state6;
  wire ap_CS_fsm_state7;
  wire [6:0]ap_NS_fsm;
  wire ap_clk;
  wire ap_rst_n;
  wire ap_rst_n_inv;
  wire curr_pkt_last_reg_574;
  wire [5:0]fir_filter_stream_stream_axis_0_shift_reg_1_reg;
  wire [5:0]fir_filter_stream_stream_axis_0_shift_reg_2_reg;
  wire [5:0]fir_filter_stream_stream_axis_0_shift_reg_3_reg;
  wire [5:0]fir_filter_stream_stream_axis_0_shift_reg_4_load_reg_602_reg;
  wire [5:0]fir_filter_stream_stream_axis_0_shift_reg_4_reg;
  wire [5:0]fir_filter_stream_stream_axis_0_shift_reg_5_load_reg_590_reg;
  wire [5:0]fir_filter_stream_stream_axis_0_shift_reg_5_reg;
  wire [5:0]fir_filter_stream_stream_axis_0_shift_reg_6_reg;
  wire [5:0]fir_filter_stream_stream_axis_0_shift_reg_7_reg;
  wire [5:0]fir_filter_stream_stream_axis_0_shift_reg_8_reg;
  wire [5:0]fir_filter_stream_stream_axis_0_shift_reg_9_reg;
  wire [5:0]fir_filter_stream_stream_axis_0_shift_reg_reg;
  wire grp_fu_533_ce;
  wire grp_fu_563_ce;
  wire [31:0]in_stream_TDATA;
  wire [0:0]in_stream_TLAST;
  wire in_stream_TREADY;
  wire in_stream_TREADY_int_regslice;
  wire in_stream_TVALID;
  wire in_stream_TVALID_int_regslice;
  wire load_p2;
  wire [30:0]\^out_stream_TDATA ;
  wire [26:0]out_stream_TDATA_int_regslice;
  wire [0:0]out_stream_TLAST;
  wire out_stream_TREADY;
  wire out_stream_TREADY_int_regslice;
  wire [2:2]\^out_stream_TSTRB ;
  wire out_stream_TVALID;
  wire [6:0]p_0_in;
  wire [15:10]p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_10_fu_391_p1;
  wire [5:0]p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg;
  wire [5:0]p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_2_reg;
  wire [5:0]p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_3_reg;
  wire [5:0]p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_4_reg;
  wire [5:0]p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg;
  wire [5:0]p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_8_reg_584_reg;
  wire p_shl24_fu_437_p10;
  wire p_shl27_fu_413_p10;
  wire regslice_both_in_stream_V_data_V_U_n_10;
  wire regslice_both_in_stream_V_data_V_U_n_5;
  wire regslice_both_in_stream_V_data_V_U_n_6;
  wire regslice_both_in_stream_V_data_V_U_n_7;
  wire regslice_both_in_stream_V_data_V_U_n_8;
  wire regslice_both_in_stream_V_data_V_U_n_9;
  wire regslice_both_in_stream_V_last_V_U_n_0;
  wire \tmp10_reg_608[13]_i_2_n_0 ;
  wire \tmp10_reg_608[13]_i_3_n_0 ;
  wire \tmp10_reg_608[13]_i_4_n_0 ;
  wire \tmp10_reg_608[13]_i_5_n_0 ;
  wire \tmp10_reg_608[13]_i_6_n_0 ;
  wire \tmp10_reg_608[13]_i_7_n_0 ;
  wire \tmp10_reg_608[13]_i_8_n_0 ;
  wire \tmp10_reg_608[16]_i_2_n_0 ;
  wire \tmp10_reg_608[16]_i_3_n_0 ;
  wire \tmp10_reg_608[16]_i_4_n_0 ;
  wire \tmp10_reg_608[16]_i_5_n_0 ;
  wire \tmp10_reg_608[16]_i_6_n_0 ;
  wire \tmp10_reg_608_reg[13]_i_1_n_0 ;
  wire \tmp10_reg_608_reg[13]_i_1_n_1 ;
  wire \tmp10_reg_608_reg[13]_i_1_n_2 ;
  wire \tmp10_reg_608_reg[13]_i_1_n_3 ;
  wire \tmp10_reg_608_reg[16]_i_1_n_2 ;
  wire \tmp10_reg_608_reg[16]_i_1_n_3 ;
  wire \tmp10_reg_608_reg_n_0_[10] ;
  wire \tmp10_reg_608_reg_n_0_[11] ;
  wire \tmp10_reg_608_reg_n_0_[12] ;
  wire \tmp10_reg_608_reg_n_0_[13] ;
  wire \tmp10_reg_608_reg_n_0_[14] ;
  wire \tmp10_reg_608_reg_n_0_[15] ;
  wire [15:10]x_fu_337_p3;
  wire [3:3]\NLW_add_ln32_3_reg_624_reg[22]_i_1_CO_UNCONNECTED ;
  wire [3:2]\NLW_add_ln32_3_reg_624_reg[22]_i_8_CO_UNCONNECTED ;
  wire [3:3]\NLW_add_ln32_3_reg_624_reg[22]_i_8_O_UNCONNECTED ;
  wire [3:2]\NLW_tmp10_reg_608_reg[16]_i_1_CO_UNCONNECTED ;
  wire [3:3]\NLW_tmp10_reg_608_reg[16]_i_1_O_UNCONNECTED ;

  assign out_stream_TDATA[31] = \^out_stream_TDATA [30];
  assign out_stream_TDATA[30] = \^out_stream_TDATA [30];
  assign out_stream_TDATA[29] = \^out_stream_TDATA [30];
  assign out_stream_TDATA[28] = \^out_stream_TDATA [30];
  assign out_stream_TDATA[27] = \^out_stream_TDATA [30];
  assign out_stream_TDATA[26] = \^out_stream_TDATA [30];
  assign out_stream_TDATA[25:0] = \^out_stream_TDATA [25:0];
  assign out_stream_TKEEP[3] = \^out_stream_TSTRB [2];
  assign out_stream_TKEEP[2] = \^out_stream_TSTRB [2];
  assign out_stream_TKEEP[1] = \^out_stream_TSTRB [2];
  assign out_stream_TKEEP[0] = \^out_stream_TSTRB [2];
  assign out_stream_TSTRB[3] = \^out_stream_TSTRB [2];
  assign out_stream_TSTRB[2] = \^out_stream_TSTRB [2];
  assign out_stream_TSTRB[1] = \^out_stream_TSTRB [2];
  assign out_stream_TSTRB[0] = \^out_stream_TSTRB [2];
  LUT2 #(
    .INIT(4'h8)) 
    \add_ln32_3_reg_624[12]_i_2 
       (.I0(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg[2]),
        .I1(fir_filter_stream_stream_axis_0_shift_reg_9_reg[2]),
        .O(\add_ln32_3_reg_624[12]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \add_ln32_3_reg_624[12]_i_3 
       (.I0(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg[1]),
        .I1(fir_filter_stream_stream_axis_0_shift_reg_9_reg[1]),
        .O(\add_ln32_3_reg_624[12]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \add_ln32_3_reg_624[12]_i_4 
       (.I0(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg[0]),
        .I1(fir_filter_stream_stream_axis_0_shift_reg_9_reg[0]),
        .O(\add_ln32_3_reg_624[12]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \add_ln32_3_reg_624[12]_i_5 
       (.I0(fir_filter_stream_stream_axis_0_shift_reg_9_reg[2]),
        .I1(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg[2]),
        .I2(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg[3]),
        .I3(fir_filter_stream_stream_axis_0_shift_reg_9_reg[3]),
        .O(\add_ln32_3_reg_624[12]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \add_ln32_3_reg_624[12]_i_6 
       (.I0(fir_filter_stream_stream_axis_0_shift_reg_9_reg[1]),
        .I1(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg[1]),
        .I2(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg[2]),
        .I3(fir_filter_stream_stream_axis_0_shift_reg_9_reg[2]),
        .O(\add_ln32_3_reg_624[12]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \add_ln32_3_reg_624[12]_i_7 
       (.I0(fir_filter_stream_stream_axis_0_shift_reg_9_reg[0]),
        .I1(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg[0]),
        .I2(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg[1]),
        .I3(fir_filter_stream_stream_axis_0_shift_reg_9_reg[1]),
        .O(\add_ln32_3_reg_624[12]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \add_ln32_3_reg_624[12]_i_8 
       (.I0(fir_filter_stream_stream_axis_0_shift_reg_9_reg[0]),
        .I1(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg[0]),
        .O(\add_ln32_3_reg_624[12]_i_8_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \add_ln32_3_reg_624[13]_i_1 
       (.I0(\tmp10_reg_608_reg_n_0_[10] ),
        .I1(\add_ln32_3_reg_624_reg[12]_i_1_n_6 ),
        .O(add_ln32_3_fu_499_p2[13]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'h78878778)) 
    \add_ln32_3_reg_624[14]_i_1 
       (.I0(\tmp10_reg_608_reg_n_0_[10] ),
        .I1(\add_ln32_3_reg_624_reg[12]_i_1_n_6 ),
        .I2(\tmp10_reg_608_reg_n_0_[11] ),
        .I3(\add_ln32_3_reg_624_reg[12]_i_1_n_5 ),
        .I4(\add_ln32_3_reg_624_reg[12]_i_1_n_7 ),
        .O(add_ln32_3_fu_499_p2[14]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \add_ln32_3_reg_624[18]_i_10 
       (.I0(\add_ln32_3_reg_624_reg[12]_i_1_n_4 ),
        .I1(\add_ln32_3_reg_624_reg[22]_i_8_n_6 ),
        .I2(\tmp10_reg_608_reg_n_0_[14] ),
        .O(\add_ln32_3_reg_624[18]_i_10_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \add_ln32_3_reg_624[18]_i_11 
       (.I0(\add_ln32_3_reg_624_reg[12]_i_1_n_6 ),
        .I1(\add_ln32_3_reg_624_reg[12]_i_1_n_4 ),
        .I2(\tmp10_reg_608_reg_n_0_[12] ),
        .O(\add_ln32_3_reg_624[18]_i_11_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \add_ln32_3_reg_624[18]_i_12 
       (.I0(\add_ln32_3_reg_624_reg[12]_i_1_n_4 ),
        .I1(\add_ln32_3_reg_624_reg[22]_i_8_n_6 ),
        .I2(\tmp10_reg_608_reg_n_0_[14] ),
        .O(\add_ln32_3_reg_624[18]_i_12_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \add_ln32_3_reg_624[18]_i_13 
       (.I0(\add_ln32_3_reg_624_reg[12]_i_1_n_5 ),
        .I1(\add_ln32_3_reg_624_reg[22]_i_8_n_7 ),
        .I2(\tmp10_reg_608_reg_n_0_[13] ),
        .O(\add_ln32_3_reg_624[18]_i_13_n_0 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \add_ln32_3_reg_624[18]_i_2 
       (.I0(\add_ln32_3_reg_624_reg[22]_i_8_n_7 ),
        .I1(\add_ln32_3_reg_624_reg[12]_i_1_n_5 ),
        .I2(\tmp10_reg_608_reg_n_0_[13] ),
        .I3(\tmp10_reg_608_reg_n_0_[12] ),
        .I4(\add_ln32_3_reg_624[18]_i_10_n_0 ),
        .O(\add_ln32_3_reg_624[18]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hE800FFE8FFE8E800)) 
    \add_ln32_3_reg_624[18]_i_3 
       (.I0(\tmp10_reg_608_reg_n_0_[12] ),
        .I1(\add_ln32_3_reg_624_reg[12]_i_1_n_4 ),
        .I2(\add_ln32_3_reg_624_reg[12]_i_1_n_6 ),
        .I3(\tmp10_reg_608_reg_n_0_[11] ),
        .I4(\add_ln32_3_reg_624_reg[12]_i_1_n_5 ),
        .I5(\add_ln32_3_reg_624[22]_i_10_n_0 ),
        .O(\add_ln32_3_reg_624[18]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \add_ln32_3_reg_624[18]_i_4 
       (.I0(\tmp10_reg_608_reg_n_0_[11] ),
        .I1(\add_ln32_3_reg_624_reg[12]_i_1_n_5 ),
        .I2(\add_ln32_3_reg_624_reg[12]_i_1_n_7 ),
        .I3(\tmp10_reg_608_reg_n_0_[10] ),
        .I4(\add_ln32_3_reg_624[18]_i_11_n_0 ),
        .O(\add_ln32_3_reg_624[18]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'h96000000)) 
    \add_ln32_3_reg_624[18]_i_5 
       (.I0(\tmp10_reg_608_reg_n_0_[11] ),
        .I1(\add_ln32_3_reg_624_reg[12]_i_1_n_5 ),
        .I2(\add_ln32_3_reg_624_reg[12]_i_1_n_7 ),
        .I3(\tmp10_reg_608_reg_n_0_[10] ),
        .I4(\add_ln32_3_reg_624_reg[12]_i_1_n_6 ),
        .O(\add_ln32_3_reg_624[18]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \add_ln32_3_reg_624[18]_i_6 
       (.I0(\add_ln32_3_reg_624[18]_i_2_n_0 ),
        .I1(\tmp10_reg_608_reg_n_0_[15] ),
        .I2(p_shl24_fu_437_p10),
        .I3(\add_ln32_3_reg_624_reg[22]_i_8_n_7 ),
        .I4(\tmp10_reg_608_reg_n_0_[13] ),
        .I5(\add_ln32_3_reg_624[18]_i_12_n_0 ),
        .O(\add_ln32_3_reg_624[18]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h6969699669969696)) 
    \add_ln32_3_reg_624[18]_i_7 
       (.I0(\add_ln32_3_reg_624[18]_i_3_n_0 ),
        .I1(\add_ln32_3_reg_624[18]_i_10_n_0 ),
        .I2(\tmp10_reg_608_reg_n_0_[12] ),
        .I3(\tmp10_reg_608_reg_n_0_[13] ),
        .I4(\add_ln32_3_reg_624_reg[12]_i_1_n_5 ),
        .I5(\add_ln32_3_reg_624_reg[22]_i_8_n_7 ),
        .O(\add_ln32_3_reg_624[18]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h6969699669969696)) 
    \add_ln32_3_reg_624[18]_i_8 
       (.I0(\add_ln32_3_reg_624[18]_i_4_n_0 ),
        .I1(\add_ln32_3_reg_624[18]_i_13_n_0 ),
        .I2(\tmp10_reg_608_reg_n_0_[11] ),
        .I3(\add_ln32_3_reg_624_reg[12]_i_1_n_6 ),
        .I4(\add_ln32_3_reg_624_reg[12]_i_1_n_4 ),
        .I5(\tmp10_reg_608_reg_n_0_[12] ),
        .O(\add_ln32_3_reg_624[18]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h6969699669969696)) 
    \add_ln32_3_reg_624[18]_i_9 
       (.I0(\add_ln32_3_reg_624[18]_i_5_n_0 ),
        .I1(\add_ln32_3_reg_624[18]_i_11_n_0 ),
        .I2(\tmp10_reg_608_reg_n_0_[10] ),
        .I3(\add_ln32_3_reg_624_reg[12]_i_1_n_7 ),
        .I4(\add_ln32_3_reg_624_reg[12]_i_1_n_5 ),
        .I5(\tmp10_reg_608_reg_n_0_[11] ),
        .O(\add_ln32_3_reg_624[18]_i_9_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \add_ln32_3_reg_624[22]_i_10 
       (.I0(\tmp10_reg_608_reg_n_0_[13] ),
        .I1(\add_ln32_3_reg_624_reg[22]_i_8_n_7 ),
        .O(\add_ln32_3_reg_624[22]_i_10_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \add_ln32_3_reg_624[22]_i_11 
       (.I0(\add_ln32_3_reg_624_reg[22]_i_8_n_7 ),
        .I1(\tmp10_reg_608_reg_n_0_[13] ),
        .O(\add_ln32_3_reg_624[22]_i_11_n_0 ));
  LUT3 #(
    .INIT(8'h69)) 
    \add_ln32_3_reg_624[22]_i_12 
       (.I0(\tmp10_reg_608_reg_n_0_[14] ),
        .I1(p_shl27_fu_413_p10),
        .I2(\add_ln32_3_reg_624_reg[22]_i_8_n_6 ),
        .O(\add_ln32_3_reg_624[22]_i_12_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \add_ln32_3_reg_624[22]_i_13 
       (.I0(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg[4]),
        .I1(fir_filter_stream_stream_axis_0_shift_reg_9_reg[4]),
        .O(\add_ln32_3_reg_624[22]_i_13_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \add_ln32_3_reg_624[22]_i_14 
       (.I0(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg[3]),
        .I1(fir_filter_stream_stream_axis_0_shift_reg_9_reg[3]),
        .O(\add_ln32_3_reg_624[22]_i_14_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \add_ln32_3_reg_624[22]_i_15 
       (.I0(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg[5]),
        .I1(fir_filter_stream_stream_axis_0_shift_reg_9_reg[5]),
        .O(\add_ln32_3_reg_624[22]_i_15_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \add_ln32_3_reg_624[22]_i_16 
       (.I0(fir_filter_stream_stream_axis_0_shift_reg_9_reg[4]),
        .I1(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg[4]),
        .I2(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg[5]),
        .I3(fir_filter_stream_stream_axis_0_shift_reg_9_reg[5]),
        .O(\add_ln32_3_reg_624[22]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \add_ln32_3_reg_624[22]_i_17 
       (.I0(fir_filter_stream_stream_axis_0_shift_reg_9_reg[3]),
        .I1(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg[3]),
        .I2(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg[4]),
        .I3(fir_filter_stream_stream_axis_0_shift_reg_9_reg[4]),
        .O(\add_ln32_3_reg_624[22]_i_17_n_0 ));
  LUT5 #(
    .INIT(32'hD400FFD4)) 
    \add_ln32_3_reg_624[22]_i_2 
       (.I0(p_shl27_fu_413_p10),
        .I1(\tmp10_reg_608_reg_n_0_[14] ),
        .I2(\add_ln32_3_reg_624_reg[22]_i_8_n_6 ),
        .I3(\tmp10_reg_608_reg_n_0_[15] ),
        .I4(p_shl24_fu_437_p10),
        .O(\add_ln32_3_reg_624[22]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h80EAEA80EA8080EA)) 
    \add_ln32_3_reg_624[22]_i_3 
       (.I0(\add_ln32_3_reg_624[22]_i_9_n_0 ),
        .I1(\add_ln32_3_reg_624_reg[22]_i_8_n_7 ),
        .I2(\tmp10_reg_608_reg_n_0_[13] ),
        .I3(\tmp10_reg_608_reg_n_0_[14] ),
        .I4(p_shl27_fu_413_p10),
        .I5(\add_ln32_3_reg_624_reg[22]_i_8_n_6 ),
        .O(\add_ln32_3_reg_624[22]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hE800FFE8FFE8E800)) 
    \add_ln32_3_reg_624[22]_i_4 
       (.I0(\tmp10_reg_608_reg_n_0_[14] ),
        .I1(\add_ln32_3_reg_624_reg[22]_i_8_n_6 ),
        .I2(\add_ln32_3_reg_624_reg[12]_i_1_n_4 ),
        .I3(\add_ln32_3_reg_624[22]_i_10_n_0 ),
        .I4(p_shl24_fu_437_p10),
        .I5(\tmp10_reg_608_reg_n_0_[15] ),
        .O(\add_ln32_3_reg_624[22]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hD444222B)) 
    \add_ln32_3_reg_624[22]_i_5 
       (.I0(p_shl24_fu_437_p10),
        .I1(\tmp10_reg_608_reg_n_0_[15] ),
        .I2(\add_ln32_3_reg_624_reg[22]_i_8_n_6 ),
        .I3(\tmp10_reg_608_reg_n_0_[14] ),
        .I4(p_shl27_fu_413_p10),
        .O(\add_ln32_3_reg_624[22]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h9EC7389E389E6138)) 
    \add_ln32_3_reg_624[22]_i_6 
       (.I0(\add_ln32_3_reg_624[22]_i_11_n_0 ),
        .I1(p_shl24_fu_437_p10),
        .I2(\tmp10_reg_608_reg_n_0_[15] ),
        .I3(p_shl27_fu_413_p10),
        .I4(\tmp10_reg_608_reg_n_0_[14] ),
        .I5(\add_ln32_3_reg_624_reg[22]_i_8_n_6 ),
        .O(\add_ln32_3_reg_624[22]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h6999966669996999)) 
    \add_ln32_3_reg_624[22]_i_7 
       (.I0(\add_ln32_3_reg_624[22]_i_4_n_0 ),
        .I1(\add_ln32_3_reg_624[22]_i_12_n_0 ),
        .I2(\tmp10_reg_608_reg_n_0_[13] ),
        .I3(\add_ln32_3_reg_624_reg[22]_i_8_n_7 ),
        .I4(\tmp10_reg_608_reg_n_0_[15] ),
        .I5(p_shl24_fu_437_p10),
        .O(\add_ln32_3_reg_624[22]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \add_ln32_3_reg_624[22]_i_9 
       (.I0(\tmp10_reg_608_reg_n_0_[15] ),
        .I1(p_shl24_fu_437_p10),
        .O(\add_ln32_3_reg_624[22]_i_9_n_0 ));
  FDRE \add_ln32_3_reg_624_reg[12] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state4),
        .D(\add_ln32_3_reg_624_reg[12]_i_1_n_7 ),
        .Q(\add_ln32_3_reg_624_reg_n_0_[12] ),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \add_ln32_3_reg_624_reg[12]_i_1 
       (.CI(1'b0),
        .CO({\add_ln32_3_reg_624_reg[12]_i_1_n_0 ,\add_ln32_3_reg_624_reg[12]_i_1_n_1 ,\add_ln32_3_reg_624_reg[12]_i_1_n_2 ,\add_ln32_3_reg_624_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\add_ln32_3_reg_624[12]_i_2_n_0 ,\add_ln32_3_reg_624[12]_i_3_n_0 ,\add_ln32_3_reg_624[12]_i_4_n_0 ,1'b0}),
        .O({\add_ln32_3_reg_624_reg[12]_i_1_n_4 ,\add_ln32_3_reg_624_reg[12]_i_1_n_5 ,\add_ln32_3_reg_624_reg[12]_i_1_n_6 ,\add_ln32_3_reg_624_reg[12]_i_1_n_7 }),
        .S({\add_ln32_3_reg_624[12]_i_5_n_0 ,\add_ln32_3_reg_624[12]_i_6_n_0 ,\add_ln32_3_reg_624[12]_i_7_n_0 ,\add_ln32_3_reg_624[12]_i_8_n_0 }));
  FDRE \add_ln32_3_reg_624_reg[13] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state4),
        .D(add_ln32_3_fu_499_p2[13]),
        .Q(\add_ln32_3_reg_624_reg_n_0_[13] ),
        .R(1'b0));
  FDRE \add_ln32_3_reg_624_reg[14] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state4),
        .D(add_ln32_3_fu_499_p2[14]),
        .Q(\add_ln32_3_reg_624_reg_n_0_[14] ),
        .R(1'b0));
  FDRE \add_ln32_3_reg_624_reg[15] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state4),
        .D(add_ln32_3_fu_499_p2[15]),
        .Q(\add_ln32_3_reg_624_reg_n_0_[15] ),
        .R(1'b0));
  FDRE \add_ln32_3_reg_624_reg[16] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state4),
        .D(add_ln32_3_fu_499_p2[16]),
        .Q(\add_ln32_3_reg_624_reg_n_0_[16] ),
        .R(1'b0));
  FDRE \add_ln32_3_reg_624_reg[17] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state4),
        .D(add_ln32_3_fu_499_p2[17]),
        .Q(\add_ln32_3_reg_624_reg_n_0_[17] ),
        .R(1'b0));
  FDRE \add_ln32_3_reg_624_reg[18] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state4),
        .D(add_ln32_3_fu_499_p2[18]),
        .Q(\add_ln32_3_reg_624_reg_n_0_[18] ),
        .R(1'b0));
  CARRY4 \add_ln32_3_reg_624_reg[18]_i_1 
       (.CI(1'b0),
        .CO({\add_ln32_3_reg_624_reg[18]_i_1_n_0 ,\add_ln32_3_reg_624_reg[18]_i_1_n_1 ,\add_ln32_3_reg_624_reg[18]_i_1_n_2 ,\add_ln32_3_reg_624_reg[18]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\add_ln32_3_reg_624[18]_i_2_n_0 ,\add_ln32_3_reg_624[18]_i_3_n_0 ,\add_ln32_3_reg_624[18]_i_4_n_0 ,\add_ln32_3_reg_624[18]_i_5_n_0 }),
        .O(add_ln32_3_fu_499_p2[18:15]),
        .S({\add_ln32_3_reg_624[18]_i_6_n_0 ,\add_ln32_3_reg_624[18]_i_7_n_0 ,\add_ln32_3_reg_624[18]_i_8_n_0 ,\add_ln32_3_reg_624[18]_i_9_n_0 }));
  FDRE \add_ln32_3_reg_624_reg[19] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state4),
        .D(add_ln32_3_fu_499_p2[19]),
        .Q(\add_ln32_3_reg_624_reg_n_0_[19] ),
        .R(1'b0));
  FDRE \add_ln32_3_reg_624_reg[20] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state4),
        .D(add_ln32_3_fu_499_p2[20]),
        .Q(\add_ln32_3_reg_624_reg_n_0_[20] ),
        .R(1'b0));
  FDRE \add_ln32_3_reg_624_reg[21] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state4),
        .D(add_ln32_3_fu_499_p2[21]),
        .Q(\add_ln32_3_reg_624_reg_n_0_[21] ),
        .R(1'b0));
  FDRE \add_ln32_3_reg_624_reg[22] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state4),
        .D(add_ln32_3_fu_499_p2[22]),
        .Q(\add_ln32_3_reg_624_reg_n_0_[22] ),
        .R(1'b0));
  CARRY4 \add_ln32_3_reg_624_reg[22]_i_1 
       (.CI(\add_ln32_3_reg_624_reg[18]_i_1_n_0 ),
        .CO({\NLW_add_ln32_3_reg_624_reg[22]_i_1_CO_UNCONNECTED [3],\add_ln32_3_reg_624_reg[22]_i_1_n_1 ,\add_ln32_3_reg_624_reg[22]_i_1_n_2 ,\add_ln32_3_reg_624_reg[22]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,\add_ln32_3_reg_624[22]_i_2_n_0 ,\add_ln32_3_reg_624[22]_i_3_n_0 ,\add_ln32_3_reg_624[22]_i_4_n_0 }),
        .O(add_ln32_3_fu_499_p2[22:19]),
        .S({1'b1,\add_ln32_3_reg_624[22]_i_5_n_0 ,\add_ln32_3_reg_624[22]_i_6_n_0 ,\add_ln32_3_reg_624[22]_i_7_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \add_ln32_3_reg_624_reg[22]_i_8 
       (.CI(\add_ln32_3_reg_624_reg[12]_i_1_n_0 ),
        .CO({\NLW_add_ln32_3_reg_624_reg[22]_i_8_CO_UNCONNECTED [3:2],\add_ln32_3_reg_624_reg[22]_i_8_n_2 ,\add_ln32_3_reg_624_reg[22]_i_8_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,\add_ln32_3_reg_624[22]_i_13_n_0 ,\add_ln32_3_reg_624[22]_i_14_n_0 }),
        .O({\NLW_add_ln32_3_reg_624_reg[22]_i_8_O_UNCONNECTED [3],p_shl24_fu_437_p10,\add_ln32_3_reg_624_reg[22]_i_8_n_6 ,\add_ln32_3_reg_624_reg[22]_i_8_n_7 }),
        .S({1'b0,\add_ln32_3_reg_624[22]_i_15_n_0 ,\add_ln32_3_reg_624[22]_i_16_n_0 ,\add_ln32_3_reg_624[22]_i_17_n_0 }));
  FDRE \add_ln32_4_reg_634_reg[0] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state5),
        .D(ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_24),
        .Q(add_ln32_4_reg_634[0]),
        .R(1'b0));
  FDRE \add_ln32_4_reg_634_reg[10] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state5),
        .D(ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_14),
        .Q(add_ln32_4_reg_634[10]),
        .R(1'b0));
  FDRE \add_ln32_4_reg_634_reg[11] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state5),
        .D(ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_13),
        .Q(add_ln32_4_reg_634[11]),
        .R(1'b0));
  FDRE \add_ln32_4_reg_634_reg[12] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state5),
        .D(add_ln32_4_fu_511_p2[12]),
        .Q(add_ln32_4_reg_634[12]),
        .R(1'b0));
  FDRE \add_ln32_4_reg_634_reg[13] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state5),
        .D(add_ln32_4_fu_511_p2[13]),
        .Q(add_ln32_4_reg_634[13]),
        .R(1'b0));
  FDRE \add_ln32_4_reg_634_reg[14] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state5),
        .D(add_ln32_4_fu_511_p2[14]),
        .Q(add_ln32_4_reg_634[14]),
        .R(1'b0));
  FDRE \add_ln32_4_reg_634_reg[15] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state5),
        .D(add_ln32_4_fu_511_p2[15]),
        .Q(add_ln32_4_reg_634[15]),
        .R(1'b0));
  FDRE \add_ln32_4_reg_634_reg[16] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state5),
        .D(add_ln32_4_fu_511_p2[16]),
        .Q(add_ln32_4_reg_634[16]),
        .R(1'b0));
  FDRE \add_ln32_4_reg_634_reg[17] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state5),
        .D(add_ln32_4_fu_511_p2[17]),
        .Q(add_ln32_4_reg_634[17]),
        .R(1'b0));
  FDRE \add_ln32_4_reg_634_reg[18] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state5),
        .D(add_ln32_4_fu_511_p2[18]),
        .Q(add_ln32_4_reg_634[18]),
        .R(1'b0));
  FDRE \add_ln32_4_reg_634_reg[19] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state5),
        .D(add_ln32_4_fu_511_p2[19]),
        .Q(add_ln32_4_reg_634[19]),
        .R(1'b0));
  FDRE \add_ln32_4_reg_634_reg[1] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state5),
        .D(ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_23),
        .Q(add_ln32_4_reg_634[1]),
        .R(1'b0));
  FDRE \add_ln32_4_reg_634_reg[20] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state5),
        .D(add_ln32_4_fu_511_p2[20]),
        .Q(add_ln32_4_reg_634[20]),
        .R(1'b0));
  FDRE \add_ln32_4_reg_634_reg[21] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state5),
        .D(add_ln32_4_fu_511_p2[21]),
        .Q(add_ln32_4_reg_634[21]),
        .R(1'b0));
  FDRE \add_ln32_4_reg_634_reg[22] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state5),
        .D(add_ln32_4_fu_511_p2[22]),
        .Q(add_ln32_4_reg_634[22]),
        .R(1'b0));
  FDRE \add_ln32_4_reg_634_reg[23] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state5),
        .D(add_ln32_4_fu_511_p2[23]),
        .Q(add_ln32_4_reg_634[23]),
        .R(1'b0));
  FDRE \add_ln32_4_reg_634_reg[24] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state5),
        .D(add_ln32_4_fu_511_p2[24]),
        .Q(add_ln32_4_reg_634[24]),
        .R(1'b0));
  FDRE \add_ln32_4_reg_634_reg[2] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state5),
        .D(ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_22),
        .Q(add_ln32_4_reg_634[2]),
        .R(1'b0));
  FDRE \add_ln32_4_reg_634_reg[3] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state5),
        .D(ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_21),
        .Q(add_ln32_4_reg_634[3]),
        .R(1'b0));
  FDRE \add_ln32_4_reg_634_reg[4] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state5),
        .D(ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_20),
        .Q(add_ln32_4_reg_634[4]),
        .R(1'b0));
  FDRE \add_ln32_4_reg_634_reg[5] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state5),
        .D(ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_19),
        .Q(add_ln32_4_reg_634[5]),
        .R(1'b0));
  FDRE \add_ln32_4_reg_634_reg[6] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state5),
        .D(ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_18),
        .Q(add_ln32_4_reg_634[6]),
        .R(1'b0));
  FDRE \add_ln32_4_reg_634_reg[7] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state5),
        .D(ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_17),
        .Q(add_ln32_4_reg_634[7]),
        .R(1'b0));
  FDRE \add_ln32_4_reg_634_reg[8] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state5),
        .D(ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_16),
        .Q(add_ln32_4_reg_634[8]),
        .R(1'b0));
  FDRE \add_ln32_4_reg_634_reg[9] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state5),
        .D(ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_15),
        .Q(add_ln32_4_reg_634[9]),
        .R(1'b0));
  design_1_fir_filter_0_1_fir_filter_am_addmul_16s_16s_7ns_25_4_1 am_addmul_16s_16s_7ns_25_4_1_U1
       (.PCOUT({am_addmul_16s_16s_7ns_25_4_1_U1_n_0,am_addmul_16s_16s_7ns_25_4_1_U1_n_1,am_addmul_16s_16s_7ns_25_4_1_U1_n_2,am_addmul_16s_16s_7ns_25_4_1_U1_n_3,am_addmul_16s_16s_7ns_25_4_1_U1_n_4,am_addmul_16s_16s_7ns_25_4_1_U1_n_5,am_addmul_16s_16s_7ns_25_4_1_U1_n_6,am_addmul_16s_16s_7ns_25_4_1_U1_n_7,am_addmul_16s_16s_7ns_25_4_1_U1_n_8,am_addmul_16s_16s_7ns_25_4_1_U1_n_9,am_addmul_16s_16s_7ns_25_4_1_U1_n_10,am_addmul_16s_16s_7ns_25_4_1_U1_n_11,am_addmul_16s_16s_7ns_25_4_1_U1_n_12,am_addmul_16s_16s_7ns_25_4_1_U1_n_13,am_addmul_16s_16s_7ns_25_4_1_U1_n_14,am_addmul_16s_16s_7ns_25_4_1_U1_n_15,am_addmul_16s_16s_7ns_25_4_1_U1_n_16,am_addmul_16s_16s_7ns_25_4_1_U1_n_17,am_addmul_16s_16s_7ns_25_4_1_U1_n_18,am_addmul_16s_16s_7ns_25_4_1_U1_n_19,am_addmul_16s_16s_7ns_25_4_1_U1_n_20,am_addmul_16s_16s_7ns_25_4_1_U1_n_21,am_addmul_16s_16s_7ns_25_4_1_U1_n_22,am_addmul_16s_16s_7ns_25_4_1_U1_n_23,am_addmul_16s_16s_7ns_25_4_1_U1_n_24,am_addmul_16s_16s_7ns_25_4_1_U1_n_25,am_addmul_16s_16s_7ns_25_4_1_U1_n_26,am_addmul_16s_16s_7ns_25_4_1_U1_n_27,am_addmul_16s_16s_7ns_25_4_1_U1_n_28,am_addmul_16s_16s_7ns_25_4_1_U1_n_29,am_addmul_16s_16s_7ns_25_4_1_U1_n_30,am_addmul_16s_16s_7ns_25_4_1_U1_n_31,am_addmul_16s_16s_7ns_25_4_1_U1_n_32,am_addmul_16s_16s_7ns_25_4_1_U1_n_33,am_addmul_16s_16s_7ns_25_4_1_U1_n_34,am_addmul_16s_16s_7ns_25_4_1_U1_n_35,am_addmul_16s_16s_7ns_25_4_1_U1_n_36,am_addmul_16s_16s_7ns_25_4_1_U1_n_37,am_addmul_16s_16s_7ns_25_4_1_U1_n_38,am_addmul_16s_16s_7ns_25_4_1_U1_n_39,am_addmul_16s_16s_7ns_25_4_1_U1_n_40,am_addmul_16s_16s_7ns_25_4_1_U1_n_41,am_addmul_16s_16s_7ns_25_4_1_U1_n_42,am_addmul_16s_16s_7ns_25_4_1_U1_n_43,am_addmul_16s_16s_7ns_25_4_1_U1_n_44,am_addmul_16s_16s_7ns_25_4_1_U1_n_45,am_addmul_16s_16s_7ns_25_4_1_U1_n_46,am_addmul_16s_16s_7ns_25_4_1_U1_n_47}),
        .Q(ap_CS_fsm_state2),
        .ap_clk(ap_clk),
        .grp_fu_533_ce(grp_fu_533_ce),
        .p_reg_reg(fir_filter_stream_stream_axis_0_shift_reg_7_reg),
        .p_reg_reg_0(fir_filter_stream_stream_axis_0_shift_reg_reg));
  design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_21s_25_4_1 ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2
       (.P({ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_0,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_1,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_2,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_3,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_4,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_5,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_6,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_7,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_8,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_9,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_10,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_11,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_12,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_13,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_14,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_15,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_16,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_17,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_18,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_19,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_20,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_21,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_22,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_23,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_24}),
        .Q({ap_CS_fsm_state3,ap_CS_fsm_state1}),
        .ap_clk(ap_clk),
        .p_reg_reg(fir_filter_stream_stream_axis_0_shift_reg_5_reg),
        .p_reg_reg_0(fir_filter_stream_stream_axis_0_shift_reg_1_reg),
        .p_reg_reg_i_4__0(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_10_fu_391_p1),
        .p_reg_reg_i_4__0_0(x_fu_337_p3));
  design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_25s_25_4_1 ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3
       (.D({add_ln32_4_fu_511_p2,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_13,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_14,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_15,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_16,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_17,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_18,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_19,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_20,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_21,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_22,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_23,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_24}),
        .PCOUT({am_addmul_16s_16s_7ns_25_4_1_U1_n_0,am_addmul_16s_16s_7ns_25_4_1_U1_n_1,am_addmul_16s_16s_7ns_25_4_1_U1_n_2,am_addmul_16s_16s_7ns_25_4_1_U1_n_3,am_addmul_16s_16s_7ns_25_4_1_U1_n_4,am_addmul_16s_16s_7ns_25_4_1_U1_n_5,am_addmul_16s_16s_7ns_25_4_1_U1_n_6,am_addmul_16s_16s_7ns_25_4_1_U1_n_7,am_addmul_16s_16s_7ns_25_4_1_U1_n_8,am_addmul_16s_16s_7ns_25_4_1_U1_n_9,am_addmul_16s_16s_7ns_25_4_1_U1_n_10,am_addmul_16s_16s_7ns_25_4_1_U1_n_11,am_addmul_16s_16s_7ns_25_4_1_U1_n_12,am_addmul_16s_16s_7ns_25_4_1_U1_n_13,am_addmul_16s_16s_7ns_25_4_1_U1_n_14,am_addmul_16s_16s_7ns_25_4_1_U1_n_15,am_addmul_16s_16s_7ns_25_4_1_U1_n_16,am_addmul_16s_16s_7ns_25_4_1_U1_n_17,am_addmul_16s_16s_7ns_25_4_1_U1_n_18,am_addmul_16s_16s_7ns_25_4_1_U1_n_19,am_addmul_16s_16s_7ns_25_4_1_U1_n_20,am_addmul_16s_16s_7ns_25_4_1_U1_n_21,am_addmul_16s_16s_7ns_25_4_1_U1_n_22,am_addmul_16s_16s_7ns_25_4_1_U1_n_23,am_addmul_16s_16s_7ns_25_4_1_U1_n_24,am_addmul_16s_16s_7ns_25_4_1_U1_n_25,am_addmul_16s_16s_7ns_25_4_1_U1_n_26,am_addmul_16s_16s_7ns_25_4_1_U1_n_27,am_addmul_16s_16s_7ns_25_4_1_U1_n_28,am_addmul_16s_16s_7ns_25_4_1_U1_n_29,am_addmul_16s_16s_7ns_25_4_1_U1_n_30,am_addmul_16s_16s_7ns_25_4_1_U1_n_31,am_addmul_16s_16s_7ns_25_4_1_U1_n_32,am_addmul_16s_16s_7ns_25_4_1_U1_n_33,am_addmul_16s_16s_7ns_25_4_1_U1_n_34,am_addmul_16s_16s_7ns_25_4_1_U1_n_35,am_addmul_16s_16s_7ns_25_4_1_U1_n_36,am_addmul_16s_16s_7ns_25_4_1_U1_n_37,am_addmul_16s_16s_7ns_25_4_1_U1_n_38,am_addmul_16s_16s_7ns_25_4_1_U1_n_39,am_addmul_16s_16s_7ns_25_4_1_U1_n_40,am_addmul_16s_16s_7ns_25_4_1_U1_n_41,am_addmul_16s_16s_7ns_25_4_1_U1_n_42,am_addmul_16s_16s_7ns_25_4_1_U1_n_43,am_addmul_16s_16s_7ns_25_4_1_U1_n_44,am_addmul_16s_16s_7ns_25_4_1_U1_n_45,am_addmul_16s_16s_7ns_25_4_1_U1_n_46,am_addmul_16s_16s_7ns_25_4_1_U1_n_47}),
        .Q({ap_CS_fsm_state3,ap_CS_fsm_state1}),
        .\add_ln32_4_reg_634_reg[23] ({\add_ln32_3_reg_624_reg_n_0_[22] ,\add_ln32_3_reg_624_reg_n_0_[21] ,\add_ln32_3_reg_624_reg_n_0_[20] ,\add_ln32_3_reg_624_reg_n_0_[19] ,\add_ln32_3_reg_624_reg_n_0_[18] ,\add_ln32_3_reg_624_reg_n_0_[17] ,\add_ln32_3_reg_624_reg_n_0_[16] ,\add_ln32_3_reg_624_reg_n_0_[15] ,\add_ln32_3_reg_624_reg_n_0_[14] ,\add_ln32_3_reg_624_reg_n_0_[13] ,\add_ln32_3_reg_624_reg_n_0_[12] }),
        .ap_clk(ap_clk),
        .p_reg_reg(fir_filter_stream_stream_axis_0_shift_reg_8_reg),
        .p_reg_reg_0(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_3_reg));
  design_1_fir_filter_0_1_fir_filter_ama_addmuladd_17s_17s_8ns_25s_26_4_1 ama_addmuladd_17s_17s_8ns_25s_26_4_1_U4
       (.P({ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_0,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_1,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_2,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_3,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_4,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_5,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_6,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_7,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_8,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_9,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_10,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_11,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_12,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_13,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_14,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_15,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_16,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_17,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_18,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_19,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_20,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_21,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_22,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_23,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_24}),
        .Q(add_ln32_4_reg_634),
        .ap_clk(ap_clk),
        .grp_fu_563_ce(grp_fu_563_ce),
        .p_reg_reg(out_stream_TDATA_int_regslice),
        .p_reg_reg_0(fir_filter_stream_stream_axis_0_shift_reg_3_reg),
        .p_reg_reg_1(fir_filter_stream_stream_axis_0_shift_reg_4_load_reg_602_reg),
        .p_reg_reg_2(fir_filter_stream_stream_axis_0_shift_reg_2_reg),
        .p_reg_reg_3(fir_filter_stream_stream_axis_0_shift_reg_1_reg));
  (* FSM_ENCODING = "none" *) 
  FDSE #(
    .INIT(1'b1)) 
    \ap_CS_fsm_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(ap_NS_fsm[0]),
        .Q(ap_CS_fsm_state1),
        .S(ap_rst_n_inv));
  (* FSM_ENCODING = "none" *) 
  FDRE #(
    .INIT(1'b0)) 
    \ap_CS_fsm_reg[1] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(ap_NS_fsm[1]),
        .Q(ap_CS_fsm_state2),
        .R(ap_rst_n_inv));
  (* FSM_ENCODING = "none" *) 
  FDRE #(
    .INIT(1'b0)) 
    \ap_CS_fsm_reg[2] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(ap_CS_fsm_state2),
        .Q(ap_CS_fsm_state3),
        .R(ap_rst_n_inv));
  (* FSM_ENCODING = "none" *) 
  FDRE #(
    .INIT(1'b0)) 
    \ap_CS_fsm_reg[3] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(ap_CS_fsm_state3),
        .Q(ap_CS_fsm_state4),
        .R(ap_rst_n_inv));
  (* FSM_ENCODING = "none" *) 
  FDRE #(
    .INIT(1'b0)) 
    \ap_CS_fsm_reg[4] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(ap_CS_fsm_state4),
        .Q(ap_CS_fsm_state5),
        .R(ap_rst_n_inv));
  (* FSM_ENCODING = "none" *) 
  FDRE #(
    .INIT(1'b0)) 
    \ap_CS_fsm_reg[5] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(ap_NS_fsm[5]),
        .Q(ap_CS_fsm_state6),
        .R(ap_rst_n_inv));
  (* FSM_ENCODING = "none" *) 
  FDRE #(
    .INIT(1'b0)) 
    \ap_CS_fsm_reg[6] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(ap_NS_fsm[6]),
        .Q(ap_CS_fsm_state7),
        .R(ap_rst_n_inv));
  FDRE \curr_pkt_last_reg_574_reg[0] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state1),
        .D(regslice_both_in_stream_V_last_V_U_n_0),
        .Q(curr_pkt_last_reg_574),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_1_reg[10] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state3),
        .D(fir_filter_stream_stream_axis_0_shift_reg_2_reg[0]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_1_reg[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_1_reg[11] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state3),
        .D(fir_filter_stream_stream_axis_0_shift_reg_2_reg[1]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_1_reg[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_1_reg[12] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state3),
        .D(fir_filter_stream_stream_axis_0_shift_reg_2_reg[2]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_1_reg[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_1_reg[13] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state3),
        .D(fir_filter_stream_stream_axis_0_shift_reg_2_reg[3]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_1_reg[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_1_reg[14] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state3),
        .D(fir_filter_stream_stream_axis_0_shift_reg_2_reg[4]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_1_reg[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_1_reg[15] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state3),
        .D(fir_filter_stream_stream_axis_0_shift_reg_2_reg[5]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_1_reg[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_2_reg[10] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state3),
        .D(fir_filter_stream_stream_axis_0_shift_reg_3_reg[0]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_2_reg[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_2_reg[11] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state3),
        .D(fir_filter_stream_stream_axis_0_shift_reg_3_reg[1]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_2_reg[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_2_reg[12] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state3),
        .D(fir_filter_stream_stream_axis_0_shift_reg_3_reg[2]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_2_reg[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_2_reg[13] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state3),
        .D(fir_filter_stream_stream_axis_0_shift_reg_3_reg[3]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_2_reg[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_2_reg[14] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state3),
        .D(fir_filter_stream_stream_axis_0_shift_reg_3_reg[4]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_2_reg[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_2_reg[15] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state3),
        .D(fir_filter_stream_stream_axis_0_shift_reg_3_reg[5]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_2_reg[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_3_reg[10] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state3),
        .D(fir_filter_stream_stream_axis_0_shift_reg_4_load_reg_602_reg[0]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_3_reg[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_3_reg[11] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state3),
        .D(fir_filter_stream_stream_axis_0_shift_reg_4_load_reg_602_reg[1]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_3_reg[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_3_reg[12] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state3),
        .D(fir_filter_stream_stream_axis_0_shift_reg_4_load_reg_602_reg[2]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_3_reg[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_3_reg[13] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state3),
        .D(fir_filter_stream_stream_axis_0_shift_reg_4_load_reg_602_reg[3]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_3_reg[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_3_reg[14] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state3),
        .D(fir_filter_stream_stream_axis_0_shift_reg_4_load_reg_602_reg[4]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_3_reg[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_3_reg[15] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state3),
        .D(fir_filter_stream_stream_axis_0_shift_reg_4_load_reg_602_reg[5]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_3_reg[5]),
        .R(1'b0));
  FDRE \fir_filter_stream_stream_axis_0_shift_reg_4_load_reg_602_reg[10] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state2),
        .D(fir_filter_stream_stream_axis_0_shift_reg_4_reg[0]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_4_load_reg_602_reg[0]),
        .R(1'b0));
  FDRE \fir_filter_stream_stream_axis_0_shift_reg_4_load_reg_602_reg[11] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state2),
        .D(fir_filter_stream_stream_axis_0_shift_reg_4_reg[1]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_4_load_reg_602_reg[1]),
        .R(1'b0));
  FDRE \fir_filter_stream_stream_axis_0_shift_reg_4_load_reg_602_reg[12] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state2),
        .D(fir_filter_stream_stream_axis_0_shift_reg_4_reg[2]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_4_load_reg_602_reg[2]),
        .R(1'b0));
  FDRE \fir_filter_stream_stream_axis_0_shift_reg_4_load_reg_602_reg[13] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state2),
        .D(fir_filter_stream_stream_axis_0_shift_reg_4_reg[3]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_4_load_reg_602_reg[3]),
        .R(1'b0));
  FDRE \fir_filter_stream_stream_axis_0_shift_reg_4_load_reg_602_reg[14] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state2),
        .D(fir_filter_stream_stream_axis_0_shift_reg_4_reg[4]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_4_load_reg_602_reg[4]),
        .R(1'b0));
  FDRE \fir_filter_stream_stream_axis_0_shift_reg_4_load_reg_602_reg[15] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state2),
        .D(fir_filter_stream_stream_axis_0_shift_reg_4_reg[5]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_4_load_reg_602_reg[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_4_reg[10] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state2),
        .D(fir_filter_stream_stream_axis_0_shift_reg_5_load_reg_590_reg[0]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_4_reg[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_4_reg[11] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state2),
        .D(fir_filter_stream_stream_axis_0_shift_reg_5_load_reg_590_reg[1]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_4_reg[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_4_reg[12] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state2),
        .D(fir_filter_stream_stream_axis_0_shift_reg_5_load_reg_590_reg[2]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_4_reg[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_4_reg[13] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state2),
        .D(fir_filter_stream_stream_axis_0_shift_reg_5_load_reg_590_reg[3]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_4_reg[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_4_reg[14] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state2),
        .D(fir_filter_stream_stream_axis_0_shift_reg_5_load_reg_590_reg[4]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_4_reg[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_4_reg[15] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state2),
        .D(fir_filter_stream_stream_axis_0_shift_reg_5_load_reg_590_reg[5]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_4_reg[5]),
        .R(1'b0));
  FDRE \fir_filter_stream_stream_axis_0_shift_reg_5_load_reg_590_reg[10] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state1),
        .D(fir_filter_stream_stream_axis_0_shift_reg_5_reg[0]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_5_load_reg_590_reg[0]),
        .R(1'b0));
  FDRE \fir_filter_stream_stream_axis_0_shift_reg_5_load_reg_590_reg[11] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state1),
        .D(fir_filter_stream_stream_axis_0_shift_reg_5_reg[1]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_5_load_reg_590_reg[1]),
        .R(1'b0));
  FDRE \fir_filter_stream_stream_axis_0_shift_reg_5_load_reg_590_reg[12] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state1),
        .D(fir_filter_stream_stream_axis_0_shift_reg_5_reg[2]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_5_load_reg_590_reg[2]),
        .R(1'b0));
  FDRE \fir_filter_stream_stream_axis_0_shift_reg_5_load_reg_590_reg[13] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state1),
        .D(fir_filter_stream_stream_axis_0_shift_reg_5_reg[3]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_5_load_reg_590_reg[3]),
        .R(1'b0));
  FDRE \fir_filter_stream_stream_axis_0_shift_reg_5_load_reg_590_reg[14] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state1),
        .D(fir_filter_stream_stream_axis_0_shift_reg_5_reg[4]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_5_load_reg_590_reg[4]),
        .R(1'b0));
  FDRE \fir_filter_stream_stream_axis_0_shift_reg_5_load_reg_590_reg[15] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state1),
        .D(fir_filter_stream_stream_axis_0_shift_reg_5_reg[5]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_5_load_reg_590_reg[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_5_reg[10] 
       (.C(ap_clk),
        .CE(in_stream_TREADY_int_regslice),
        .D(fir_filter_stream_stream_axis_0_shift_reg_6_reg[0]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_5_reg[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_5_reg[11] 
       (.C(ap_clk),
        .CE(in_stream_TREADY_int_regslice),
        .D(fir_filter_stream_stream_axis_0_shift_reg_6_reg[1]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_5_reg[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_5_reg[12] 
       (.C(ap_clk),
        .CE(in_stream_TREADY_int_regslice),
        .D(fir_filter_stream_stream_axis_0_shift_reg_6_reg[2]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_5_reg[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_5_reg[13] 
       (.C(ap_clk),
        .CE(in_stream_TREADY_int_regslice),
        .D(fir_filter_stream_stream_axis_0_shift_reg_6_reg[3]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_5_reg[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_5_reg[14] 
       (.C(ap_clk),
        .CE(in_stream_TREADY_int_regslice),
        .D(fir_filter_stream_stream_axis_0_shift_reg_6_reg[4]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_5_reg[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_5_reg[15] 
       (.C(ap_clk),
        .CE(in_stream_TREADY_int_regslice),
        .D(fir_filter_stream_stream_axis_0_shift_reg_6_reg[5]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_5_reg[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_6_reg[10] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state2),
        .D(fir_filter_stream_stream_axis_0_shift_reg_7_reg[0]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_6_reg[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_6_reg[11] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state2),
        .D(fir_filter_stream_stream_axis_0_shift_reg_7_reg[1]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_6_reg[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_6_reg[12] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state2),
        .D(fir_filter_stream_stream_axis_0_shift_reg_7_reg[2]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_6_reg[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_6_reg[13] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state2),
        .D(fir_filter_stream_stream_axis_0_shift_reg_7_reg[3]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_6_reg[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_6_reg[14] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state2),
        .D(fir_filter_stream_stream_axis_0_shift_reg_7_reg[4]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_6_reg[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_6_reg[15] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state2),
        .D(fir_filter_stream_stream_axis_0_shift_reg_7_reg[5]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_6_reg[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_7_reg[10] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state3),
        .D(fir_filter_stream_stream_axis_0_shift_reg_8_reg[0]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_7_reg[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_7_reg[11] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state3),
        .D(fir_filter_stream_stream_axis_0_shift_reg_8_reg[1]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_7_reg[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_7_reg[12] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state3),
        .D(fir_filter_stream_stream_axis_0_shift_reg_8_reg[2]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_7_reg[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_7_reg[13] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state3),
        .D(fir_filter_stream_stream_axis_0_shift_reg_8_reg[3]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_7_reg[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_7_reg[14] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state3),
        .D(fir_filter_stream_stream_axis_0_shift_reg_8_reg[4]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_7_reg[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_7_reg[15] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state3),
        .D(fir_filter_stream_stream_axis_0_shift_reg_8_reg[5]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_7_reg[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_8_reg[10] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state4),
        .D(fir_filter_stream_stream_axis_0_shift_reg_9_reg[0]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_8_reg[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_8_reg[11] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state4),
        .D(fir_filter_stream_stream_axis_0_shift_reg_9_reg[1]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_8_reg[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_8_reg[12] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state4),
        .D(fir_filter_stream_stream_axis_0_shift_reg_9_reg[2]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_8_reg[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_8_reg[13] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state4),
        .D(fir_filter_stream_stream_axis_0_shift_reg_9_reg[3]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_8_reg[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_8_reg[14] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state4),
        .D(fir_filter_stream_stream_axis_0_shift_reg_9_reg[4]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_8_reg[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_8_reg[15] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state4),
        .D(fir_filter_stream_stream_axis_0_shift_reg_9_reg[5]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_8_reg[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_9_reg[10] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state4),
        .D(x_fu_337_p3[10]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_9_reg[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_9_reg[11] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state4),
        .D(x_fu_337_p3[11]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_9_reg[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_9_reg[12] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state4),
        .D(x_fu_337_p3[12]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_9_reg[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_9_reg[13] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state4),
        .D(x_fu_337_p3[13]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_9_reg[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_9_reg[14] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state4),
        .D(x_fu_337_p3[14]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_9_reg[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_9_reg[15] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state4),
        .D(x_fu_337_p3[15]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_9_reg[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_reg[10] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state3),
        .D(fir_filter_stream_stream_axis_0_shift_reg_1_reg[0]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_reg[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_reg[11] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state3),
        .D(fir_filter_stream_stream_axis_0_shift_reg_1_reg[1]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_reg[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_reg[12] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state3),
        .D(fir_filter_stream_stream_axis_0_shift_reg_1_reg[2]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_reg[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_reg[13] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state3),
        .D(fir_filter_stream_stream_axis_0_shift_reg_1_reg[3]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_reg[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_reg[14] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state3),
        .D(fir_filter_stream_stream_axis_0_shift_reg_1_reg[4]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_reg[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_stream_stream_axis_0_shift_reg_reg[15] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state3),
        .D(fir_filter_stream_stream_axis_0_shift_reg_1_reg[5]),
        .Q(fir_filter_stream_stream_axis_0_shift_reg_reg[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg[10] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state4),
        .D(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg[0]),
        .Q(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg[11] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state4),
        .D(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg[1]),
        .Q(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg[12] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state4),
        .D(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg[2]),
        .Q(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg[13] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state4),
        .D(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg[3]),
        .Q(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg[14] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state4),
        .D(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg[4]),
        .Q(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg[15] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state4),
        .D(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg[5]),
        .Q(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_2_reg[10] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state2),
        .D(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_8_reg_584_reg[0]),
        .Q(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_2_reg[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_2_reg[11] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state2),
        .D(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_8_reg_584_reg[1]),
        .Q(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_2_reg[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_2_reg[12] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state2),
        .D(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_8_reg_584_reg[2]),
        .Q(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_2_reg[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_2_reg[13] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state2),
        .D(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_8_reg_584_reg[3]),
        .Q(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_2_reg[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_2_reg[14] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state2),
        .D(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_8_reg_584_reg[4]),
        .Q(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_2_reg[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_2_reg[15] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state2),
        .D(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_8_reg_584_reg[5]),
        .Q(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_2_reg[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_3_reg[10] 
       (.C(ap_clk),
        .CE(in_stream_TREADY_int_regslice),
        .D(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_4_reg[0]),
        .Q(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_3_reg[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_3_reg[11] 
       (.C(ap_clk),
        .CE(in_stream_TREADY_int_regslice),
        .D(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_4_reg[1]),
        .Q(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_3_reg[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_3_reg[12] 
       (.C(ap_clk),
        .CE(in_stream_TREADY_int_regslice),
        .D(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_4_reg[2]),
        .Q(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_3_reg[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_3_reg[13] 
       (.C(ap_clk),
        .CE(in_stream_TREADY_int_regslice),
        .D(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_4_reg[3]),
        .Q(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_3_reg[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_3_reg[14] 
       (.C(ap_clk),
        .CE(in_stream_TREADY_int_regslice),
        .D(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_4_reg[4]),
        .Q(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_3_reg[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_3_reg[15] 
       (.C(ap_clk),
        .CE(in_stream_TREADY_int_regslice),
        .D(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_4_reg[5]),
        .Q(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_3_reg[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_4_reg[10] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state2),
        .D(fir_filter_stream_stream_axis_0_shift_reg_reg[0]),
        .Q(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_4_reg[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_4_reg[11] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state2),
        .D(fir_filter_stream_stream_axis_0_shift_reg_reg[1]),
        .Q(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_4_reg[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_4_reg[12] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state2),
        .D(fir_filter_stream_stream_axis_0_shift_reg_reg[2]),
        .Q(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_4_reg[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_4_reg[13] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state2),
        .D(fir_filter_stream_stream_axis_0_shift_reg_reg[3]),
        .Q(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_4_reg[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_4_reg[14] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state2),
        .D(fir_filter_stream_stream_axis_0_shift_reg_reg[4]),
        .Q(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_4_reg[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_4_reg[15] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state2),
        .D(fir_filter_stream_stream_axis_0_shift_reg_reg[5]),
        .Q(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_4_reg[5]),
        .R(1'b0));
  FDRE \p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg[10] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state2),
        .D(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_2_reg[0]),
        .Q(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg[0]),
        .R(1'b0));
  FDRE \p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg[11] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state2),
        .D(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_2_reg[1]),
        .Q(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg[1]),
        .R(1'b0));
  FDRE \p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg[12] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state2),
        .D(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_2_reg[2]),
        .Q(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg[2]),
        .R(1'b0));
  FDRE \p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg[13] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state2),
        .D(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_2_reg[3]),
        .Q(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg[3]),
        .R(1'b0));
  FDRE \p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg[14] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state2),
        .D(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_2_reg[4]),
        .Q(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg[4]),
        .R(1'b0));
  FDRE \p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg[15] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state2),
        .D(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_2_reg[5]),
        .Q(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg[5]),
        .R(1'b0));
  FDRE \p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_8_reg_584_reg[10] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state1),
        .D(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_3_reg[0]),
        .Q(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_8_reg_584_reg[0]),
        .R(1'b0));
  FDRE \p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_8_reg_584_reg[11] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state1),
        .D(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_3_reg[1]),
        .Q(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_8_reg_584_reg[1]),
        .R(1'b0));
  FDRE \p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_8_reg_584_reg[12] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state1),
        .D(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_3_reg[2]),
        .Q(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_8_reg_584_reg[2]),
        .R(1'b0));
  FDRE \p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_8_reg_584_reg[13] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state1),
        .D(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_3_reg[3]),
        .Q(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_8_reg_584_reg[3]),
        .R(1'b0));
  FDRE \p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_8_reg_584_reg[14] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state1),
        .D(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_3_reg[4]),
        .Q(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_8_reg_584_reg[4]),
        .R(1'b0));
  FDRE \p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_8_reg_584_reg[15] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state1),
        .D(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_3_reg[5]),
        .Q(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_8_reg_584_reg[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_reg[10] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state4),
        .D(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg[0]),
        .Q(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_10_fu_391_p1[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_reg[11] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state4),
        .D(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg[1]),
        .Q(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_10_fu_391_p1[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_reg[12] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state4),
        .D(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg[2]),
        .Q(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_10_fu_391_p1[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_reg[13] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state4),
        .D(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg[3]),
        .Q(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_10_fu_391_p1[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_reg[14] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state4),
        .D(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg[4]),
        .Q(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_10_fu_391_p1[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_reg[15] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state4),
        .D(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg[5]),
        .Q(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_10_fu_391_p1[15]),
        .R(1'b0));
  design_1_fir_filter_0_1_fir_filter_regslice_both regslice_both_in_stream_V_data_V_U
       (.D(ap_NS_fsm[1]),
        .E(in_stream_TREADY_int_regslice),
        .Q(in_stream_TVALID_int_regslice),
        .SR(ap_rst_n_inv),
        .ack_in_t_reg_0(in_stream_TREADY),
        .\ap_CS_fsm_reg[1] ({ap_CS_fsm_state7,ap_CS_fsm_state6,ap_CS_fsm_state5,ap_CS_fsm_state4,ap_CS_fsm_state3,ap_CS_fsm_state2,ap_CS_fsm_state1}),
        .ap_clk(ap_clk),
        .\data_p1_reg[5]_0 ({regslice_both_in_stream_V_data_V_U_n_5,regslice_both_in_stream_V_data_V_U_n_6,regslice_both_in_stream_V_data_V_U_n_7,regslice_both_in_stream_V_data_V_U_n_8,regslice_both_in_stream_V_data_V_U_n_9,regslice_both_in_stream_V_data_V_U_n_10}),
        .grp_fu_533_ce(grp_fu_533_ce),
        .in_stream_TDATA(in_stream_TDATA[5:0]),
        .in_stream_TVALID(in_stream_TVALID));
  design_1_fir_filter_0_1_fir_filter_regslice_both__parameterized1 regslice_both_in_stream_V_last_V_U
       (.Q(in_stream_TVALID_int_regslice),
        .SR(ap_rst_n_inv),
        .ack_in_t_reg_0(ap_CS_fsm_state1),
        .ap_clk(ap_clk),
        .\data_p1_reg[0]_0 (regslice_both_in_stream_V_last_V_U_n_0),
        .in_stream_TLAST(in_stream_TLAST),
        .in_stream_TVALID(in_stream_TVALID));
  design_1_fir_filter_0_1_fir_filter_regslice_both_0 regslice_both_out_stream_V_data_V_U
       (.D({ap_NS_fsm[6:5],ap_NS_fsm[0]}),
        .E(load_p2),
        .Q({ap_CS_fsm_state7,ap_CS_fsm_state6,ap_CS_fsm_state5,ap_CS_fsm_state4,ap_CS_fsm_state3,ap_CS_fsm_state1}),
        .SR(ap_rst_n_inv),
        .\ap_CS_fsm_reg[0] (in_stream_TVALID_int_regslice),
        .ap_clk(ap_clk),
        .ap_rst_n(ap_rst_n),
        .\data_p2_reg[26]_0 (out_stream_TDATA_int_regslice),
        .grp_fu_563_ce(grp_fu_563_ce),
        .out_stream_TDATA({\^out_stream_TDATA [30],\^out_stream_TDATA [25:0]}),
        .out_stream_TREADY(out_stream_TREADY),
        .out_stream_TREADY_int_regslice(out_stream_TREADY_int_regslice),
        .out_stream_TVALID(out_stream_TVALID));
  design_1_fir_filter_0_1_fir_filter_regslice_both__parameterized0 regslice_both_out_stream_V_keep_V_U
       (.E(load_p2),
        .Q(ap_CS_fsm_state6),
        .SR(ap_rst_n_inv),
        .ap_clk(ap_clk),
        .out_stream_TREADY(out_stream_TREADY),
        .out_stream_TREADY_int_regslice(out_stream_TREADY_int_regslice),
        .out_stream_TSTRB(\^out_stream_TSTRB ));
  design_1_fir_filter_0_1_fir_filter_regslice_both__parameterized1_1 regslice_both_out_stream_V_last_V_U
       (.Q(ap_CS_fsm_state6),
        .SR(ap_rst_n_inv),
        .ap_clk(ap_clk),
        .curr_pkt_last_reg_574(curr_pkt_last_reg_574),
        .out_stream_TLAST(out_stream_TLAST),
        .out_stream_TREADY(out_stream_TREADY),
        .out_stream_TREADY_int_regslice(out_stream_TREADY_int_regslice));
  LUT2 #(
    .INIT(4'h8)) 
    \tmp10_reg_608[13]_i_2 
       (.I0(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg[2]),
        .I1(fir_filter_stream_stream_axis_0_shift_reg_8_reg[2]),
        .O(\tmp10_reg_608[13]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \tmp10_reg_608[13]_i_3 
       (.I0(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg[1]),
        .I1(fir_filter_stream_stream_axis_0_shift_reg_8_reg[1]),
        .O(\tmp10_reg_608[13]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \tmp10_reg_608[13]_i_4 
       (.I0(fir_filter_stream_stream_axis_0_shift_reg_8_reg[0]),
        .I1(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg[0]),
        .O(\tmp10_reg_608[13]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \tmp10_reg_608[13]_i_5 
       (.I0(fir_filter_stream_stream_axis_0_shift_reg_8_reg[2]),
        .I1(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg[2]),
        .I2(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg[3]),
        .I3(fir_filter_stream_stream_axis_0_shift_reg_8_reg[3]),
        .O(\tmp10_reg_608[13]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \tmp10_reg_608[13]_i_6 
       (.I0(fir_filter_stream_stream_axis_0_shift_reg_8_reg[1]),
        .I1(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg[1]),
        .I2(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg[2]),
        .I3(fir_filter_stream_stream_axis_0_shift_reg_8_reg[2]),
        .O(\tmp10_reg_608[13]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \tmp10_reg_608[13]_i_7 
       (.I0(fir_filter_stream_stream_axis_0_shift_reg_8_reg[0]),
        .I1(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg[0]),
        .I2(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg[1]),
        .I3(fir_filter_stream_stream_axis_0_shift_reg_8_reg[1]),
        .O(\tmp10_reg_608[13]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp10_reg_608[13]_i_8 
       (.I0(fir_filter_stream_stream_axis_0_shift_reg_8_reg[0]),
        .I1(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg[0]),
        .O(\tmp10_reg_608[13]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \tmp10_reg_608[16]_i_2 
       (.I0(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg[4]),
        .I1(fir_filter_stream_stream_axis_0_shift_reg_8_reg[4]),
        .O(\tmp10_reg_608[16]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \tmp10_reg_608[16]_i_3 
       (.I0(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg[3]),
        .I1(fir_filter_stream_stream_axis_0_shift_reg_8_reg[3]),
        .O(\tmp10_reg_608[16]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \tmp10_reg_608[16]_i_4 
       (.I0(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg[5]),
        .I1(fir_filter_stream_stream_axis_0_shift_reg_8_reg[5]),
        .O(\tmp10_reg_608[16]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \tmp10_reg_608[16]_i_5 
       (.I0(fir_filter_stream_stream_axis_0_shift_reg_8_reg[4]),
        .I1(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg[4]),
        .I2(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg[5]),
        .I3(fir_filter_stream_stream_axis_0_shift_reg_8_reg[5]),
        .O(\tmp10_reg_608[16]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \tmp10_reg_608[16]_i_6 
       (.I0(fir_filter_stream_stream_axis_0_shift_reg_8_reg[3]),
        .I1(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg[3]),
        .I2(p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg[4]),
        .I3(fir_filter_stream_stream_axis_0_shift_reg_8_reg[4]),
        .O(\tmp10_reg_608[16]_i_6_n_0 ));
  FDRE \tmp10_reg_608_reg[10] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state3),
        .D(p_0_in[0]),
        .Q(\tmp10_reg_608_reg_n_0_[10] ),
        .R(1'b0));
  FDRE \tmp10_reg_608_reg[11] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state3),
        .D(p_0_in[1]),
        .Q(\tmp10_reg_608_reg_n_0_[11] ),
        .R(1'b0));
  FDRE \tmp10_reg_608_reg[12] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state3),
        .D(p_0_in[2]),
        .Q(\tmp10_reg_608_reg_n_0_[12] ),
        .R(1'b0));
  FDRE \tmp10_reg_608_reg[13] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state3),
        .D(p_0_in[3]),
        .Q(\tmp10_reg_608_reg_n_0_[13] ),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \tmp10_reg_608_reg[13]_i_1 
       (.CI(1'b0),
        .CO({\tmp10_reg_608_reg[13]_i_1_n_0 ,\tmp10_reg_608_reg[13]_i_1_n_1 ,\tmp10_reg_608_reg[13]_i_1_n_2 ,\tmp10_reg_608_reg[13]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\tmp10_reg_608[13]_i_2_n_0 ,\tmp10_reg_608[13]_i_3_n_0 ,\tmp10_reg_608[13]_i_4_n_0 ,1'b0}),
        .O(p_0_in[3:0]),
        .S({\tmp10_reg_608[13]_i_5_n_0 ,\tmp10_reg_608[13]_i_6_n_0 ,\tmp10_reg_608[13]_i_7_n_0 ,\tmp10_reg_608[13]_i_8_n_0 }));
  FDRE \tmp10_reg_608_reg[14] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state3),
        .D(p_0_in[4]),
        .Q(\tmp10_reg_608_reg_n_0_[14] ),
        .R(1'b0));
  FDRE \tmp10_reg_608_reg[15] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state3),
        .D(p_0_in[5]),
        .Q(\tmp10_reg_608_reg_n_0_[15] ),
        .R(1'b0));
  FDRE \tmp10_reg_608_reg[16] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state3),
        .D(p_0_in[6]),
        .Q(p_shl27_fu_413_p10),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \tmp10_reg_608_reg[16]_i_1 
       (.CI(\tmp10_reg_608_reg[13]_i_1_n_0 ),
        .CO({\NLW_tmp10_reg_608_reg[16]_i_1_CO_UNCONNECTED [3:2],\tmp10_reg_608_reg[16]_i_1_n_2 ,\tmp10_reg_608_reg[16]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,\tmp10_reg_608[16]_i_2_n_0 ,\tmp10_reg_608[16]_i_3_n_0 }),
        .O({\NLW_tmp10_reg_608_reg[16]_i_1_O_UNCONNECTED [3],p_0_in[6:4]}),
        .S({1'b0,\tmp10_reg_608[16]_i_4_n_0 ,\tmp10_reg_608[16]_i_5_n_0 ,\tmp10_reg_608[16]_i_6_n_0 }));
  FDRE \trunc_ln18_reg_579_reg[0] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state1),
        .D(regslice_both_in_stream_V_data_V_U_n_10),
        .Q(x_fu_337_p3[10]),
        .R(1'b0));
  FDRE \trunc_ln18_reg_579_reg[1] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state1),
        .D(regslice_both_in_stream_V_data_V_U_n_9),
        .Q(x_fu_337_p3[11]),
        .R(1'b0));
  FDRE \trunc_ln18_reg_579_reg[2] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state1),
        .D(regslice_both_in_stream_V_data_V_U_n_8),
        .Q(x_fu_337_p3[12]),
        .R(1'b0));
  FDRE \trunc_ln18_reg_579_reg[3] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state1),
        .D(regslice_both_in_stream_V_data_V_U_n_7),
        .Q(x_fu_337_p3[13]),
        .R(1'b0));
  FDRE \trunc_ln18_reg_579_reg[4] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state1),
        .D(regslice_both_in_stream_V_data_V_U_n_6),
        .Q(x_fu_337_p3[14]),
        .R(1'b0));
  FDRE \trunc_ln18_reg_579_reg[5] 
       (.C(ap_clk),
        .CE(ap_CS_fsm_state1),
        .D(regslice_both_in_stream_V_data_V_U_n_5),
        .Q(x_fu_337_p3[15]),
        .R(1'b0));
endmodule

module design_1_fir_filter_0_1_fir_filter_am_addmul_16s_16s_7ns_25_4_1
   (PCOUT,
    Q,
    grp_fu_533_ce,
    ap_clk,
    p_reg_reg,
    p_reg_reg_0);
  output [47:0]PCOUT;
  input [0:0]Q;
  input grp_fu_533_ce;
  input ap_clk;
  input [5:0]p_reg_reg;
  input [5:0]p_reg_reg_0;

  wire [47:0]PCOUT;
  wire [0:0]Q;
  wire ap_clk;
  wire grp_fu_533_ce;
  wire [5:0]p_reg_reg;
  wire [5:0]p_reg_reg_0;

  design_1_fir_filter_0_1_fir_filter_am_addmul_16s_16s_7ns_25_4_1_DSP48_0 fir_filter_am_addmul_16s_16s_7ns_25_4_1_DSP48_0_U
       (.PCOUT(PCOUT),
        .Q(Q),
        .ap_clk(ap_clk),
        .grp_fu_533_ce(grp_fu_533_ce),
        .p_reg_reg_0(p_reg_reg),
        .p_reg_reg_1(p_reg_reg_0));
endmodule

module design_1_fir_filter_0_1_fir_filter_am_addmul_16s_16s_7ns_25_4_1_DSP48_0
   (PCOUT,
    Q,
    grp_fu_533_ce,
    ap_clk,
    p_reg_reg_0,
    p_reg_reg_1);
  output [47:0]PCOUT;
  input [0:0]Q;
  input grp_fu_533_ce;
  input ap_clk;
  input [5:0]p_reg_reg_0;
  input [5:0]p_reg_reg_1;

  wire [47:0]PCOUT;
  wire [0:0]Q;
  wire ap_clk;
  wire grp_fu_533_ce;
  wire [5:0]p_reg_reg_0;
  wire [5:0]p_reg_reg_1;
  wire NLW_p_reg_reg_CARRYCASCOUT_UNCONNECTED;
  wire NLW_p_reg_reg_MULTSIGNOUT_UNCONNECTED;
  wire NLW_p_reg_reg_OVERFLOW_UNCONNECTED;
  wire NLW_p_reg_reg_PATTERNBDETECT_UNCONNECTED;
  wire NLW_p_reg_reg_PATTERNDETECT_UNCONNECTED;
  wire NLW_p_reg_reg_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_p_reg_reg_ACOUT_UNCONNECTED;
  wire [17:0]NLW_p_reg_reg_BCOUT_UNCONNECTED;
  wire [3:0]NLW_p_reg_reg_CARRYOUT_UNCONNECTED;
  wire [47:0]NLW_p_reg_reg_P_UNCONNECTED;

  DSP48E1 #(
    .ACASCREG(1),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(1),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(1),
    .BREG(1),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("TRUE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    p_reg_reg
       (.A({p_reg_reg_1[5],p_reg_reg_1[5],p_reg_reg_1[5],p_reg_reg_1[5],p_reg_reg_1[5],p_reg_reg_1[5],p_reg_reg_1[5],p_reg_reg_1[5],p_reg_reg_1[5],p_reg_reg_1[5],p_reg_reg_1[5],p_reg_reg_1[5],p_reg_reg_1[5],p_reg_reg_1[5],p_reg_reg_1,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_p_reg_reg_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b1,1'b0,1'b0,1'b1,1'b1,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_p_reg_reg_BCOUT_UNCONNECTED[17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_p_reg_reg_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_p_reg_reg_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(Q),
        .CEAD(grp_fu_533_ce),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(grp_fu_533_ce),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(Q),
        .CEINMODE(1'b0),
        .CEM(grp_fu_533_ce),
        .CEP(grp_fu_533_ce),
        .CLK(ap_clk),
        .D({p_reg_reg_0[5],p_reg_reg_0[5],p_reg_reg_0[5],p_reg_reg_0[5],p_reg_reg_0[5],p_reg_reg_0[5],p_reg_reg_0[5],p_reg_reg_0[5],p_reg_reg_0[5],p_reg_reg_0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b1,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_p_reg_reg_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_p_reg_reg_OVERFLOW_UNCONNECTED),
        .P(NLW_p_reg_reg_P_UNCONNECTED[47:0]),
        .PATTERNBDETECT(NLW_p_reg_reg_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_p_reg_reg_PATTERNDETECT_UNCONNECTED),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(PCOUT),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(1'b0),
        .UNDERFLOW(NLW_p_reg_reg_UNDERFLOW_UNCONNECTED));
endmodule

module design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_21s_25_4_1
   (P,
    Q,
    ap_clk,
    p_reg_reg,
    p_reg_reg_0,
    p_reg_reg_i_4__0,
    p_reg_reg_i_4__0_0);
  output [24:0]P;
  input [1:0]Q;
  input ap_clk;
  input [5:0]p_reg_reg;
  input [5:0]p_reg_reg_0;
  input [5:0]p_reg_reg_i_4__0;
  input [5:0]p_reg_reg_i_4__0_0;

  wire [24:0]P;
  wire [1:0]Q;
  wire ap_clk;
  wire [5:0]p_reg_reg;
  wire [5:0]p_reg_reg_0;
  wire [5:0]p_reg_reg_i_4__0;
  wire [5:0]p_reg_reg_i_4__0_0;

  design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_21s_25_4_1_DSP48_0 fir_filter_ama_addmuladd_16s_16s_7ns_21s_25_4_1_DSP48_0_U
       (.P(P),
        .Q(Q),
        .ap_clk(ap_clk),
        .p_reg_reg_0(p_reg_reg),
        .p_reg_reg_1(p_reg_reg_0),
        .p_reg_reg_i_4__0_0(p_reg_reg_i_4__0),
        .p_reg_reg_i_4__0_1(p_reg_reg_i_4__0_0));
endmodule

module design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_21s_25_4_1_DSP48_0
   (P,
    Q,
    ap_clk,
    p_reg_reg_0,
    p_reg_reg_1,
    p_reg_reg_i_4__0_0,
    p_reg_reg_i_4__0_1);
  output [24:0]P;
  input [1:0]Q;
  input ap_clk;
  input [5:0]p_reg_reg_0;
  input [5:0]p_reg_reg_1;
  input [5:0]p_reg_reg_i_4__0_0;
  input [5:0]p_reg_reg_i_4__0_1;

  wire [20:13]C;
  wire [24:0]P;
  wire [1:0]Q;
  wire ap_clk;
  wire [5:0]p_reg_reg_0;
  wire [5:0]p_reg_reg_1;
  wire p_reg_reg_i_10__0_n_0;
  wire p_reg_reg_i_11__0_n_0;
  wire p_reg_reg_i_12__0_n_0;
  wire p_reg_reg_i_13__0_n_0;
  wire p_reg_reg_i_14__0_n_0;
  wire p_reg_reg_i_15__0_n_0;
  wire p_reg_reg_i_16__0_n_0;
  wire p_reg_reg_i_17__0_n_0;
  wire p_reg_reg_i_18__0_n_0;
  wire p_reg_reg_i_1__1_n_1;
  wire p_reg_reg_i_1__1_n_2;
  wire p_reg_reg_i_1__1_n_3;
  wire p_reg_reg_i_2__0_n_0;
  wire p_reg_reg_i_2__0_n_1;
  wire p_reg_reg_i_2__0_n_2;
  wire p_reg_reg_i_2__0_n_3;
  wire p_reg_reg_i_3__0_n_0;
  wire p_reg_reg_i_3__0_n_1;
  wire p_reg_reg_i_3__0_n_2;
  wire p_reg_reg_i_3__0_n_3;
  wire [5:0]p_reg_reg_i_4__0_0;
  wire [5:0]p_reg_reg_i_4__0_1;
  wire p_reg_reg_i_4__0_n_0;
  wire p_reg_reg_i_4__0_n_2;
  wire p_reg_reg_i_4__0_n_3;
  wire p_reg_reg_i_5__0_n_0;
  wire p_reg_reg_i_6__0_n_0;
  wire p_reg_reg_i_7__0_n_0;
  wire p_reg_reg_i_8_n_0;
  wire p_reg_reg_i_9__0_n_0;
  wire [11:10]tmp14_fu_459_p2;
  wire [15:12]tmp14_fu_459_p2__0;
  wire NLW_p_reg_reg_CARRYCASCOUT_UNCONNECTED;
  wire NLW_p_reg_reg_MULTSIGNOUT_UNCONNECTED;
  wire NLW_p_reg_reg_OVERFLOW_UNCONNECTED;
  wire NLW_p_reg_reg_PATTERNBDETECT_UNCONNECTED;
  wire NLW_p_reg_reg_PATTERNDETECT_UNCONNECTED;
  wire NLW_p_reg_reg_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_p_reg_reg_ACOUT_UNCONNECTED;
  wire [17:0]NLW_p_reg_reg_BCOUT_UNCONNECTED;
  wire [3:0]NLW_p_reg_reg_CARRYOUT_UNCONNECTED;
  wire [47:25]NLW_p_reg_reg_P_UNCONNECTED;
  wire [47:0]NLW_p_reg_reg_PCOUT_UNCONNECTED;
  wire [3:3]NLW_p_reg_reg_i_1__1_CO_UNCONNECTED;
  wire [0:0]NLW_p_reg_reg_i_3__0_O_UNCONNECTED;
  wire [2:2]NLW_p_reg_reg_i_4__0_CO_UNCONNECTED;
  wire [3:3]NLW_p_reg_reg_i_4__0_O_UNCONNECTED;

  DSP48E1 #(
    .ACASCREG(1),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(1),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(1),
    .BREG(1),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(0),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("TRUE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    p_reg_reg
       (.A({p_reg_reg_1[5],p_reg_reg_1[5],p_reg_reg_1[5],p_reg_reg_1[5],p_reg_reg_1[5],p_reg_reg_1[5],p_reg_reg_1[5],p_reg_reg_1[5],p_reg_reg_1[5],p_reg_reg_1[5],p_reg_reg_1[5],p_reg_reg_1[5],p_reg_reg_1[5],p_reg_reg_1[5],p_reg_reg_1,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_p_reg_reg_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b1,1'b1,1'b1,1'b0,1'b1,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_p_reg_reg_BCOUT_UNCONNECTED[17:0]),
        .C({C[20],C[20],C[20],C[20],C[20],C[20],C[20],C[20],C[20],C[20],C[20],C[20],C[20],C[20],C[20],C[20],C[20],C[20],C[20],C[20],C[20],C[20],C[20],C[20],C[20],C[20],C[20],C,tmp14_fu_459_p2,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_p_reg_reg_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_p_reg_reg_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(Q[1]),
        .CEAD(1'b1),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b1),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(Q[0]),
        .CEINMODE(1'b0),
        .CEM(1'b1),
        .CEP(1'b1),
        .CLK(ap_clk),
        .D({p_reg_reg_0[5],p_reg_reg_0[5],p_reg_reg_0[5],p_reg_reg_0[5],p_reg_reg_0[5],p_reg_reg_0[5],p_reg_reg_0[5],p_reg_reg_0[5],p_reg_reg_0[5],p_reg_reg_0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b1,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_p_reg_reg_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_p_reg_reg_OVERFLOW_UNCONNECTED),
        .P({NLW_p_reg_reg_P_UNCONNECTED[47:25],P}),
        .PATTERNBDETECT(NLW_p_reg_reg_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_p_reg_reg_PATTERNDETECT_UNCONNECTED),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(NLW_p_reg_reg_PCOUT_UNCONNECTED[47:0]),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(1'b0),
        .UNDERFLOW(NLW_p_reg_reg_UNDERFLOW_UNCONNECTED));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_10__0
       (.I0(tmp14_fu_459_p2[11]),
        .I1(tmp14_fu_459_p2__0[13]),
        .O(p_reg_reg_i_10__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_11__0
       (.I0(tmp14_fu_459_p2[10]),
        .I1(tmp14_fu_459_p2__0[12]),
        .O(p_reg_reg_i_11__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_12__0
       (.I0(p_reg_reg_i_4__0_0[2]),
        .I1(p_reg_reg_i_4__0_1[2]),
        .O(p_reg_reg_i_12__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_13__0
       (.I0(p_reg_reg_i_4__0_0[1]),
        .I1(p_reg_reg_i_4__0_1[1]),
        .O(p_reg_reg_i_13__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_14__0
       (.I0(p_reg_reg_i_4__0_0[0]),
        .I1(p_reg_reg_i_4__0_1[0]),
        .O(p_reg_reg_i_14__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    p_reg_reg_i_15__0
       (.I0(p_reg_reg_i_4__0_0[5]),
        .O(p_reg_reg_i_15__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_16__0
       (.I0(p_reg_reg_i_4__0_0[5]),
        .I1(p_reg_reg_i_4__0_1[5]),
        .O(p_reg_reg_i_16__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_17__0
       (.I0(p_reg_reg_i_4__0_0[4]),
        .I1(p_reg_reg_i_4__0_1[4]),
        .O(p_reg_reg_i_17__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_18__0
       (.I0(p_reg_reg_i_4__0_0[3]),
        .I1(p_reg_reg_i_4__0_1[3]),
        .O(p_reg_reg_i_18__0_n_0));
  CARRY4 p_reg_reg_i_1__1
       (.CI(p_reg_reg_i_2__0_n_0),
        .CO({NLW_p_reg_reg_i_1__1_CO_UNCONNECTED[3],p_reg_reg_i_1__1_n_1,p_reg_reg_i_1__1_n_2,p_reg_reg_i_1__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,tmp14_fu_459_p2__0[15],p_reg_reg_i_4__0_n_0,tmp14_fu_459_p2__0[14]}),
        .O(C[20:17]),
        .S({1'b1,p_reg_reg_i_5__0_n_0,p_reg_reg_i_6__0_n_0,p_reg_reg_i_7__0_n_0}));
  CARRY4 p_reg_reg_i_2__0
       (.CI(1'b0),
        .CO({p_reg_reg_i_2__0_n_0,p_reg_reg_i_2__0_n_1,p_reg_reg_i_2__0_n_2,p_reg_reg_i_2__0_n_3}),
        .CYINIT(1'b0),
        .DI({tmp14_fu_459_p2__0[13:12],tmp14_fu_459_p2}),
        .O(C[16:13]),
        .S({p_reg_reg_i_8_n_0,p_reg_reg_i_9__0_n_0,p_reg_reg_i_10__0_n_0,p_reg_reg_i_11__0_n_0}));
  CARRY4 p_reg_reg_i_3__0
       (.CI(1'b0),
        .CO({p_reg_reg_i_3__0_n_0,p_reg_reg_i_3__0_n_1,p_reg_reg_i_3__0_n_2,p_reg_reg_i_3__0_n_3}),
        .CYINIT(1'b0),
        .DI({p_reg_reg_i_4__0_0[2:0],1'b0}),
        .O({tmp14_fu_459_p2__0[12],tmp14_fu_459_p2,NLW_p_reg_reg_i_3__0_O_UNCONNECTED[0]}),
        .S({p_reg_reg_i_12__0_n_0,p_reg_reg_i_13__0_n_0,p_reg_reg_i_14__0_n_0,1'b0}));
  CARRY4 p_reg_reg_i_4__0
       (.CI(p_reg_reg_i_3__0_n_0),
        .CO({p_reg_reg_i_4__0_n_0,NLW_p_reg_reg_i_4__0_CO_UNCONNECTED[2],p_reg_reg_i_4__0_n_2,p_reg_reg_i_4__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,p_reg_reg_i_15__0_n_0,p_reg_reg_i_4__0_0[4:3]}),
        .O({NLW_p_reg_reg_i_4__0_O_UNCONNECTED[3],tmp14_fu_459_p2__0[15:13]}),
        .S({1'b1,p_reg_reg_i_16__0_n_0,p_reg_reg_i_17__0_n_0,p_reg_reg_i_18__0_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_5__0
       (.I0(tmp14_fu_459_p2__0[15]),
        .I1(p_reg_reg_i_4__0_n_0),
        .O(p_reg_reg_i_5__0_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_reg_reg_i_6__0
       (.I0(p_reg_reg_i_4__0_n_0),
        .I1(tmp14_fu_459_p2__0[15]),
        .O(p_reg_reg_i_6__0_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_reg_reg_i_7__0
       (.I0(p_reg_reg_i_4__0_n_0),
        .I1(tmp14_fu_459_p2__0[14]),
        .O(p_reg_reg_i_7__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_8
       (.I0(tmp14_fu_459_p2__0[13]),
        .I1(tmp14_fu_459_p2__0[15]),
        .O(p_reg_reg_i_8_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_9__0
       (.I0(tmp14_fu_459_p2__0[12]),
        .I1(tmp14_fu_459_p2__0[14]),
        .O(p_reg_reg_i_9__0_n_0));
endmodule

module design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_25s_25_4_1
   (D,
    Q,
    ap_clk,
    p_reg_reg,
    p_reg_reg_0,
    PCOUT,
    \add_ln32_4_reg_634_reg[23] );
  output [24:0]D;
  input [1:0]Q;
  input ap_clk;
  input [5:0]p_reg_reg;
  input [5:0]p_reg_reg_0;
  input [47:0]PCOUT;
  input [10:0]\add_ln32_4_reg_634_reg[23] ;

  wire [24:0]D;
  wire [47:0]PCOUT;
  wire [1:0]Q;
  wire [10:0]\add_ln32_4_reg_634_reg[23] ;
  wire ap_clk;
  wire [5:0]p_reg_reg;
  wire [5:0]p_reg_reg_0;

  design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_25s_25_4_1_DSP48_0 fir_filter_ama_addmuladd_16s_16s_7ns_25s_25_4_1_DSP48_0_U
       (.D(D),
        .PCOUT(PCOUT),
        .Q(Q),
        .\add_ln32_4_reg_634_reg[23] (\add_ln32_4_reg_634_reg[23] ),
        .ap_clk(ap_clk),
        .p_reg_reg_0(p_reg_reg),
        .p_reg_reg_1(p_reg_reg_0));
endmodule

module design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_25s_25_4_1_DSP48_0
   (D,
    Q,
    ap_clk,
    p_reg_reg_0,
    p_reg_reg_1,
    PCOUT,
    \add_ln32_4_reg_634_reg[23] );
  output [24:0]D;
  input [1:0]Q;
  input ap_clk;
  input [5:0]p_reg_reg_0;
  input [5:0]p_reg_reg_1;
  input [47:0]PCOUT;
  input [10:0]\add_ln32_4_reg_634_reg[23] ;

  wire [24:0]D;
  wire [47:0]PCOUT;
  wire [1:0]Q;
  wire \add_ln32_4_reg_634[15]_i_2_n_0 ;
  wire \add_ln32_4_reg_634[15]_i_3_n_0 ;
  wire \add_ln32_4_reg_634[15]_i_4_n_0 ;
  wire \add_ln32_4_reg_634[15]_i_5_n_0 ;
  wire \add_ln32_4_reg_634[19]_i_2_n_0 ;
  wire \add_ln32_4_reg_634[19]_i_3_n_0 ;
  wire \add_ln32_4_reg_634[19]_i_4_n_0 ;
  wire \add_ln32_4_reg_634[19]_i_5_n_0 ;
  wire \add_ln32_4_reg_634[23]_i_2_n_0 ;
  wire \add_ln32_4_reg_634[23]_i_3_n_0 ;
  wire \add_ln32_4_reg_634[23]_i_4_n_0 ;
  wire \add_ln32_4_reg_634[23]_i_5_n_0 ;
  wire \add_ln32_4_reg_634[23]_i_6_n_0 ;
  wire \add_ln32_4_reg_634[24]_i_2_n_0 ;
  wire \add_ln32_4_reg_634_reg[15]_i_1_n_0 ;
  wire \add_ln32_4_reg_634_reg[15]_i_1_n_1 ;
  wire \add_ln32_4_reg_634_reg[15]_i_1_n_2 ;
  wire \add_ln32_4_reg_634_reg[15]_i_1_n_3 ;
  wire \add_ln32_4_reg_634_reg[19]_i_1_n_0 ;
  wire \add_ln32_4_reg_634_reg[19]_i_1_n_1 ;
  wire \add_ln32_4_reg_634_reg[19]_i_1_n_2 ;
  wire \add_ln32_4_reg_634_reg[19]_i_1_n_3 ;
  wire [10:0]\add_ln32_4_reg_634_reg[23] ;
  wire \add_ln32_4_reg_634_reg[23]_i_1_n_0 ;
  wire \add_ln32_4_reg_634_reg[23]_i_1_n_1 ;
  wire \add_ln32_4_reg_634_reg[23]_i_1_n_2 ;
  wire \add_ln32_4_reg_634_reg[23]_i_1_n_3 ;
  wire ap_clk;
  wire [5:0]p_reg_reg_0;
  wire [5:0]p_reg_reg_1;
  wire p_reg_reg_n_81;
  wire p_reg_reg_n_82;
  wire p_reg_reg_n_83;
  wire p_reg_reg_n_84;
  wire p_reg_reg_n_85;
  wire p_reg_reg_n_86;
  wire p_reg_reg_n_87;
  wire p_reg_reg_n_88;
  wire p_reg_reg_n_89;
  wire p_reg_reg_n_90;
  wire p_reg_reg_n_91;
  wire p_reg_reg_n_92;
  wire p_reg_reg_n_93;
  wire [3:0]\NLW_add_ln32_4_reg_634_reg[24]_i_1_CO_UNCONNECTED ;
  wire [3:1]\NLW_add_ln32_4_reg_634_reg[24]_i_1_O_UNCONNECTED ;
  wire NLW_p_reg_reg_CARRYCASCOUT_UNCONNECTED;
  wire NLW_p_reg_reg_MULTSIGNOUT_UNCONNECTED;
  wire NLW_p_reg_reg_OVERFLOW_UNCONNECTED;
  wire NLW_p_reg_reg_PATTERNBDETECT_UNCONNECTED;
  wire NLW_p_reg_reg_PATTERNDETECT_UNCONNECTED;
  wire NLW_p_reg_reg_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_p_reg_reg_ACOUT_UNCONNECTED;
  wire [17:0]NLW_p_reg_reg_BCOUT_UNCONNECTED;
  wire [3:0]NLW_p_reg_reg_CARRYOUT_UNCONNECTED;
  wire [47:25]NLW_p_reg_reg_P_UNCONNECTED;
  wire [47:0]NLW_p_reg_reg_PCOUT_UNCONNECTED;

  LUT2 #(
    .INIT(4'h6)) 
    \add_ln32_4_reg_634[15]_i_2 
       (.I0(\add_ln32_4_reg_634_reg[23] [3]),
        .I1(p_reg_reg_n_90),
        .O(\add_ln32_4_reg_634[15]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \add_ln32_4_reg_634[15]_i_3 
       (.I0(\add_ln32_4_reg_634_reg[23] [2]),
        .I1(p_reg_reg_n_91),
        .O(\add_ln32_4_reg_634[15]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \add_ln32_4_reg_634[15]_i_4 
       (.I0(\add_ln32_4_reg_634_reg[23] [1]),
        .I1(p_reg_reg_n_92),
        .O(\add_ln32_4_reg_634[15]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \add_ln32_4_reg_634[15]_i_5 
       (.I0(\add_ln32_4_reg_634_reg[23] [0]),
        .I1(p_reg_reg_n_93),
        .O(\add_ln32_4_reg_634[15]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \add_ln32_4_reg_634[19]_i_2 
       (.I0(\add_ln32_4_reg_634_reg[23] [7]),
        .I1(p_reg_reg_n_86),
        .O(\add_ln32_4_reg_634[19]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \add_ln32_4_reg_634[19]_i_3 
       (.I0(\add_ln32_4_reg_634_reg[23] [6]),
        .I1(p_reg_reg_n_87),
        .O(\add_ln32_4_reg_634[19]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \add_ln32_4_reg_634[19]_i_4 
       (.I0(\add_ln32_4_reg_634_reg[23] [5]),
        .I1(p_reg_reg_n_88),
        .O(\add_ln32_4_reg_634[19]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \add_ln32_4_reg_634[19]_i_5 
       (.I0(\add_ln32_4_reg_634_reg[23] [4]),
        .I1(p_reg_reg_n_89),
        .O(\add_ln32_4_reg_634[19]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \add_ln32_4_reg_634[23]_i_2 
       (.I0(p_reg_reg_n_83),
        .O(\add_ln32_4_reg_634[23]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \add_ln32_4_reg_634[23]_i_3 
       (.I0(p_reg_reg_n_83),
        .I1(p_reg_reg_n_82),
        .O(\add_ln32_4_reg_634[23]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \add_ln32_4_reg_634[23]_i_4 
       (.I0(p_reg_reg_n_83),
        .I1(\add_ln32_4_reg_634_reg[23] [10]),
        .O(\add_ln32_4_reg_634[23]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \add_ln32_4_reg_634[23]_i_5 
       (.I0(\add_ln32_4_reg_634_reg[23] [9]),
        .I1(p_reg_reg_n_84),
        .O(\add_ln32_4_reg_634[23]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \add_ln32_4_reg_634[23]_i_6 
       (.I0(\add_ln32_4_reg_634_reg[23] [8]),
        .I1(p_reg_reg_n_85),
        .O(\add_ln32_4_reg_634[23]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \add_ln32_4_reg_634[24]_i_2 
       (.I0(p_reg_reg_n_82),
        .I1(p_reg_reg_n_81),
        .O(\add_ln32_4_reg_634[24]_i_2_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \add_ln32_4_reg_634_reg[15]_i_1 
       (.CI(1'b0),
        .CO({\add_ln32_4_reg_634_reg[15]_i_1_n_0 ,\add_ln32_4_reg_634_reg[15]_i_1_n_1 ,\add_ln32_4_reg_634_reg[15]_i_1_n_2 ,\add_ln32_4_reg_634_reg[15]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(\add_ln32_4_reg_634_reg[23] [3:0]),
        .O(D[15:12]),
        .S({\add_ln32_4_reg_634[15]_i_2_n_0 ,\add_ln32_4_reg_634[15]_i_3_n_0 ,\add_ln32_4_reg_634[15]_i_4_n_0 ,\add_ln32_4_reg_634[15]_i_5_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \add_ln32_4_reg_634_reg[19]_i_1 
       (.CI(\add_ln32_4_reg_634_reg[15]_i_1_n_0 ),
        .CO({\add_ln32_4_reg_634_reg[19]_i_1_n_0 ,\add_ln32_4_reg_634_reg[19]_i_1_n_1 ,\add_ln32_4_reg_634_reg[19]_i_1_n_2 ,\add_ln32_4_reg_634_reg[19]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(\add_ln32_4_reg_634_reg[23] [7:4]),
        .O(D[19:16]),
        .S({\add_ln32_4_reg_634[19]_i_2_n_0 ,\add_ln32_4_reg_634[19]_i_3_n_0 ,\add_ln32_4_reg_634[19]_i_4_n_0 ,\add_ln32_4_reg_634[19]_i_5_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \add_ln32_4_reg_634_reg[23]_i_1 
       (.CI(\add_ln32_4_reg_634_reg[19]_i_1_n_0 ),
        .CO({\add_ln32_4_reg_634_reg[23]_i_1_n_0 ,\add_ln32_4_reg_634_reg[23]_i_1_n_1 ,\add_ln32_4_reg_634_reg[23]_i_1_n_2 ,\add_ln32_4_reg_634_reg[23]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({p_reg_reg_n_83,\add_ln32_4_reg_634[23]_i_2_n_0 ,\add_ln32_4_reg_634_reg[23] [9:8]}),
        .O(D[23:20]),
        .S({\add_ln32_4_reg_634[23]_i_3_n_0 ,\add_ln32_4_reg_634[23]_i_4_n_0 ,\add_ln32_4_reg_634[23]_i_5_n_0 ,\add_ln32_4_reg_634[23]_i_6_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \add_ln32_4_reg_634_reg[24]_i_1 
       (.CI(\add_ln32_4_reg_634_reg[23]_i_1_n_0 ),
        .CO(\NLW_add_ln32_4_reg_634_reg[24]_i_1_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_add_ln32_4_reg_634_reg[24]_i_1_O_UNCONNECTED [3:1],D[24]}),
        .S({1'b0,1'b0,1'b0,\add_ln32_4_reg_634[24]_i_2_n_0 }));
  DSP48E1 #(
    .ACASCREG(1),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(1),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(1),
    .BREG(1),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("TRUE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    p_reg_reg
       (.A({p_reg_reg_1[5],p_reg_reg_1[5],p_reg_reg_1[5],p_reg_reg_1[5],p_reg_reg_1[5],p_reg_reg_1[5],p_reg_reg_1[5],p_reg_reg_1[5],p_reg_reg_1[5],p_reg_reg_1[5],p_reg_reg_1[5],p_reg_reg_1[5],p_reg_reg_1[5],p_reg_reg_1[5],p_reg_reg_1,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_p_reg_reg_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b0,1'b0,1'b1}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_p_reg_reg_BCOUT_UNCONNECTED[17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_p_reg_reg_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_p_reg_reg_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(Q[0]),
        .CEAD(1'b1),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b1),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(Q[1]),
        .CEINMODE(1'b0),
        .CEM(1'b1),
        .CEP(1'b1),
        .CLK(ap_clk),
        .D({p_reg_reg_0[5],p_reg_reg_0[5],p_reg_reg_0[5],p_reg_reg_0[5],p_reg_reg_0[5],p_reg_reg_0[5],p_reg_reg_0[5],p_reg_reg_0[5],p_reg_reg_0[5],p_reg_reg_0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b1,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_p_reg_reg_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_p_reg_reg_OVERFLOW_UNCONNECTED),
        .P({NLW_p_reg_reg_P_UNCONNECTED[47:25],p_reg_reg_n_81,p_reg_reg_n_82,p_reg_reg_n_83,p_reg_reg_n_84,p_reg_reg_n_85,p_reg_reg_n_86,p_reg_reg_n_87,p_reg_reg_n_88,p_reg_reg_n_89,p_reg_reg_n_90,p_reg_reg_n_91,p_reg_reg_n_92,p_reg_reg_n_93,D[11:0]}),
        .PATTERNBDETECT(NLW_p_reg_reg_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_p_reg_reg_PATTERNDETECT_UNCONNECTED),
        .PCIN(PCOUT),
        .PCOUT(NLW_p_reg_reg_PCOUT_UNCONNECTED[47:0]),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(1'b0),
        .UNDERFLOW(NLW_p_reg_reg_UNDERFLOW_UNCONNECTED));
endmodule

module design_1_fir_filter_0_1_fir_filter_ama_addmuladd_17s_17s_8ns_25s_26_4_1
   (p_reg_reg,
    grp_fu_563_ce,
    ap_clk,
    P,
    Q,
    p_reg_reg_0,
    p_reg_reg_1,
    p_reg_reg_2,
    p_reg_reg_3);
  output [26:0]p_reg_reg;
  input grp_fu_563_ce;
  input ap_clk;
  input [24:0]P;
  input [24:0]Q;
  input [5:0]p_reg_reg_0;
  input [5:0]p_reg_reg_1;
  input [5:0]p_reg_reg_2;
  input [5:0]p_reg_reg_3;

  wire [24:0]P;
  wire [24:0]Q;
  wire ap_clk;
  wire grp_fu_563_ce;
  wire [26:0]p_reg_reg;
  wire [5:0]p_reg_reg_0;
  wire [5:0]p_reg_reg_1;
  wire [5:0]p_reg_reg_2;
  wire [5:0]p_reg_reg_3;

  design_1_fir_filter_0_1_fir_filter_ama_addmuladd_17s_17s_8ns_25s_26_4_1_DSP48_0 fir_filter_ama_addmuladd_17s_17s_8ns_25s_26_4_1_DSP48_0_U
       (.P(P),
        .Q(Q),
        .ap_clk(ap_clk),
        .grp_fu_563_ce(grp_fu_563_ce),
        .p_reg_reg_0(p_reg_reg),
        .p_reg_reg_1(p_reg_reg_0),
        .p_reg_reg_2(p_reg_reg_1),
        .p_reg_reg_3(p_reg_reg_2),
        .p_reg_reg_4(p_reg_reg_3));
endmodule

module design_1_fir_filter_0_1_fir_filter_ama_addmuladd_17s_17s_8ns_25s_26_4_1_DSP48_0
   (p_reg_reg_0,
    grp_fu_563_ce,
    ap_clk,
    P,
    Q,
    p_reg_reg_1,
    p_reg_reg_2,
    p_reg_reg_3,
    p_reg_reg_4);
  output [26:0]p_reg_reg_0;
  input grp_fu_563_ce;
  input ap_clk;
  input [24:0]P;
  input [24:0]Q;
  input [5:0]p_reg_reg_1;
  input [5:0]p_reg_reg_2;
  input [5:0]p_reg_reg_3;
  input [5:0]p_reg_reg_4;

  wire [16:10]A;
  wire [16:10]D;
  wire [24:0]P;
  wire [24:0]Q;
  wire ap_clk;
  wire \data_p2[11]_i_2_n_0 ;
  wire \data_p2[11]_i_3_n_0 ;
  wire \data_p2[11]_i_4_n_0 ;
  wire \data_p2[11]_i_5_n_0 ;
  wire \data_p2[15]_i_2_n_0 ;
  wire \data_p2[15]_i_3_n_0 ;
  wire \data_p2[15]_i_4_n_0 ;
  wire \data_p2[15]_i_5_n_0 ;
  wire \data_p2[19]_i_2_n_0 ;
  wire \data_p2[19]_i_3_n_0 ;
  wire \data_p2[19]_i_4_n_0 ;
  wire \data_p2[19]_i_5_n_0 ;
  wire \data_p2[23]_i_2_n_0 ;
  wire \data_p2[23]_i_3_n_0 ;
  wire \data_p2[23]_i_4_n_0 ;
  wire \data_p2[23]_i_5_n_0 ;
  wire \data_p2[26]_i_3_n_0 ;
  wire \data_p2[26]_i_4_n_0 ;
  wire \data_p2[26]_i_5_n_0 ;
  wire \data_p2[3]_i_2_n_0 ;
  wire \data_p2[3]_i_3_n_0 ;
  wire \data_p2[3]_i_4_n_0 ;
  wire \data_p2[3]_i_5_n_0 ;
  wire \data_p2[7]_i_2_n_0 ;
  wire \data_p2[7]_i_3_n_0 ;
  wire \data_p2[7]_i_4_n_0 ;
  wire \data_p2[7]_i_5_n_0 ;
  wire \data_p2_reg[11]_i_1_n_0 ;
  wire \data_p2_reg[11]_i_1_n_1 ;
  wire \data_p2_reg[11]_i_1_n_2 ;
  wire \data_p2_reg[11]_i_1_n_3 ;
  wire \data_p2_reg[15]_i_1_n_0 ;
  wire \data_p2_reg[15]_i_1_n_1 ;
  wire \data_p2_reg[15]_i_1_n_2 ;
  wire \data_p2_reg[15]_i_1_n_3 ;
  wire \data_p2_reg[19]_i_1_n_0 ;
  wire \data_p2_reg[19]_i_1_n_1 ;
  wire \data_p2_reg[19]_i_1_n_2 ;
  wire \data_p2_reg[19]_i_1_n_3 ;
  wire \data_p2_reg[23]_i_1_n_0 ;
  wire \data_p2_reg[23]_i_1_n_1 ;
  wire \data_p2_reg[23]_i_1_n_2 ;
  wire \data_p2_reg[23]_i_1_n_3 ;
  wire \data_p2_reg[26]_i_2_n_2 ;
  wire \data_p2_reg[26]_i_2_n_3 ;
  wire \data_p2_reg[3]_i_1_n_0 ;
  wire \data_p2_reg[3]_i_1_n_1 ;
  wire \data_p2_reg[3]_i_1_n_2 ;
  wire \data_p2_reg[3]_i_1_n_3 ;
  wire \data_p2_reg[7]_i_1_n_0 ;
  wire \data_p2_reg[7]_i_1_n_1 ;
  wire \data_p2_reg[7]_i_1_n_2 ;
  wire \data_p2_reg[7]_i_1_n_3 ;
  wire grp_fu_563_ce;
  wire [26:0]p_reg_reg_0;
  wire [5:0]p_reg_reg_1;
  wire [5:0]p_reg_reg_2;
  wire [5:0]p_reg_reg_3;
  wire [5:0]p_reg_reg_4;
  wire p_reg_reg_i_10_n_0;
  wire p_reg_reg_i_11_n_0;
  wire p_reg_reg_i_12_n_0;
  wire p_reg_reg_i_13_n_0;
  wire p_reg_reg_i_14_n_0;
  wire p_reg_reg_i_15_n_0;
  wire p_reg_reg_i_16_n_0;
  wire p_reg_reg_i_17_n_0;
  wire p_reg_reg_i_18_n_0;
  wire p_reg_reg_i_19_n_0;
  wire p_reg_reg_i_20_n_0;
  wire p_reg_reg_i_21_n_0;
  wire p_reg_reg_i_22_n_0;
  wire p_reg_reg_i_23_n_0;
  wire p_reg_reg_i_24_n_0;
  wire p_reg_reg_i_25_n_0;
  wire p_reg_reg_i_26_n_0;
  wire p_reg_reg_i_27_n_0;
  wire p_reg_reg_i_28_n_0;
  wire p_reg_reg_i_29_n_0;
  wire p_reg_reg_i_2_n_2;
  wire p_reg_reg_i_2_n_3;
  wire p_reg_reg_i_3_n_0;
  wire p_reg_reg_i_3_n_1;
  wire p_reg_reg_i_3_n_2;
  wire p_reg_reg_i_3_n_3;
  wire p_reg_reg_i_4_n_2;
  wire p_reg_reg_i_4_n_3;
  wire p_reg_reg_i_5_n_0;
  wire p_reg_reg_i_5_n_1;
  wire p_reg_reg_i_5_n_2;
  wire p_reg_reg_i_5_n_3;
  wire p_reg_reg_i_6_n_0;
  wire p_reg_reg_i_7_n_0;
  wire p_reg_reg_i_8__0_n_0;
  wire p_reg_reg_i_9_n_0;
  wire p_reg_reg_n_100;
  wire p_reg_reg_n_101;
  wire p_reg_reg_n_102;
  wire p_reg_reg_n_103;
  wire p_reg_reg_n_104;
  wire p_reg_reg_n_105;
  wire p_reg_reg_n_80;
  wire p_reg_reg_n_81;
  wire p_reg_reg_n_82;
  wire p_reg_reg_n_83;
  wire p_reg_reg_n_84;
  wire p_reg_reg_n_85;
  wire p_reg_reg_n_86;
  wire p_reg_reg_n_87;
  wire p_reg_reg_n_88;
  wire p_reg_reg_n_89;
  wire p_reg_reg_n_90;
  wire p_reg_reg_n_91;
  wire p_reg_reg_n_92;
  wire p_reg_reg_n_93;
  wire p_reg_reg_n_94;
  wire p_reg_reg_n_95;
  wire p_reg_reg_n_96;
  wire p_reg_reg_n_97;
  wire p_reg_reg_n_98;
  wire p_reg_reg_n_99;
  wire [3:2]\NLW_data_p2_reg[26]_i_2_CO_UNCONNECTED ;
  wire [3:3]\NLW_data_p2_reg[26]_i_2_O_UNCONNECTED ;
  wire NLW_p_reg_reg_CARRYCASCOUT_UNCONNECTED;
  wire NLW_p_reg_reg_MULTSIGNOUT_UNCONNECTED;
  wire NLW_p_reg_reg_OVERFLOW_UNCONNECTED;
  wire NLW_p_reg_reg_PATTERNBDETECT_UNCONNECTED;
  wire NLW_p_reg_reg_PATTERNDETECT_UNCONNECTED;
  wire NLW_p_reg_reg_UNDERFLOW_UNCONNECTED;
  wire [29:0]NLW_p_reg_reg_ACOUT_UNCONNECTED;
  wire [17:0]NLW_p_reg_reg_BCOUT_UNCONNECTED;
  wire [3:0]NLW_p_reg_reg_CARRYOUT_UNCONNECTED;
  wire [47:26]NLW_p_reg_reg_P_UNCONNECTED;
  wire [47:0]NLW_p_reg_reg_PCOUT_UNCONNECTED;
  wire [3:2]NLW_p_reg_reg_i_2_CO_UNCONNECTED;
  wire [3:3]NLW_p_reg_reg_i_2_O_UNCONNECTED;
  wire [3:2]NLW_p_reg_reg_i_4_CO_UNCONNECTED;
  wire [3:3]NLW_p_reg_reg_i_4_O_UNCONNECTED;

  LUT2 #(
    .INIT(4'h6)) 
    \data_p2[11]_i_2 
       (.I0(Q[11]),
        .I1(p_reg_reg_n_94),
        .O(\data_p2[11]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \data_p2[11]_i_3 
       (.I0(Q[10]),
        .I1(p_reg_reg_n_95),
        .O(\data_p2[11]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \data_p2[11]_i_4 
       (.I0(Q[9]),
        .I1(p_reg_reg_n_96),
        .O(\data_p2[11]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \data_p2[11]_i_5 
       (.I0(Q[8]),
        .I1(p_reg_reg_n_97),
        .O(\data_p2[11]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \data_p2[15]_i_2 
       (.I0(Q[15]),
        .I1(p_reg_reg_n_90),
        .O(\data_p2[15]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \data_p2[15]_i_3 
       (.I0(Q[14]),
        .I1(p_reg_reg_n_91),
        .O(\data_p2[15]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \data_p2[15]_i_4 
       (.I0(Q[13]),
        .I1(p_reg_reg_n_92),
        .O(\data_p2[15]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \data_p2[15]_i_5 
       (.I0(Q[12]),
        .I1(p_reg_reg_n_93),
        .O(\data_p2[15]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \data_p2[19]_i_2 
       (.I0(Q[19]),
        .I1(p_reg_reg_n_86),
        .O(\data_p2[19]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \data_p2[19]_i_3 
       (.I0(Q[18]),
        .I1(p_reg_reg_n_87),
        .O(\data_p2[19]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \data_p2[19]_i_4 
       (.I0(Q[17]),
        .I1(p_reg_reg_n_88),
        .O(\data_p2[19]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \data_p2[19]_i_5 
       (.I0(Q[16]),
        .I1(p_reg_reg_n_89),
        .O(\data_p2[19]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \data_p2[23]_i_2 
       (.I0(Q[23]),
        .I1(p_reg_reg_n_82),
        .O(\data_p2[23]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \data_p2[23]_i_3 
       (.I0(Q[22]),
        .I1(p_reg_reg_n_83),
        .O(\data_p2[23]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \data_p2[23]_i_4 
       (.I0(Q[21]),
        .I1(p_reg_reg_n_84),
        .O(\data_p2[23]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \data_p2[23]_i_5 
       (.I0(Q[20]),
        .I1(p_reg_reg_n_85),
        .O(\data_p2[23]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \data_p2[26]_i_3 
       (.I0(p_reg_reg_n_81),
        .O(\data_p2[26]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \data_p2[26]_i_4 
       (.I0(p_reg_reg_n_81),
        .I1(p_reg_reg_n_80),
        .O(\data_p2[26]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \data_p2[26]_i_5 
       (.I0(p_reg_reg_n_81),
        .I1(Q[24]),
        .O(\data_p2[26]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \data_p2[3]_i_2 
       (.I0(Q[3]),
        .I1(p_reg_reg_n_102),
        .O(\data_p2[3]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \data_p2[3]_i_3 
       (.I0(Q[2]),
        .I1(p_reg_reg_n_103),
        .O(\data_p2[3]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \data_p2[3]_i_4 
       (.I0(Q[1]),
        .I1(p_reg_reg_n_104),
        .O(\data_p2[3]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \data_p2[3]_i_5 
       (.I0(Q[0]),
        .I1(p_reg_reg_n_105),
        .O(\data_p2[3]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \data_p2[7]_i_2 
       (.I0(Q[7]),
        .I1(p_reg_reg_n_98),
        .O(\data_p2[7]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \data_p2[7]_i_3 
       (.I0(Q[6]),
        .I1(p_reg_reg_n_99),
        .O(\data_p2[7]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \data_p2[7]_i_4 
       (.I0(Q[5]),
        .I1(p_reg_reg_n_100),
        .O(\data_p2[7]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \data_p2[7]_i_5 
       (.I0(Q[4]),
        .I1(p_reg_reg_n_101),
        .O(\data_p2[7]_i_5_n_0 ));
  CARRY4 \data_p2_reg[11]_i_1 
       (.CI(\data_p2_reg[7]_i_1_n_0 ),
        .CO({\data_p2_reg[11]_i_1_n_0 ,\data_p2_reg[11]_i_1_n_1 ,\data_p2_reg[11]_i_1_n_2 ,\data_p2_reg[11]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(Q[11:8]),
        .O(p_reg_reg_0[11:8]),
        .S({\data_p2[11]_i_2_n_0 ,\data_p2[11]_i_3_n_0 ,\data_p2[11]_i_4_n_0 ,\data_p2[11]_i_5_n_0 }));
  CARRY4 \data_p2_reg[15]_i_1 
       (.CI(\data_p2_reg[11]_i_1_n_0 ),
        .CO({\data_p2_reg[15]_i_1_n_0 ,\data_p2_reg[15]_i_1_n_1 ,\data_p2_reg[15]_i_1_n_2 ,\data_p2_reg[15]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(Q[15:12]),
        .O(p_reg_reg_0[15:12]),
        .S({\data_p2[15]_i_2_n_0 ,\data_p2[15]_i_3_n_0 ,\data_p2[15]_i_4_n_0 ,\data_p2[15]_i_5_n_0 }));
  CARRY4 \data_p2_reg[19]_i_1 
       (.CI(\data_p2_reg[15]_i_1_n_0 ),
        .CO({\data_p2_reg[19]_i_1_n_0 ,\data_p2_reg[19]_i_1_n_1 ,\data_p2_reg[19]_i_1_n_2 ,\data_p2_reg[19]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(Q[19:16]),
        .O(p_reg_reg_0[19:16]),
        .S({\data_p2[19]_i_2_n_0 ,\data_p2[19]_i_3_n_0 ,\data_p2[19]_i_4_n_0 ,\data_p2[19]_i_5_n_0 }));
  CARRY4 \data_p2_reg[23]_i_1 
       (.CI(\data_p2_reg[19]_i_1_n_0 ),
        .CO({\data_p2_reg[23]_i_1_n_0 ,\data_p2_reg[23]_i_1_n_1 ,\data_p2_reg[23]_i_1_n_2 ,\data_p2_reg[23]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(Q[23:20]),
        .O(p_reg_reg_0[23:20]),
        .S({\data_p2[23]_i_2_n_0 ,\data_p2[23]_i_3_n_0 ,\data_p2[23]_i_4_n_0 ,\data_p2[23]_i_5_n_0 }));
  CARRY4 \data_p2_reg[26]_i_2 
       (.CI(\data_p2_reg[23]_i_1_n_0 ),
        .CO({\NLW_data_p2_reg[26]_i_2_CO_UNCONNECTED [3:2],\data_p2_reg[26]_i_2_n_2 ,\data_p2_reg[26]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,p_reg_reg_n_81,\data_p2[26]_i_3_n_0 }),
        .O({\NLW_data_p2_reg[26]_i_2_O_UNCONNECTED [3],p_reg_reg_0[26:24]}),
        .S({1'b0,1'b1,\data_p2[26]_i_4_n_0 ,\data_p2[26]_i_5_n_0 }));
  CARRY4 \data_p2_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\data_p2_reg[3]_i_1_n_0 ,\data_p2_reg[3]_i_1_n_1 ,\data_p2_reg[3]_i_1_n_2 ,\data_p2_reg[3]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(Q[3:0]),
        .O(p_reg_reg_0[3:0]),
        .S({\data_p2[3]_i_2_n_0 ,\data_p2[3]_i_3_n_0 ,\data_p2[3]_i_4_n_0 ,\data_p2[3]_i_5_n_0 }));
  CARRY4 \data_p2_reg[7]_i_1 
       (.CI(\data_p2_reg[3]_i_1_n_0 ),
        .CO({\data_p2_reg[7]_i_1_n_0 ,\data_p2_reg[7]_i_1_n_1 ,\data_p2_reg[7]_i_1_n_2 ,\data_p2_reg[7]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(Q[7:4]),
        .O(p_reg_reg_0[7:4]),
        .S({\data_p2[7]_i_2_n_0 ,\data_p2[7]_i_3_n_0 ,\data_p2[7]_i_4_n_0 ,\data_p2[7]_i_5_n_0 }));
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(1),
    .BREG(1),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(0),
    .DREG(0),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("TRUE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    p_reg_reg
       (.A({D[16],D[16],D[16],D[16],D[16],D[16],D[16],D[16],D[16],D[16],D[16],D[16],D[16],D,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(NLW_p_reg_reg_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_p_reg_reg_BCOUT_UNCONNECTED[17:0]),
        .C({P[24],P[24],P[24],P[24],P[24],P[24],P[24],P[24],P[24],P[24],P[24],P[24],P[24],P[24],P[24],P[24],P[24],P[24],P[24],P[24],P[24],P[24],P[24],P}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_p_reg_reg_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_p_reg_reg_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(grp_fu_563_ce),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(grp_fu_563_ce),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(grp_fu_563_ce),
        .CEP(grp_fu_563_ce),
        .CLK(ap_clk),
        .D({A[16],A[16],A[16],A[16],A[16],A[16],A[16],A[16],A,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b1,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_p_reg_reg_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_p_reg_reg_OVERFLOW_UNCONNECTED),
        .P({NLW_p_reg_reg_P_UNCONNECTED[47:26],p_reg_reg_n_80,p_reg_reg_n_81,p_reg_reg_n_82,p_reg_reg_n_83,p_reg_reg_n_84,p_reg_reg_n_85,p_reg_reg_n_86,p_reg_reg_n_87,p_reg_reg_n_88,p_reg_reg_n_89,p_reg_reg_n_90,p_reg_reg_n_91,p_reg_reg_n_92,p_reg_reg_n_93,p_reg_reg_n_94,p_reg_reg_n_95,p_reg_reg_n_96,p_reg_reg_n_97,p_reg_reg_n_98,p_reg_reg_n_99,p_reg_reg_n_100,p_reg_reg_n_101,p_reg_reg_n_102,p_reg_reg_n_103,p_reg_reg_n_104,p_reg_reg_n_105}),
        .PATTERNBDETECT(NLW_p_reg_reg_PATTERNBDETECT_UNCONNECTED),
        .PATTERNDETECT(NLW_p_reg_reg_PATTERNDETECT_UNCONNECTED),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(NLW_p_reg_reg_PCOUT_UNCONNECTED[47:0]),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(1'b0),
        .RSTP(1'b0),
        .UNDERFLOW(NLW_p_reg_reg_UNDERFLOW_UNCONNECTED));
  LUT4 #(
    .INIT(16'h8778)) 
    p_reg_reg_i_10
       (.I0(p_reg_reg_1[3]),
        .I1(p_reg_reg_2[3]),
        .I2(p_reg_reg_2[4]),
        .I3(p_reg_reg_1[4]),
        .O(p_reg_reg_i_10_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p_reg_reg_i_11
       (.I0(p_reg_reg_2[2]),
        .I1(p_reg_reg_1[2]),
        .O(p_reg_reg_i_11_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p_reg_reg_i_12
       (.I0(p_reg_reg_2[1]),
        .I1(p_reg_reg_1[1]),
        .O(p_reg_reg_i_12_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p_reg_reg_i_13
       (.I0(p_reg_reg_1[0]),
        .I1(p_reg_reg_2[0]),
        .O(p_reg_reg_i_13_n_0));
  LUT4 #(
    .INIT(16'h8778)) 
    p_reg_reg_i_14
       (.I0(p_reg_reg_1[2]),
        .I1(p_reg_reg_2[2]),
        .I2(p_reg_reg_2[3]),
        .I3(p_reg_reg_1[3]),
        .O(p_reg_reg_i_14_n_0));
  LUT4 #(
    .INIT(16'h8778)) 
    p_reg_reg_i_15
       (.I0(p_reg_reg_1[1]),
        .I1(p_reg_reg_2[1]),
        .I2(p_reg_reg_2[2]),
        .I3(p_reg_reg_1[2]),
        .O(p_reg_reg_i_15_n_0));
  LUT4 #(
    .INIT(16'h8778)) 
    p_reg_reg_i_16
       (.I0(p_reg_reg_1[0]),
        .I1(p_reg_reg_2[0]),
        .I2(p_reg_reg_2[1]),
        .I3(p_reg_reg_1[1]),
        .O(p_reg_reg_i_16_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_17
       (.I0(p_reg_reg_1[0]),
        .I1(p_reg_reg_2[0]),
        .O(p_reg_reg_i_17_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p_reg_reg_i_18
       (.I0(p_reg_reg_4[4]),
        .I1(p_reg_reg_3[4]),
        .O(p_reg_reg_i_18_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p_reg_reg_i_19
       (.I0(p_reg_reg_4[3]),
        .I1(p_reg_reg_3[3]),
        .O(p_reg_reg_i_19_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 p_reg_reg_i_2
       (.CI(p_reg_reg_i_3_n_0),
        .CO({NLW_p_reg_reg_i_2_CO_UNCONNECTED[3:2],p_reg_reg_i_2_n_2,p_reg_reg_i_2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,p_reg_reg_i_6_n_0,p_reg_reg_i_7_n_0}),
        .O({NLW_p_reg_reg_i_2_O_UNCONNECTED[3],A[16:14]}),
        .S({1'b0,p_reg_reg_i_8__0_n_0,p_reg_reg_i_9_n_0,p_reg_reg_i_10_n_0}));
  LUT2 #(
    .INIT(4'hE)) 
    p_reg_reg_i_20
       (.I0(p_reg_reg_4[5]),
        .I1(p_reg_reg_3[5]),
        .O(p_reg_reg_i_20_n_0));
  LUT4 #(
    .INIT(16'h8778)) 
    p_reg_reg_i_21
       (.I0(p_reg_reg_3[4]),
        .I1(p_reg_reg_4[4]),
        .I2(p_reg_reg_4[5]),
        .I3(p_reg_reg_3[5]),
        .O(p_reg_reg_i_21_n_0));
  LUT4 #(
    .INIT(16'h8778)) 
    p_reg_reg_i_22
       (.I0(p_reg_reg_3[3]),
        .I1(p_reg_reg_4[3]),
        .I2(p_reg_reg_4[4]),
        .I3(p_reg_reg_3[4]),
        .O(p_reg_reg_i_22_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p_reg_reg_i_23
       (.I0(p_reg_reg_4[2]),
        .I1(p_reg_reg_3[2]),
        .O(p_reg_reg_i_23_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p_reg_reg_i_24
       (.I0(p_reg_reg_4[1]),
        .I1(p_reg_reg_3[1]),
        .O(p_reg_reg_i_24_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p_reg_reg_i_25
       (.I0(p_reg_reg_3[0]),
        .I1(p_reg_reg_4[0]),
        .O(p_reg_reg_i_25_n_0));
  LUT4 #(
    .INIT(16'h8778)) 
    p_reg_reg_i_26
       (.I0(p_reg_reg_3[2]),
        .I1(p_reg_reg_4[2]),
        .I2(p_reg_reg_4[3]),
        .I3(p_reg_reg_3[3]),
        .O(p_reg_reg_i_26_n_0));
  LUT4 #(
    .INIT(16'h8778)) 
    p_reg_reg_i_27
       (.I0(p_reg_reg_3[1]),
        .I1(p_reg_reg_4[1]),
        .I2(p_reg_reg_4[2]),
        .I3(p_reg_reg_3[2]),
        .O(p_reg_reg_i_27_n_0));
  LUT4 #(
    .INIT(16'h8778)) 
    p_reg_reg_i_28
       (.I0(p_reg_reg_3[0]),
        .I1(p_reg_reg_4[0]),
        .I2(p_reg_reg_4[1]),
        .I3(p_reg_reg_3[1]),
        .O(p_reg_reg_i_28_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_29
       (.I0(p_reg_reg_3[0]),
        .I1(p_reg_reg_4[0]),
        .O(p_reg_reg_i_29_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 p_reg_reg_i_3
       (.CI(1'b0),
        .CO({p_reg_reg_i_3_n_0,p_reg_reg_i_3_n_1,p_reg_reg_i_3_n_2,p_reg_reg_i_3_n_3}),
        .CYINIT(1'b0),
        .DI({p_reg_reg_i_11_n_0,p_reg_reg_i_12_n_0,p_reg_reg_i_13_n_0,1'b0}),
        .O(A[13:10]),
        .S({p_reg_reg_i_14_n_0,p_reg_reg_i_15_n_0,p_reg_reg_i_16_n_0,p_reg_reg_i_17_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 p_reg_reg_i_4
       (.CI(p_reg_reg_i_5_n_0),
        .CO({NLW_p_reg_reg_i_4_CO_UNCONNECTED[3:2],p_reg_reg_i_4_n_2,p_reg_reg_i_4_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,p_reg_reg_i_18_n_0,p_reg_reg_i_19_n_0}),
        .O({NLW_p_reg_reg_i_4_O_UNCONNECTED[3],D[16:14]}),
        .S({1'b0,p_reg_reg_i_20_n_0,p_reg_reg_i_21_n_0,p_reg_reg_i_22_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 p_reg_reg_i_5
       (.CI(1'b0),
        .CO({p_reg_reg_i_5_n_0,p_reg_reg_i_5_n_1,p_reg_reg_i_5_n_2,p_reg_reg_i_5_n_3}),
        .CYINIT(1'b0),
        .DI({p_reg_reg_i_23_n_0,p_reg_reg_i_24_n_0,p_reg_reg_i_25_n_0,1'b0}),
        .O(D[13:10]),
        .S({p_reg_reg_i_26_n_0,p_reg_reg_i_27_n_0,p_reg_reg_i_28_n_0,p_reg_reg_i_29_n_0}));
  LUT2 #(
    .INIT(4'h8)) 
    p_reg_reg_i_6
       (.I0(p_reg_reg_2[4]),
        .I1(p_reg_reg_1[4]),
        .O(p_reg_reg_i_6_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p_reg_reg_i_7
       (.I0(p_reg_reg_2[3]),
        .I1(p_reg_reg_1[3]),
        .O(p_reg_reg_i_7_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    p_reg_reg_i_8__0
       (.I0(p_reg_reg_2[5]),
        .I1(p_reg_reg_1[5]),
        .O(p_reg_reg_i_8__0_n_0));
  LUT4 #(
    .INIT(16'h8778)) 
    p_reg_reg_i_9
       (.I0(p_reg_reg_1[4]),
        .I1(p_reg_reg_2[4]),
        .I2(p_reg_reg_2[5]),
        .I3(p_reg_reg_1[5]),
        .O(p_reg_reg_i_9_n_0));
endmodule

module design_1_fir_filter_0_1_fir_filter_regslice_both
   (ack_in_t_reg_0,
    Q,
    grp_fu_533_ce,
    E,
    D,
    \data_p1_reg[5]_0 ,
    SR,
    ap_clk,
    \ap_CS_fsm_reg[1] ,
    in_stream_TVALID,
    in_stream_TDATA);
  output ack_in_t_reg_0;
  output [0:0]Q;
  output grp_fu_533_ce;
  output [0:0]E;
  output [0:0]D;
  output [5:0]\data_p1_reg[5]_0 ;
  input [0:0]SR;
  input ap_clk;
  input [6:0]\ap_CS_fsm_reg[1] ;
  input in_stream_TVALID;
  input [5:0]in_stream_TDATA;

  wire [0:0]D;
  wire [0:0]E;
  wire [0:0]Q;
  wire [0:0]SR;
  wire ack_in_t_i_2_n_0;
  wire ack_in_t_reg_0;
  wire \ap_CS_fsm[1]_i_2_n_0 ;
  wire [6:0]\ap_CS_fsm_reg[1] ;
  wire ap_clk;
  wire \data_p1[0]_i_1_n_0 ;
  wire \data_p1[1]_i_1_n_0 ;
  wire \data_p1[2]_i_1_n_0 ;
  wire \data_p1[3]_i_1_n_0 ;
  wire \data_p1[4]_i_1_n_0 ;
  wire \data_p1[5]_i_2_n_0 ;
  wire [5:0]\data_p1_reg[5]_0 ;
  wire \data_p2_reg_n_0_[0] ;
  wire \data_p2_reg_n_0_[1] ;
  wire \data_p2_reg_n_0_[2] ;
  wire \data_p2_reg_n_0_[3] ;
  wire \data_p2_reg_n_0_[4] ;
  wire \data_p2_reg_n_0_[5] ;
  wire grp_fu_533_ce;
  wire [5:0]in_stream_TDATA;
  wire in_stream_TVALID;
  wire load_p1;
  wire load_p2;
  wire [1:0]next__0;
  wire [1:1]state;
  wire \state[0]_i_1_n_0 ;
  wire \state[1]_i_1__0_n_0 ;
  wire [1:0]state__0;

  LUT5 #(
    .INIT(32'h88F8FFFF)) 
    \FSM_sequential_state[0]_i_1 
       (.I0(Q),
        .I1(\ap_CS_fsm_reg[1] [0]),
        .I2(state__0[0]),
        .I3(in_stream_TVALID),
        .I4(state__0[1]),
        .O(next__0[0]));
  LUT6 #(
    .INIT(64'hFF70F070F0F0F0F0)) 
    \FSM_sequential_state[1]_i_1 
       (.I0(Q),
        .I1(\ap_CS_fsm_reg[1] [0]),
        .I2(state__0[1]),
        .I3(in_stream_TVALID),
        .I4(ack_in_t_reg_0),
        .I5(state__0[0]),
        .O(next__0[1]));
  (* FSM_ENCODED_STATES = "ZERO:01,TWO:10,ONE:11,iSTATE:00" *) 
  FDSE #(
    .INIT(1'b0)) 
    \FSM_sequential_state_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(next__0[0]),
        .Q(state__0[0]),
        .S(SR));
  (* FSM_ENCODED_STATES = "ZERO:01,TWO:10,ONE:11,iSTATE:00" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_state_reg[1] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(next__0[1]),
        .Q(state__0[1]),
        .R(SR));
  LUT6 #(
    .INIT(64'hD5FFFFFF00FFC000)) 
    ack_in_t_i_2
       (.I0(in_stream_TVALID),
        .I1(\ap_CS_fsm_reg[1] [0]),
        .I2(Q),
        .I3(state__0[1]),
        .I4(state__0[0]),
        .I5(ack_in_t_reg_0),
        .O(ack_in_t_i_2_n_0));
  FDRE #(
    .INIT(1'b0)) 
    ack_in_t_reg
       (.C(ap_clk),
        .CE(1'b1),
        .D(ack_in_t_i_2_n_0),
        .Q(ack_in_t_reg_0),
        .R(SR));
  LUT3 #(
    .INIT(8'h04)) 
    \ap_CS_fsm[1]_i_1 
       (.I0(\ap_CS_fsm_reg[1] [3]),
        .I1(\ap_CS_fsm[1]_i_2_n_0 ),
        .I2(\ap_CS_fsm_reg[1] [6]),
        .O(D));
  LUT6 #(
    .INIT(64'h0000000000040000)) 
    \ap_CS_fsm[1]_i_2 
       (.I0(\ap_CS_fsm_reg[1] [1]),
        .I1(\ap_CS_fsm_reg[1] [0]),
        .I2(\ap_CS_fsm_reg[1] [5]),
        .I3(\ap_CS_fsm_reg[1] [4]),
        .I4(Q),
        .I5(\ap_CS_fsm_reg[1] [2]),
        .O(\ap_CS_fsm[1]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hEF40)) 
    \data_p1[0]_i_1 
       (.I0(state__0[0]),
        .I1(\data_p2_reg_n_0_[0] ),
        .I2(state__0[1]),
        .I3(in_stream_TDATA[0]),
        .O(\data_p1[0]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hEF40)) 
    \data_p1[1]_i_1 
       (.I0(state__0[0]),
        .I1(\data_p2_reg_n_0_[1] ),
        .I2(state__0[1]),
        .I3(in_stream_TDATA[1]),
        .O(\data_p1[1]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hEF40)) 
    \data_p1[2]_i_1 
       (.I0(state__0[0]),
        .I1(\data_p2_reg_n_0_[2] ),
        .I2(state__0[1]),
        .I3(in_stream_TDATA[2]),
        .O(\data_p1[2]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hEF40)) 
    \data_p1[3]_i_1 
       (.I0(state__0[0]),
        .I1(\data_p2_reg_n_0_[3] ),
        .I2(state__0[1]),
        .I3(in_stream_TDATA[3]),
        .O(\data_p1[3]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hEF40)) 
    \data_p1[4]_i_1 
       (.I0(state__0[0]),
        .I1(\data_p2_reg_n_0_[4] ),
        .I2(state__0[1]),
        .I3(in_stream_TDATA[4]),
        .O(\data_p1[4]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h8F008080)) 
    \data_p1[5]_i_1 
       (.I0(\ap_CS_fsm_reg[1] [0]),
        .I1(Q),
        .I2(state__0[1]),
        .I3(in_stream_TVALID),
        .I4(state__0[0]),
        .O(load_p1));
  LUT4 #(
    .INIT(16'hEF40)) 
    \data_p1[5]_i_2 
       (.I0(state__0[0]),
        .I1(\data_p2_reg_n_0_[5] ),
        .I2(state__0[1]),
        .I3(in_stream_TDATA[5]),
        .O(\data_p1[5]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[0] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[0]_i_1_n_0 ),
        .Q(\data_p1_reg[5]_0 [0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[1] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[1]_i_1_n_0 ),
        .Q(\data_p1_reg[5]_0 [1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[2] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[2]_i_1_n_0 ),
        .Q(\data_p1_reg[5]_0 [2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[3] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[3]_i_1_n_0 ),
        .Q(\data_p1_reg[5]_0 [3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[4] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[4]_i_1_n_0 ),
        .Q(\data_p1_reg[5]_0 [4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[5] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[5]_i_2_n_0 ),
        .Q(\data_p1_reg[5]_0 [5]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h8)) 
    \data_p2[5]_i_1 
       (.I0(ack_in_t_reg_0),
        .I1(in_stream_TVALID),
        .O(load_p2));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[0] 
       (.C(ap_clk),
        .CE(load_p2),
        .D(in_stream_TDATA[0]),
        .Q(\data_p2_reg_n_0_[0] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[1] 
       (.C(ap_clk),
        .CE(load_p2),
        .D(in_stream_TDATA[1]),
        .Q(\data_p2_reg_n_0_[1] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[2] 
       (.C(ap_clk),
        .CE(load_p2),
        .D(in_stream_TDATA[2]),
        .Q(\data_p2_reg_n_0_[2] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[3] 
       (.C(ap_clk),
        .CE(load_p2),
        .D(in_stream_TDATA[3]),
        .Q(\data_p2_reg_n_0_[3] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[4] 
       (.C(ap_clk),
        .CE(load_p2),
        .D(in_stream_TDATA[4]),
        .Q(\data_p2_reg_n_0_[4] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[5] 
       (.C(ap_clk),
        .CE(load_p2),
        .D(in_stream_TDATA[5]),
        .Q(\data_p2_reg_n_0_[5] ),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \fir_filter_stream_stream_axis_0_shift_reg_5[15]_i_1 
       (.I0(\ap_CS_fsm_reg[1] [0]),
        .I1(Q),
        .O(E));
  LUT5 #(
    .INIT(32'hFFFFFFEA)) 
    p_reg_reg_i_1
       (.I0(\ap_CS_fsm_reg[1] [2]),
        .I1(Q),
        .I2(\ap_CS_fsm_reg[1] [0]),
        .I3(\ap_CS_fsm_reg[1] [1]),
        .I4(\ap_CS_fsm_reg[1] [3]),
        .O(grp_fu_533_ce));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hF4C4CCCC)) 
    \state[0]_i_1 
       (.I0(\ap_CS_fsm_reg[1] [0]),
        .I1(Q),
        .I2(in_stream_TVALID),
        .I3(ack_in_t_reg_0),
        .I4(state),
        .O(\state[0]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAEFF)) 
    \state[1]_i_1__0 
       (.I0(\ap_CS_fsm_reg[1] [0]),
        .I1(state),
        .I2(in_stream_TVALID),
        .I3(Q),
        .O(\state[1]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \state_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\state[0]_i_1_n_0 ),
        .Q(Q),
        .R(SR));
  FDSE #(
    .INIT(1'b0)) 
    \state_reg[1] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\state[1]_i_1__0_n_0 ),
        .Q(state),
        .S(SR));
endmodule

(* ORIG_REF_NAME = "fir_filter_regslice_both" *) 
module design_1_fir_filter_0_1_fir_filter_regslice_both_0
   (out_stream_TREADY_int_regslice,
    SR,
    out_stream_TVALID,
    D,
    E,
    grp_fu_563_ce,
    out_stream_TDATA,
    ap_clk,
    Q,
    out_stream_TREADY,
    \ap_CS_fsm_reg[0] ,
    \data_p2_reg[26]_0 ,
    ap_rst_n);
  output out_stream_TREADY_int_regslice;
  output [0:0]SR;
  output out_stream_TVALID;
  output [2:0]D;
  output [0:0]E;
  output grp_fu_563_ce;
  output [26:0]out_stream_TDATA;
  input ap_clk;
  input [5:0]Q;
  input out_stream_TREADY;
  input [0:0]\ap_CS_fsm_reg[0] ;
  input [26:0]\data_p2_reg[26]_0 ;
  input ap_rst_n;

  wire [2:0]D;
  wire [0:0]E;
  wire [5:0]Q;
  wire [0:0]SR;
  wire ack_in_t_i_1__1_n_0;
  wire \ap_CS_fsm[0]_i_2_n_0 ;
  wire [0:0]\ap_CS_fsm_reg[0] ;
  wire ap_clk;
  wire ap_rst_n;
  wire \data_p1[0]_i_1__0_n_0 ;
  wire \data_p1[10]_i_1_n_0 ;
  wire \data_p1[11]_i_1_n_0 ;
  wire \data_p1[12]_i_1_n_0 ;
  wire \data_p1[13]_i_1_n_0 ;
  wire \data_p1[14]_i_1_n_0 ;
  wire \data_p1[15]_i_1_n_0 ;
  wire \data_p1[16]_i_1_n_0 ;
  wire \data_p1[17]_i_1_n_0 ;
  wire \data_p1[18]_i_1_n_0 ;
  wire \data_p1[19]_i_1_n_0 ;
  wire \data_p1[1]_i_1__0_n_0 ;
  wire \data_p1[20]_i_1_n_0 ;
  wire \data_p1[21]_i_1_n_0 ;
  wire \data_p1[22]_i_1_n_0 ;
  wire \data_p1[23]_i_1_n_0 ;
  wire \data_p1[24]_i_1_n_0 ;
  wire \data_p1[25]_i_1_n_0 ;
  wire \data_p1[2]_i_1__0_n_0 ;
  wire \data_p1[31]_i_2_n_0 ;
  wire \data_p1[3]_i_1__0_n_0 ;
  wire \data_p1[4]_i_1__0_n_0 ;
  wire \data_p1[5]_i_1__0_n_0 ;
  wire \data_p1[6]_i_1_n_0 ;
  wire \data_p1[7]_i_1_n_0 ;
  wire \data_p1[8]_i_1_n_0 ;
  wire \data_p1[9]_i_1_n_0 ;
  wire [26:0]\data_p2_reg[26]_0 ;
  wire \data_p2_reg_n_0_[0] ;
  wire \data_p2_reg_n_0_[10] ;
  wire \data_p2_reg_n_0_[11] ;
  wire \data_p2_reg_n_0_[12] ;
  wire \data_p2_reg_n_0_[13] ;
  wire \data_p2_reg_n_0_[14] ;
  wire \data_p2_reg_n_0_[15] ;
  wire \data_p2_reg_n_0_[16] ;
  wire \data_p2_reg_n_0_[17] ;
  wire \data_p2_reg_n_0_[18] ;
  wire \data_p2_reg_n_0_[19] ;
  wire \data_p2_reg_n_0_[1] ;
  wire \data_p2_reg_n_0_[20] ;
  wire \data_p2_reg_n_0_[21] ;
  wire \data_p2_reg_n_0_[22] ;
  wire \data_p2_reg_n_0_[23] ;
  wire \data_p2_reg_n_0_[24] ;
  wire \data_p2_reg_n_0_[25] ;
  wire \data_p2_reg_n_0_[26] ;
  wire \data_p2_reg_n_0_[2] ;
  wire \data_p2_reg_n_0_[3] ;
  wire \data_p2_reg_n_0_[4] ;
  wire \data_p2_reg_n_0_[5] ;
  wire \data_p2_reg_n_0_[6] ;
  wire \data_p2_reg_n_0_[7] ;
  wire \data_p2_reg_n_0_[8] ;
  wire \data_p2_reg_n_0_[9] ;
  wire grp_fu_563_ce;
  wire load_p1;
  wire [1:0]next__0;
  wire [26:0]out_stream_TDATA;
  wire out_stream_TREADY;
  wire out_stream_TREADY_int_regslice;
  wire out_stream_TVALID;
  wire [1:1]state;
  wire \state[0]_i_1__0_n_0 ;
  wire \state[1]_i_1_n_0 ;
  wire [1:0]state__0;

  LUT5 #(
    .INIT(32'hFFFF7F55)) 
    \FSM_sequential_state[0]_i_1__1 
       (.I0(state__0[1]),
        .I1(Q[4]),
        .I2(out_stream_TREADY_int_regslice),
        .I3(state__0[0]),
        .I4(out_stream_TREADY),
        .O(next__0[0]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hF777C000)) 
    \FSM_sequential_state[1]_i_1__2 
       (.I0(out_stream_TREADY),
        .I1(state__0[0]),
        .I2(Q[4]),
        .I3(out_stream_TREADY_int_regslice),
        .I4(state__0[1]),
        .O(next__0[1]));
  (* FSM_ENCODED_STATES = "ZERO:01,TWO:10,ONE:11,iSTATE:00" *) 
  FDSE #(
    .INIT(1'b0)) 
    \FSM_sequential_state_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(next__0[0]),
        .Q(state__0[0]),
        .S(SR));
  (* FSM_ENCODED_STATES = "ZERO:01,TWO:10,ONE:11,iSTATE:00" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_state_reg[1] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(next__0[1]),
        .Q(state__0[1]),
        .R(SR));
  LUT1 #(
    .INIT(2'h1)) 
    ack_in_t_i_1
       (.I0(ap_rst_n),
        .O(SR));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h8CFFEECC)) 
    ack_in_t_i_1__1
       (.I0(out_stream_TREADY),
        .I1(out_stream_TREADY_int_regslice),
        .I2(Q[4]),
        .I3(state__0[1]),
        .I4(state__0[0]),
        .O(ack_in_t_i_1__1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    ack_in_t_reg
       (.C(ap_clk),
        .CE(1'b1),
        .D(ack_in_t_i_1__1_n_0),
        .Q(out_stream_TREADY_int_regslice),
        .R(SR));
  LUT4 #(
    .INIT(16'h88B8)) 
    \ap_CS_fsm[0]_i_1 
       (.I0(\ap_CS_fsm[0]_i_2_n_0 ),
        .I1(Q[5]),
        .I2(Q[0]),
        .I3(\ap_CS_fsm_reg[0] ),
        .O(D[0]));
  LUT6 #(
    .INIT(64'h8FFF0F0F88FF0000)) 
    \ap_CS_fsm[0]_i_2 
       (.I0(state__0[0]),
        .I1(out_stream_TREADY),
        .I2(\ap_CS_fsm_reg[0] ),
        .I3(state__0[1]),
        .I4(out_stream_TREADY_int_regslice),
        .I5(Q[0]),
        .O(\ap_CS_fsm[0]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'hDC)) 
    \ap_CS_fsm[5]_i_1 
       (.I0(out_stream_TREADY_int_regslice),
        .I1(Q[3]),
        .I2(Q[4]),
        .O(D[1]));
  LUT6 #(
    .INIT(64'hFFFF7000FF00FF00)) 
    \ap_CS_fsm[6]_i_1 
       (.I0(state__0[0]),
        .I1(out_stream_TREADY),
        .I2(state__0[1]),
        .I3(Q[5]),
        .I4(Q[4]),
        .I5(out_stream_TREADY_int_regslice),
        .O(D[2]));
  LUT4 #(
    .INIT(16'hEF40)) 
    \data_p1[0]_i_1__0 
       (.I0(state__0[0]),
        .I1(\data_p2_reg_n_0_[0] ),
        .I2(state__0[1]),
        .I3(\data_p2_reg[26]_0 [0]),
        .O(\data_p1[0]_i_1__0_n_0 ));
  LUT4 #(
    .INIT(16'hEF40)) 
    \data_p1[10]_i_1 
       (.I0(state__0[0]),
        .I1(\data_p2_reg_n_0_[10] ),
        .I2(state__0[1]),
        .I3(\data_p2_reg[26]_0 [10]),
        .O(\data_p1[10]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hEF40)) 
    \data_p1[11]_i_1 
       (.I0(state__0[0]),
        .I1(\data_p2_reg_n_0_[11] ),
        .I2(state__0[1]),
        .I3(\data_p2_reg[26]_0 [11]),
        .O(\data_p1[11]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hEF40)) 
    \data_p1[12]_i_1 
       (.I0(state__0[0]),
        .I1(\data_p2_reg_n_0_[12] ),
        .I2(state__0[1]),
        .I3(\data_p2_reg[26]_0 [12]),
        .O(\data_p1[12]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hEF40)) 
    \data_p1[13]_i_1 
       (.I0(state__0[0]),
        .I1(\data_p2_reg_n_0_[13] ),
        .I2(state__0[1]),
        .I3(\data_p2_reg[26]_0 [13]),
        .O(\data_p1[13]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hEF40)) 
    \data_p1[14]_i_1 
       (.I0(state__0[0]),
        .I1(\data_p2_reg_n_0_[14] ),
        .I2(state__0[1]),
        .I3(\data_p2_reg[26]_0 [14]),
        .O(\data_p1[14]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hEF40)) 
    \data_p1[15]_i_1 
       (.I0(state__0[0]),
        .I1(\data_p2_reg_n_0_[15] ),
        .I2(state__0[1]),
        .I3(\data_p2_reg[26]_0 [15]),
        .O(\data_p1[15]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hEF40)) 
    \data_p1[16]_i_1 
       (.I0(state__0[0]),
        .I1(\data_p2_reg_n_0_[16] ),
        .I2(state__0[1]),
        .I3(\data_p2_reg[26]_0 [16]),
        .O(\data_p1[16]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hEF40)) 
    \data_p1[17]_i_1 
       (.I0(state__0[0]),
        .I1(\data_p2_reg_n_0_[17] ),
        .I2(state__0[1]),
        .I3(\data_p2_reg[26]_0 [17]),
        .O(\data_p1[17]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hEF40)) 
    \data_p1[18]_i_1 
       (.I0(state__0[0]),
        .I1(\data_p2_reg_n_0_[18] ),
        .I2(state__0[1]),
        .I3(\data_p2_reg[26]_0 [18]),
        .O(\data_p1[18]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hEF40)) 
    \data_p1[19]_i_1 
       (.I0(state__0[0]),
        .I1(\data_p2_reg_n_0_[19] ),
        .I2(state__0[1]),
        .I3(\data_p2_reg[26]_0 [19]),
        .O(\data_p1[19]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hEF40)) 
    \data_p1[1]_i_1__0 
       (.I0(state__0[0]),
        .I1(\data_p2_reg_n_0_[1] ),
        .I2(state__0[1]),
        .I3(\data_p2_reg[26]_0 [1]),
        .O(\data_p1[1]_i_1__0_n_0 ));
  LUT4 #(
    .INIT(16'hEF40)) 
    \data_p1[20]_i_1 
       (.I0(state__0[0]),
        .I1(\data_p2_reg_n_0_[20] ),
        .I2(state__0[1]),
        .I3(\data_p2_reg[26]_0 [20]),
        .O(\data_p1[20]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hEF40)) 
    \data_p1[21]_i_1 
       (.I0(state__0[0]),
        .I1(\data_p2_reg_n_0_[21] ),
        .I2(state__0[1]),
        .I3(\data_p2_reg[26]_0 [21]),
        .O(\data_p1[21]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hEF40)) 
    \data_p1[22]_i_1 
       (.I0(state__0[0]),
        .I1(\data_p2_reg_n_0_[22] ),
        .I2(state__0[1]),
        .I3(\data_p2_reg[26]_0 [22]),
        .O(\data_p1[22]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hEF40)) 
    \data_p1[23]_i_1 
       (.I0(state__0[0]),
        .I1(\data_p2_reg_n_0_[23] ),
        .I2(state__0[1]),
        .I3(\data_p2_reg[26]_0 [23]),
        .O(\data_p1[23]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hEF40)) 
    \data_p1[24]_i_1 
       (.I0(state__0[0]),
        .I1(\data_p2_reg_n_0_[24] ),
        .I2(state__0[1]),
        .I3(\data_p2_reg[26]_0 [24]),
        .O(\data_p1[24]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hEF40)) 
    \data_p1[25]_i_1 
       (.I0(state__0[0]),
        .I1(\data_p2_reg_n_0_[25] ),
        .I2(state__0[1]),
        .I3(\data_p2_reg[26]_0 [25]),
        .O(\data_p1[25]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hEF40)) 
    \data_p1[2]_i_1__0 
       (.I0(state__0[0]),
        .I1(\data_p2_reg_n_0_[2] ),
        .I2(state__0[1]),
        .I3(\data_p2_reg[26]_0 [2]),
        .O(\data_p1[2]_i_1__0_n_0 ));
  LUT5 #(
    .INIT(32'hA222C000)) 
    \data_p1[31]_i_1 
       (.I0(out_stream_TREADY),
        .I1(state__0[0]),
        .I2(Q[4]),
        .I3(out_stream_TREADY_int_regslice),
        .I4(state__0[1]),
        .O(load_p1));
  LUT4 #(
    .INIT(16'hEF40)) 
    \data_p1[31]_i_2 
       (.I0(state__0[0]),
        .I1(\data_p2_reg_n_0_[26] ),
        .I2(state__0[1]),
        .I3(\data_p2_reg[26]_0 [26]),
        .O(\data_p1[31]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hEF40)) 
    \data_p1[3]_i_1__0 
       (.I0(state__0[0]),
        .I1(\data_p2_reg_n_0_[3] ),
        .I2(state__0[1]),
        .I3(\data_p2_reg[26]_0 [3]),
        .O(\data_p1[3]_i_1__0_n_0 ));
  LUT4 #(
    .INIT(16'hEF40)) 
    \data_p1[4]_i_1__0 
       (.I0(state__0[0]),
        .I1(\data_p2_reg_n_0_[4] ),
        .I2(state__0[1]),
        .I3(\data_p2_reg[26]_0 [4]),
        .O(\data_p1[4]_i_1__0_n_0 ));
  LUT4 #(
    .INIT(16'hEF40)) 
    \data_p1[5]_i_1__0 
       (.I0(state__0[0]),
        .I1(\data_p2_reg_n_0_[5] ),
        .I2(state__0[1]),
        .I3(\data_p2_reg[26]_0 [5]),
        .O(\data_p1[5]_i_1__0_n_0 ));
  LUT4 #(
    .INIT(16'hEF40)) 
    \data_p1[6]_i_1 
       (.I0(state__0[0]),
        .I1(\data_p2_reg_n_0_[6] ),
        .I2(state__0[1]),
        .I3(\data_p2_reg[26]_0 [6]),
        .O(\data_p1[6]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hEF40)) 
    \data_p1[7]_i_1 
       (.I0(state__0[0]),
        .I1(\data_p2_reg_n_0_[7] ),
        .I2(state__0[1]),
        .I3(\data_p2_reg[26]_0 [7]),
        .O(\data_p1[7]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hEF40)) 
    \data_p1[8]_i_1 
       (.I0(state__0[0]),
        .I1(\data_p2_reg_n_0_[8] ),
        .I2(state__0[1]),
        .I3(\data_p2_reg[26]_0 [8]),
        .O(\data_p1[8]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hEF40)) 
    \data_p1[9]_i_1 
       (.I0(state__0[0]),
        .I1(\data_p2_reg_n_0_[9] ),
        .I2(state__0[1]),
        .I3(\data_p2_reg[26]_0 [9]),
        .O(\data_p1[9]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[0] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[0]_i_1__0_n_0 ),
        .Q(out_stream_TDATA[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[10] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[10]_i_1_n_0 ),
        .Q(out_stream_TDATA[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[11] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[11]_i_1_n_0 ),
        .Q(out_stream_TDATA[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[12] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[12]_i_1_n_0 ),
        .Q(out_stream_TDATA[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[13] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[13]_i_1_n_0 ),
        .Q(out_stream_TDATA[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[14] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[14]_i_1_n_0 ),
        .Q(out_stream_TDATA[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[15] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[15]_i_1_n_0 ),
        .Q(out_stream_TDATA[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[16] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[16]_i_1_n_0 ),
        .Q(out_stream_TDATA[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[17] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[17]_i_1_n_0 ),
        .Q(out_stream_TDATA[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[18] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[18]_i_1_n_0 ),
        .Q(out_stream_TDATA[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[19] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[19]_i_1_n_0 ),
        .Q(out_stream_TDATA[19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[1] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[1]_i_1__0_n_0 ),
        .Q(out_stream_TDATA[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[20] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[20]_i_1_n_0 ),
        .Q(out_stream_TDATA[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[21] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[21]_i_1_n_0 ),
        .Q(out_stream_TDATA[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[22] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[22]_i_1_n_0 ),
        .Q(out_stream_TDATA[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[23] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[23]_i_1_n_0 ),
        .Q(out_stream_TDATA[23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[24] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[24]_i_1_n_0 ),
        .Q(out_stream_TDATA[24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[25] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[25]_i_1_n_0 ),
        .Q(out_stream_TDATA[25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[2] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[2]_i_1__0_n_0 ),
        .Q(out_stream_TDATA[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[31] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[31]_i_2_n_0 ),
        .Q(out_stream_TDATA[26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[3] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[3]_i_1__0_n_0 ),
        .Q(out_stream_TDATA[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[4] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[4]_i_1__0_n_0 ),
        .Q(out_stream_TDATA[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[5] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[5]_i_1__0_n_0 ),
        .Q(out_stream_TDATA[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[6] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[6]_i_1_n_0 ),
        .Q(out_stream_TDATA[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[7] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[7]_i_1_n_0 ),
        .Q(out_stream_TDATA[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[8] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[8]_i_1_n_0 ),
        .Q(out_stream_TDATA[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[9] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[9]_i_1_n_0 ),
        .Q(out_stream_TDATA[9]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h8)) 
    \data_p2[26]_i_1 
       (.I0(Q[4]),
        .I1(out_stream_TREADY_int_regslice),
        .O(E));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[0] 
       (.C(ap_clk),
        .CE(E),
        .D(\data_p2_reg[26]_0 [0]),
        .Q(\data_p2_reg_n_0_[0] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[10] 
       (.C(ap_clk),
        .CE(E),
        .D(\data_p2_reg[26]_0 [10]),
        .Q(\data_p2_reg_n_0_[10] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[11] 
       (.C(ap_clk),
        .CE(E),
        .D(\data_p2_reg[26]_0 [11]),
        .Q(\data_p2_reg_n_0_[11] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[12] 
       (.C(ap_clk),
        .CE(E),
        .D(\data_p2_reg[26]_0 [12]),
        .Q(\data_p2_reg_n_0_[12] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[13] 
       (.C(ap_clk),
        .CE(E),
        .D(\data_p2_reg[26]_0 [13]),
        .Q(\data_p2_reg_n_0_[13] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[14] 
       (.C(ap_clk),
        .CE(E),
        .D(\data_p2_reg[26]_0 [14]),
        .Q(\data_p2_reg_n_0_[14] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[15] 
       (.C(ap_clk),
        .CE(E),
        .D(\data_p2_reg[26]_0 [15]),
        .Q(\data_p2_reg_n_0_[15] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[16] 
       (.C(ap_clk),
        .CE(E),
        .D(\data_p2_reg[26]_0 [16]),
        .Q(\data_p2_reg_n_0_[16] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[17] 
       (.C(ap_clk),
        .CE(E),
        .D(\data_p2_reg[26]_0 [17]),
        .Q(\data_p2_reg_n_0_[17] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[18] 
       (.C(ap_clk),
        .CE(E),
        .D(\data_p2_reg[26]_0 [18]),
        .Q(\data_p2_reg_n_0_[18] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[19] 
       (.C(ap_clk),
        .CE(E),
        .D(\data_p2_reg[26]_0 [19]),
        .Q(\data_p2_reg_n_0_[19] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[1] 
       (.C(ap_clk),
        .CE(E),
        .D(\data_p2_reg[26]_0 [1]),
        .Q(\data_p2_reg_n_0_[1] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[20] 
       (.C(ap_clk),
        .CE(E),
        .D(\data_p2_reg[26]_0 [20]),
        .Q(\data_p2_reg_n_0_[20] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[21] 
       (.C(ap_clk),
        .CE(E),
        .D(\data_p2_reg[26]_0 [21]),
        .Q(\data_p2_reg_n_0_[21] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[22] 
       (.C(ap_clk),
        .CE(E),
        .D(\data_p2_reg[26]_0 [22]),
        .Q(\data_p2_reg_n_0_[22] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[23] 
       (.C(ap_clk),
        .CE(E),
        .D(\data_p2_reg[26]_0 [23]),
        .Q(\data_p2_reg_n_0_[23] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[24] 
       (.C(ap_clk),
        .CE(E),
        .D(\data_p2_reg[26]_0 [24]),
        .Q(\data_p2_reg_n_0_[24] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[25] 
       (.C(ap_clk),
        .CE(E),
        .D(\data_p2_reg[26]_0 [25]),
        .Q(\data_p2_reg_n_0_[25] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[26] 
       (.C(ap_clk),
        .CE(E),
        .D(\data_p2_reg[26]_0 [26]),
        .Q(\data_p2_reg_n_0_[26] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[2] 
       (.C(ap_clk),
        .CE(E),
        .D(\data_p2_reg[26]_0 [2]),
        .Q(\data_p2_reg_n_0_[2] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[3] 
       (.C(ap_clk),
        .CE(E),
        .D(\data_p2_reg[26]_0 [3]),
        .Q(\data_p2_reg_n_0_[3] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[4] 
       (.C(ap_clk),
        .CE(E),
        .D(\data_p2_reg[26]_0 [4]),
        .Q(\data_p2_reg_n_0_[4] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[5] 
       (.C(ap_clk),
        .CE(E),
        .D(\data_p2_reg[26]_0 [5]),
        .Q(\data_p2_reg_n_0_[5] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[6] 
       (.C(ap_clk),
        .CE(E),
        .D(\data_p2_reg[26]_0 [6]),
        .Q(\data_p2_reg_n_0_[6] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[7] 
       (.C(ap_clk),
        .CE(E),
        .D(\data_p2_reg[26]_0 [7]),
        .Q(\data_p2_reg_n_0_[7] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[8] 
       (.C(ap_clk),
        .CE(E),
        .D(\data_p2_reg[26]_0 [8]),
        .Q(\data_p2_reg_n_0_[8] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[9] 
       (.C(ap_clk),
        .CE(E),
        .D(\data_p2_reg[26]_0 [9]),
        .Q(\data_p2_reg_n_0_[9] ),
        .R(1'b0));
  LUT5 #(
    .INIT(32'hFFFFFFEA)) 
    p_reg_reg_i_1__0
       (.I0(Q[1]),
        .I1(Q[4]),
        .I2(out_stream_TREADY_int_regslice),
        .I3(Q[3]),
        .I4(Q[2]),
        .O(grp_fu_563_ce));
  LUT5 #(
    .INIT(32'hF444CCCC)) 
    \state[0]_i_1__0 
       (.I0(out_stream_TREADY),
        .I1(out_stream_TVALID),
        .I2(out_stream_TREADY_int_regslice),
        .I3(Q[4]),
        .I4(state),
        .O(\state[0]_i_1__0_n_0 ));
  LUT5 #(
    .INIT(32'hAEEEFFFF)) 
    \state[1]_i_1 
       (.I0(out_stream_TREADY),
        .I1(state),
        .I2(out_stream_TREADY_int_regslice),
        .I3(Q[4]),
        .I4(out_stream_TVALID),
        .O(\state[1]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \state_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\state[0]_i_1__0_n_0 ),
        .Q(out_stream_TVALID),
        .R(SR));
  FDSE #(
    .INIT(1'b0)) 
    \state_reg[1] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\state[1]_i_1_n_0 ),
        .Q(state),
        .S(SR));
endmodule

(* ORIG_REF_NAME = "fir_filter_regslice_both" *) 
module design_1_fir_filter_0_1_fir_filter_regslice_both__parameterized0
   (out_stream_TSTRB,
    SR,
    ap_clk,
    out_stream_TREADY,
    Q,
    out_stream_TREADY_int_regslice,
    E);
  output [0:0]out_stream_TSTRB;
  input [0:0]SR;
  input ap_clk;
  input out_stream_TREADY;
  input [0:0]Q;
  input out_stream_TREADY_int_regslice;
  input [0:0]E;

  wire [0:0]E;
  wire [0:0]Q;
  wire [0:0]SR;
  wire ack_in_t_i_1__2_n_0;
  wire ack_in_t_reg_n_0;
  wire ap_clk;
  wire \data_p1[3]_i_1_n_0 ;
  wire [3:3]data_p2;
  wire \data_p2[3]_i_1_n_0 ;
  wire [1:0]next__0;
  wire out_stream_TREADY;
  wire out_stream_TREADY_int_regslice;
  wire [0:0]out_stream_TSTRB;
  wire [1:0]state__0;

  LUT5 #(
    .INIT(32'hBFAAFFFF)) 
    \FSM_sequential_state[0]_i_1__2 
       (.I0(out_stream_TREADY),
        .I1(Q),
        .I2(out_stream_TREADY_int_regslice),
        .I3(state__0[0]),
        .I4(state__0[1]),
        .O(next__0[0]));
  LUT6 #(
    .INIT(64'hFC4C4C4CCC4C4C4C)) 
    \FSM_sequential_state[1]_i_1__3 
       (.I0(out_stream_TREADY),
        .I1(state__0[1]),
        .I2(state__0[0]),
        .I3(Q),
        .I4(out_stream_TREADY_int_regslice),
        .I5(ack_in_t_reg_n_0),
        .O(next__0[1]));
  (* FSM_ENCODED_STATES = "ZERO:01,TWO:10,ONE:11,iSTATE:00" *) 
  FDSE #(
    .INIT(1'b0)) 
    \FSM_sequential_state_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(next__0[0]),
        .Q(state__0[0]),
        .S(SR));
  (* FSM_ENCODED_STATES = "ZERO:01,TWO:10,ONE:11,iSTATE:00" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_state_reg[1] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(next__0[1]),
        .Q(state__0[1]),
        .R(SR));
  LUT6 #(
    .INIT(64'hBFFFFFFF00FFAA00)) 
    ack_in_t_i_1__2
       (.I0(out_stream_TREADY),
        .I1(out_stream_TREADY_int_regslice),
        .I2(Q),
        .I3(state__0[1]),
        .I4(state__0[0]),
        .I5(ack_in_t_reg_n_0),
        .O(ack_in_t_i_1__2_n_0));
  FDRE #(
    .INIT(1'b0)) 
    ack_in_t_reg
       (.C(ap_clk),
        .CE(1'b1),
        .D(ack_in_t_i_1__2_n_0),
        .Q(ack_in_t_reg_n_0),
        .R(SR));
  LUT6 #(
    .INIT(64'hFFFFBFBFCF008080)) 
    \data_p1[3]_i_1 
       (.I0(data_p2),
        .I1(out_stream_TREADY),
        .I2(state__0[1]),
        .I3(E),
        .I4(state__0[0]),
        .I5(out_stream_TSTRB),
        .O(\data_p1[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[3] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\data_p1[3]_i_1_n_0 ),
        .Q(out_stream_TSTRB),
        .R(1'b0));
  LUT4 #(
    .INIT(16'hFF80)) 
    \data_p2[3]_i_1 
       (.I0(ack_in_t_reg_n_0),
        .I1(Q),
        .I2(out_stream_TREADY_int_regslice),
        .I3(data_p2),
        .O(\data_p2[3]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[3] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\data_p2[3]_i_1_n_0 ),
        .Q(data_p2),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "fir_filter_regslice_both" *) 
module design_1_fir_filter_0_1_fir_filter_regslice_both__parameterized1
   (\data_p1_reg[0]_0 ,
    SR,
    ap_clk,
    Q,
    ack_in_t_reg_0,
    in_stream_TVALID,
    in_stream_TLAST);
  output \data_p1_reg[0]_0 ;
  input [0:0]SR;
  input ap_clk;
  input [0:0]Q;
  input [0:0]ack_in_t_reg_0;
  input in_stream_TVALID;
  input [0:0]in_stream_TLAST;

  wire [0:0]Q;
  wire [0:0]SR;
  wire ack_in_t_i_1__0_n_0;
  wire [0:0]ack_in_t_reg_0;
  wire ack_in_t_reg_n_0;
  wire ap_clk;
  wire \data_p1[0]_i_1__1_n_0 ;
  wire \data_p1_reg[0]_0 ;
  wire data_p2;
  wire \data_p2[0]_i_1_n_0 ;
  wire [0:0]in_stream_TLAST;
  wire in_stream_TVALID;
  wire load_p1;
  wire [1:0]next__0;
  wire [1:0]state__0;

  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h88F8FFFF)) 
    \FSM_sequential_state[0]_i_1__0 
       (.I0(Q),
        .I1(ack_in_t_reg_0),
        .I2(state__0[0]),
        .I3(in_stream_TVALID),
        .I4(state__0[1]),
        .O(next__0[0]));
  LUT6 #(
    .INIT(64'hFFF07070F0F0F0F0)) 
    \FSM_sequential_state[1]_i_1__0 
       (.I0(Q),
        .I1(ack_in_t_reg_0),
        .I2(state__0[1]),
        .I3(ack_in_t_reg_n_0),
        .I4(in_stream_TVALID),
        .I5(state__0[0]),
        .O(next__0[1]));
  (* FSM_ENCODED_STATES = "ZERO:01,TWO:10,ONE:11,iSTATE:00" *) 
  FDSE #(
    .INIT(1'b0)) 
    \FSM_sequential_state_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(next__0[0]),
        .Q(state__0[0]),
        .S(SR));
  (* FSM_ENCODED_STATES = "ZERO:01,TWO:10,ONE:11,iSTATE:00" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_state_reg[1] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(next__0[1]),
        .Q(state__0[1]),
        .R(SR));
  LUT6 #(
    .INIT(64'hD5FFFFFF00FFC000)) 
    ack_in_t_i_1__0
       (.I0(in_stream_TVALID),
        .I1(ack_in_t_reg_0),
        .I2(Q),
        .I3(state__0[1]),
        .I4(state__0[0]),
        .I5(ack_in_t_reg_n_0),
        .O(ack_in_t_i_1__0_n_0));
  FDRE #(
    .INIT(1'b0)) 
    ack_in_t_reg
       (.C(ap_clk),
        .CE(1'b1),
        .D(ack_in_t_i_1__0_n_0),
        .Q(ack_in_t_reg_n_0),
        .R(SR));
  LUT6 #(
    .INIT(64'hFB08FFFFFB080000)) 
    \data_p1[0]_i_1__1 
       (.I0(data_p2),
        .I1(state__0[1]),
        .I2(state__0[0]),
        .I3(in_stream_TLAST),
        .I4(load_p1),
        .I5(\data_p1_reg[0]_0 ),
        .O(\data_p1[0]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h8F008080)) 
    \data_p1[0]_i_2 
       (.I0(ack_in_t_reg_0),
        .I1(Q),
        .I2(state__0[1]),
        .I3(in_stream_TVALID),
        .I4(state__0[0]),
        .O(load_p1));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\data_p1[0]_i_1__1_n_0 ),
        .Q(\data_p1_reg[0]_0 ),
        .R(1'b0));
  LUT4 #(
    .INIT(16'hBF80)) 
    \data_p2[0]_i_1 
       (.I0(in_stream_TLAST),
        .I1(in_stream_TVALID),
        .I2(ack_in_t_reg_n_0),
        .I3(data_p2),
        .O(\data_p2[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\data_p2[0]_i_1_n_0 ),
        .Q(data_p2),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "fir_filter_regslice_both" *) 
module design_1_fir_filter_0_1_fir_filter_regslice_both__parameterized1_1
   (out_stream_TLAST,
    SR,
    ap_clk,
    out_stream_TREADY,
    Q,
    out_stream_TREADY_int_regslice,
    curr_pkt_last_reg_574);
  output [0:0]out_stream_TLAST;
  input [0:0]SR;
  input ap_clk;
  input out_stream_TREADY;
  input [0:0]Q;
  input out_stream_TREADY_int_regslice;
  input curr_pkt_last_reg_574;

  wire [0:0]Q;
  wire [0:0]SR;
  wire ack_in_t_i_1__3_n_0;
  wire ack_in_t_reg_n_0;
  wire ap_clk;
  wire curr_pkt_last_reg_574;
  wire \data_p1[0]_i_1__2_n_0 ;
  wire data_p2;
  wire \data_p2[0]_i_1__0_n_0 ;
  wire load_p1;
  wire [1:0]next__0;
  wire [0:0]out_stream_TLAST;
  wire out_stream_TREADY;
  wire out_stream_TREADY_int_regslice;
  wire [1:0]state__0;

  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'hBFAAFFFF)) 
    \FSM_sequential_state[0]_i_1__3 
       (.I0(out_stream_TREADY),
        .I1(Q),
        .I2(out_stream_TREADY_int_regslice),
        .I3(state__0[0]),
        .I4(state__0[1]),
        .O(next__0[0]));
  LUT6 #(
    .INIT(64'hFC444444CCCCCCCC)) 
    \FSM_sequential_state[1]_i_1__1 
       (.I0(out_stream_TREADY),
        .I1(state__0[1]),
        .I2(ack_in_t_reg_n_0),
        .I3(Q),
        .I4(out_stream_TREADY_int_regslice),
        .I5(state__0[0]),
        .O(next__0[1]));
  (* FSM_ENCODED_STATES = "ZERO:01,TWO:10,ONE:11,iSTATE:00" *) 
  FDSE #(
    .INIT(1'b0)) 
    \FSM_sequential_state_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(next__0[0]),
        .Q(state__0[0]),
        .S(SR));
  (* FSM_ENCODED_STATES = "ZERO:01,TWO:10,ONE:11,iSTATE:00" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_state_reg[1] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(next__0[1]),
        .Q(state__0[1]),
        .R(SR));
  LUT6 #(
    .INIT(64'hBFFFFFFF00FFAA00)) 
    ack_in_t_i_1__3
       (.I0(out_stream_TREADY),
        .I1(out_stream_TREADY_int_regslice),
        .I2(Q),
        .I3(state__0[1]),
        .I4(state__0[0]),
        .I5(ack_in_t_reg_n_0),
        .O(ack_in_t_i_1__3_n_0));
  FDRE #(
    .INIT(1'b0)) 
    ack_in_t_reg
       (.C(ap_clk),
        .CE(1'b1),
        .D(ack_in_t_i_1__3_n_0),
        .Q(ack_in_t_reg_n_0),
        .R(SR));
  LUT6 #(
    .INIT(64'hEF40FFFFEF400000)) 
    \data_p1[0]_i_1__2 
       (.I0(state__0[0]),
        .I1(data_p2),
        .I2(state__0[1]),
        .I3(curr_pkt_last_reg_574),
        .I4(load_p1),
        .I5(out_stream_TLAST),
        .O(\data_p1[0]_i_1__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'hB0008888)) 
    \data_p1[0]_i_2__0 
       (.I0(out_stream_TREADY),
        .I1(state__0[1]),
        .I2(out_stream_TREADY_int_regslice),
        .I3(Q),
        .I4(state__0[0]),
        .O(load_p1));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\data_p1[0]_i_1__2_n_0 ),
        .Q(out_stream_TLAST),
        .R(1'b0));
  LUT5 #(
    .INIT(32'hBFFF8000)) 
    \data_p2[0]_i_1__0 
       (.I0(curr_pkt_last_reg_574),
        .I1(out_stream_TREADY_int_regslice),
        .I2(Q),
        .I3(ack_in_t_reg_n_0),
        .I4(data_p2),
        .O(\data_p2[0]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\data_p2[0]_i_1__0_n_0 ),
        .Q(data_p2),
        .R(1'b0));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
