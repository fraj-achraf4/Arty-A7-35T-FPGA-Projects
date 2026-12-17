// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
// Date        : Wed May 13 12:05:21 2026
// Host        : DESKTOP-2F8F5S8 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/project_test_vivado/projet_hls/fir_system/fir_system.gen/sources_1/bd/design_1/ip/design_1_fir_filter_0_1/design_1_fir_filter_0_1_sim_netlist.v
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
   (s_axi_CTRL_ARADDR,
    s_axi_CTRL_ARREADY,
    s_axi_CTRL_ARVALID,
    s_axi_CTRL_AWADDR,
    s_axi_CTRL_AWREADY,
    s_axi_CTRL_AWVALID,
    s_axi_CTRL_BREADY,
    s_axi_CTRL_BRESP,
    s_axi_CTRL_BVALID,
    s_axi_CTRL_RDATA,
    s_axi_CTRL_RREADY,
    s_axi_CTRL_RRESP,
    s_axi_CTRL_RVALID,
    s_axi_CTRL_WDATA,
    s_axi_CTRL_WREADY,
    s_axi_CTRL_WSTRB,
    s_axi_CTRL_WVALID,
    ap_clk,
    ap_rst_n,
    interrupt);
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_CTRL ARADDR" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s_axi_CTRL, ADDR_WIDTH 5, DATA_WIDTH 32, PROTOCOL AXI4LITE, READ_WRITE_MODE READ_WRITE, FREQ_HZ 100000000, ID_WIDTH 0, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 0, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN design_1_CLK100MHZ, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *) input [4:0]s_axi_CTRL_ARADDR;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_CTRL ARREADY" *) output s_axi_CTRL_ARREADY;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_CTRL ARVALID" *) input s_axi_CTRL_ARVALID;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_CTRL AWADDR" *) input [4:0]s_axi_CTRL_AWADDR;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_CTRL AWREADY" *) output s_axi_CTRL_AWREADY;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_CTRL AWVALID" *) input s_axi_CTRL_AWVALID;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_CTRL BREADY" *) input s_axi_CTRL_BREADY;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_CTRL BRESP" *) output [1:0]s_axi_CTRL_BRESP;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_CTRL BVALID" *) output s_axi_CTRL_BVALID;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_CTRL RDATA" *) output [31:0]s_axi_CTRL_RDATA;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_CTRL RREADY" *) input s_axi_CTRL_RREADY;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_CTRL RRESP" *) output [1:0]s_axi_CTRL_RRESP;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_CTRL RVALID" *) output s_axi_CTRL_RVALID;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_CTRL WDATA" *) input [31:0]s_axi_CTRL_WDATA;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_CTRL WREADY" *) output s_axi_CTRL_WREADY;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_CTRL WSTRB" *) input [3:0]s_axi_CTRL_WSTRB;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_CTRL WVALID" *) input s_axi_CTRL_WVALID;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 ap_clk CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME ap_clk, ASSOCIATED_BUSIF s_axi_CTRL, ASSOCIATED_RESET ap_rst_n, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_CLK100MHZ, INSERT_VIP 0" *) input ap_clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 ap_rst_n RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME ap_rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input ap_rst_n;
  (* X_INTERFACE_INFO = "xilinx.com:signal:interrupt:1.0 interrupt INTERRUPT" *) (* X_INTERFACE_MODE = "master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME interrupt, SENSITIVITY LEVEL_HIGH, PortWidth 1" *) output interrupt;

  wire \<const0> ;
  wire ap_clk;
  wire ap_rst_n;
  wire interrupt;
  wire [4:0]s_axi_CTRL_ARADDR;
  wire s_axi_CTRL_ARREADY;
  wire s_axi_CTRL_ARVALID;
  wire [4:0]s_axi_CTRL_AWADDR;
  wire s_axi_CTRL_AWREADY;
  wire s_axi_CTRL_AWVALID;
  wire s_axi_CTRL_BREADY;
  wire s_axi_CTRL_BVALID;
  wire [15:0]\^s_axi_CTRL_RDATA ;
  wire s_axi_CTRL_RREADY;
  wire s_axi_CTRL_RVALID;
  wire [31:0]s_axi_CTRL_WDATA;
  wire s_axi_CTRL_WREADY;
  wire [3:0]s_axi_CTRL_WSTRB;
  wire s_axi_CTRL_WVALID;
  wire [1:0]NLW_inst_s_axi_CTRL_BRESP_UNCONNECTED;
  wire [31:16]NLW_inst_s_axi_CTRL_RDATA_UNCONNECTED;
  wire [1:0]NLW_inst_s_axi_CTRL_RRESP_UNCONNECTED;

  assign s_axi_CTRL_BRESP[1] = \<const0> ;
  assign s_axi_CTRL_BRESP[0] = \<const0> ;
  assign s_axi_CTRL_RDATA[31] = \<const0> ;
  assign s_axi_CTRL_RDATA[30] = \<const0> ;
  assign s_axi_CTRL_RDATA[29] = \<const0> ;
  assign s_axi_CTRL_RDATA[28] = \<const0> ;
  assign s_axi_CTRL_RDATA[27] = \<const0> ;
  assign s_axi_CTRL_RDATA[26] = \<const0> ;
  assign s_axi_CTRL_RDATA[25] = \<const0> ;
  assign s_axi_CTRL_RDATA[24] = \<const0> ;
  assign s_axi_CTRL_RDATA[23] = \<const0> ;
  assign s_axi_CTRL_RDATA[22] = \<const0> ;
  assign s_axi_CTRL_RDATA[21] = \<const0> ;
  assign s_axi_CTRL_RDATA[20] = \<const0> ;
  assign s_axi_CTRL_RDATA[19] = \<const0> ;
  assign s_axi_CTRL_RDATA[18] = \<const0> ;
  assign s_axi_CTRL_RDATA[17] = \<const0> ;
  assign s_axi_CTRL_RDATA[16] = \<const0> ;
  assign s_axi_CTRL_RDATA[15:0] = \^s_axi_CTRL_RDATA [15:0];
  assign s_axi_CTRL_RRESP[1] = \<const0> ;
  assign s_axi_CTRL_RRESP[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  (* C_S_AXI_CTRL_ADDR_WIDTH = "5" *) 
  (* C_S_AXI_CTRL_DATA_WIDTH = "32" *) 
  (* C_S_AXI_CTRL_WSTRB_WIDTH = "4" *) 
  (* C_S_AXI_DATA_WIDTH = "32" *) 
  (* C_S_AXI_WSTRB_WIDTH = "4" *) 
  (* SDX_KERNEL = "true" *) 
  (* SDX_KERNEL_SYNTH_INST = "inst" *) 
  (* SDX_KERNEL_TYPE = "hls" *) 
  (* ap_ST_fsm_pp0_stage0 = "1'b1" *) 
  design_1_fir_filter_0_1_fir_filter inst
       (.ap_clk(ap_clk),
        .ap_rst_n(ap_rst_n),
        .interrupt(interrupt),
        .s_axi_CTRL_ARADDR(s_axi_CTRL_ARADDR),
        .s_axi_CTRL_ARREADY(s_axi_CTRL_ARREADY),
        .s_axi_CTRL_ARVALID(s_axi_CTRL_ARVALID),
        .s_axi_CTRL_AWADDR({s_axi_CTRL_AWADDR[4:2],1'b0,1'b0}),
        .s_axi_CTRL_AWREADY(s_axi_CTRL_AWREADY),
        .s_axi_CTRL_AWVALID(s_axi_CTRL_AWVALID),
        .s_axi_CTRL_BREADY(s_axi_CTRL_BREADY),
        .s_axi_CTRL_BRESP(NLW_inst_s_axi_CTRL_BRESP_UNCONNECTED[1:0]),
        .s_axi_CTRL_BVALID(s_axi_CTRL_BVALID),
        .s_axi_CTRL_RDATA({NLW_inst_s_axi_CTRL_RDATA_UNCONNECTED[31:16],\^s_axi_CTRL_RDATA }),
        .s_axi_CTRL_RREADY(s_axi_CTRL_RREADY),
        .s_axi_CTRL_RRESP(NLW_inst_s_axi_CTRL_RRESP_UNCONNECTED[1:0]),
        .s_axi_CTRL_RVALID(s_axi_CTRL_RVALID),
        .s_axi_CTRL_WDATA({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,s_axi_CTRL_WDATA[15:0]}),
        .s_axi_CTRL_WREADY(s_axi_CTRL_WREADY),
        .s_axi_CTRL_WSTRB({1'b0,1'b0,s_axi_CTRL_WSTRB[1:0]}),
        .s_axi_CTRL_WVALID(s_axi_CTRL_WVALID));
endmodule

(* C_S_AXI_CTRL_ADDR_WIDTH = "5" *) (* C_S_AXI_CTRL_DATA_WIDTH = "32" *) (* C_S_AXI_CTRL_WSTRB_WIDTH = "4" *) 
(* C_S_AXI_DATA_WIDTH = "32" *) (* C_S_AXI_WSTRB_WIDTH = "4" *) (* ORIG_REF_NAME = "fir_filter" *) 
(* ap_ST_fsm_pp0_stage0 = "1'b1" *) (* hls_module = "yes" *) 
module design_1_fir_filter_0_1_fir_filter
   (ap_clk,
    ap_rst_n,
    s_axi_CTRL_AWVALID,
    s_axi_CTRL_AWREADY,
    s_axi_CTRL_AWADDR,
    s_axi_CTRL_WVALID,
    s_axi_CTRL_WREADY,
    s_axi_CTRL_WDATA,
    s_axi_CTRL_WSTRB,
    s_axi_CTRL_ARVALID,
    s_axi_CTRL_ARREADY,
    s_axi_CTRL_ARADDR,
    s_axi_CTRL_RVALID,
    s_axi_CTRL_RREADY,
    s_axi_CTRL_RDATA,
    s_axi_CTRL_RRESP,
    s_axi_CTRL_BVALID,
    s_axi_CTRL_BREADY,
    s_axi_CTRL_BRESP,
    interrupt);
  input ap_clk;
  input ap_rst_n;
  input s_axi_CTRL_AWVALID;
  output s_axi_CTRL_AWREADY;
  input [4:0]s_axi_CTRL_AWADDR;
  input s_axi_CTRL_WVALID;
  output s_axi_CTRL_WREADY;
  input [31:0]s_axi_CTRL_WDATA;
  input [3:0]s_axi_CTRL_WSTRB;
  input s_axi_CTRL_ARVALID;
  output s_axi_CTRL_ARREADY;
  input [4:0]s_axi_CTRL_ARADDR;
  output s_axi_CTRL_RVALID;
  input s_axi_CTRL_RREADY;
  output [31:0]s_axi_CTRL_RDATA;
  output [1:0]s_axi_CTRL_RRESP;
  output s_axi_CTRL_BVALID;
  input s_axi_CTRL_BREADY;
  output [1:0]s_axi_CTRL_BRESP;
  output interrupt;

  wire \<const0> ;
  wire [25:0]add_ln34_1_reg_585;
  wire \add_ln34_3_reg_565[13]_i_10_n_0 ;
  wire \add_ln34_3_reg_565[13]_i_11_n_0 ;
  wire \add_ln34_3_reg_565[13]_i_12_n_0 ;
  wire \add_ln34_3_reg_565[13]_i_13_n_0 ;
  wire \add_ln34_3_reg_565[13]_i_2_n_0 ;
  wire \add_ln34_3_reg_565[13]_i_3_n_0 ;
  wire \add_ln34_3_reg_565[13]_i_4_n_0 ;
  wire \add_ln34_3_reg_565[13]_i_5_n_0 ;
  wire \add_ln34_3_reg_565[13]_i_6_n_0 ;
  wire \add_ln34_3_reg_565[13]_i_7_n_0 ;
  wire \add_ln34_3_reg_565[13]_i_8_n_0 ;
  wire \add_ln34_3_reg_565[13]_i_9_n_0 ;
  wire \add_ln34_3_reg_565[17]_i_10_n_0 ;
  wire \add_ln34_3_reg_565[17]_i_11_n_0 ;
  wire \add_ln34_3_reg_565[17]_i_12_n_0 ;
  wire \add_ln34_3_reg_565[17]_i_13_n_0 ;
  wire \add_ln34_3_reg_565[17]_i_2_n_0 ;
  wire \add_ln34_3_reg_565[17]_i_3_n_0 ;
  wire \add_ln34_3_reg_565[17]_i_4_n_0 ;
  wire \add_ln34_3_reg_565[17]_i_5_n_0 ;
  wire \add_ln34_3_reg_565[17]_i_6_n_0 ;
  wire \add_ln34_3_reg_565[17]_i_7_n_0 ;
  wire \add_ln34_3_reg_565[17]_i_8_n_0 ;
  wire \add_ln34_3_reg_565[17]_i_9_n_0 ;
  wire \add_ln34_3_reg_565[21]_i_10_n_0 ;
  wire \add_ln34_3_reg_565[21]_i_11_n_0 ;
  wire \add_ln34_3_reg_565[21]_i_12_n_0 ;
  wire \add_ln34_3_reg_565[21]_i_13_n_0 ;
  wire \add_ln34_3_reg_565[21]_i_14_n_0 ;
  wire \add_ln34_3_reg_565[21]_i_15_n_0 ;
  wire \add_ln34_3_reg_565[21]_i_2_n_0 ;
  wire \add_ln34_3_reg_565[21]_i_3_n_0 ;
  wire \add_ln34_3_reg_565[21]_i_4_n_0 ;
  wire \add_ln34_3_reg_565[21]_i_5_n_0 ;
  wire \add_ln34_3_reg_565[21]_i_6_n_0 ;
  wire \add_ln34_3_reg_565[21]_i_7_n_0 ;
  wire \add_ln34_3_reg_565[21]_i_8_n_0 ;
  wire \add_ln34_3_reg_565[21]_i_9_n_0 ;
  wire \add_ln34_3_reg_565[5]_i_2_n_0 ;
  wire \add_ln34_3_reg_565[5]_i_3_n_0 ;
  wire \add_ln34_3_reg_565[5]_i_4_n_0 ;
  wire \add_ln34_3_reg_565[5]_i_5_n_0 ;
  wire \add_ln34_3_reg_565[9]_i_10_n_0 ;
  wire \add_ln34_3_reg_565[9]_i_11_n_0 ;
  wire \add_ln34_3_reg_565[9]_i_2_n_0 ;
  wire \add_ln34_3_reg_565[9]_i_3_n_0 ;
  wire \add_ln34_3_reg_565[9]_i_4_n_0 ;
  wire \add_ln34_3_reg_565[9]_i_5_n_0 ;
  wire \add_ln34_3_reg_565[9]_i_6_n_0 ;
  wire \add_ln34_3_reg_565[9]_i_7_n_0 ;
  wire \add_ln34_3_reg_565[9]_i_8_n_0 ;
  wire \add_ln34_3_reg_565[9]_i_9_n_0 ;
  wire [20:0]add_ln34_3_reg_565_pp0_iter2_reg_reg;
  wire [20:0]add_ln34_3_reg_565_pp0_iter3_reg_reg;
  wire \add_ln34_3_reg_565_reg[13]_i_1_n_0 ;
  wire \add_ln34_3_reg_565_reg[13]_i_1_n_1 ;
  wire \add_ln34_3_reg_565_reg[13]_i_1_n_2 ;
  wire \add_ln34_3_reg_565_reg[13]_i_1_n_3 ;
  wire \add_ln34_3_reg_565_reg[17]_i_1_n_0 ;
  wire \add_ln34_3_reg_565_reg[17]_i_1_n_1 ;
  wire \add_ln34_3_reg_565_reg[17]_i_1_n_2 ;
  wire \add_ln34_3_reg_565_reg[17]_i_1_n_3 ;
  wire \add_ln34_3_reg_565_reg[21]_i_1_n_0 ;
  wire \add_ln34_3_reg_565_reg[21]_i_1_n_1 ;
  wire \add_ln34_3_reg_565_reg[21]_i_1_n_2 ;
  wire \add_ln34_3_reg_565_reg[21]_i_1_n_3 ;
  wire \add_ln34_3_reg_565_reg[5]_i_1_n_0 ;
  wire \add_ln34_3_reg_565_reg[5]_i_1_n_1 ;
  wire \add_ln34_3_reg_565_reg[5]_i_1_n_2 ;
  wire \add_ln34_3_reg_565_reg[5]_i_1_n_3 ;
  wire \add_ln34_3_reg_565_reg[9]_i_1_n_0 ;
  wire \add_ln34_3_reg_565_reg[9]_i_1_n_1 ;
  wire \add_ln34_3_reg_565_reg[9]_i_1_n_2 ;
  wire \add_ln34_3_reg_565_reg[9]_i_1_n_3 ;
  wire \add_ln34_3_reg_565_reg_n_0_[10] ;
  wire \add_ln34_3_reg_565_reg_n_0_[11] ;
  wire \add_ln34_3_reg_565_reg_n_0_[12] ;
  wire \add_ln34_3_reg_565_reg_n_0_[13] ;
  wire \add_ln34_3_reg_565_reg_n_0_[14] ;
  wire \add_ln34_3_reg_565_reg_n_0_[15] ;
  wire \add_ln34_3_reg_565_reg_n_0_[16] ;
  wire \add_ln34_3_reg_565_reg_n_0_[17] ;
  wire \add_ln34_3_reg_565_reg_n_0_[18] ;
  wire \add_ln34_3_reg_565_reg_n_0_[19] ;
  wire \add_ln34_3_reg_565_reg_n_0_[20] ;
  wire \add_ln34_3_reg_565_reg_n_0_[21] ;
  wire \add_ln34_3_reg_565_reg_n_0_[22] ;
  wire \add_ln34_3_reg_565_reg_n_0_[2] ;
  wire \add_ln34_3_reg_565_reg_n_0_[3] ;
  wire \add_ln34_3_reg_565_reg_n_0_[4] ;
  wire \add_ln34_3_reg_565_reg_n_0_[5] ;
  wire \add_ln34_3_reg_565_reg_n_0_[6] ;
  wire \add_ln34_3_reg_565_reg_n_0_[7] ;
  wire \add_ln34_3_reg_565_reg_n_0_[8] ;
  wire \add_ln34_3_reg_565_reg_n_0_[9] ;
  wire [24:2]add_ln34_4_fu_463_p2;
  wire [24:0]add_ln34_4_reg_590;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_0;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_1;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_10;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_11;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_12;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_13;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_14;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_15;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_16;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_17;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_18;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_19;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_2;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_20;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_21;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_22;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_23;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_24;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_25;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_26;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_27;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_28;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_29;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_3;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_30;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_31;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_32;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_33;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_34;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_35;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_36;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_37;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_38;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_39;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_4;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_40;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_41;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_42;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_43;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_44;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_45;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_46;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_47;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_5;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_6;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_7;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_8;
  wire am_addmul_16s_16s_7ns_25_4_1_U2_n_9;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_0;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_1;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_10;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_11;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_12;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_13;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_14;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_15;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_16;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_17;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_18;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_19;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_2;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_20;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_21;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_22;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_23;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_24;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_3;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_4;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_5;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_6;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_7;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_8;
  wire ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_9;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_0;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_1;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_10;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_11;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_12;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_13;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_14;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_15;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_16;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_17;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_18;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_19;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_2;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_20;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_21;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_22;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_23;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_24;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_25;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_26;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_27;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_28;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_29;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_3;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_4;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_5;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_53;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_54;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_6;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_7;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_8;
  wire ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_9;
  wire ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_0;
  wire ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_1;
  wire ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_10;
  wire ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_11;
  wire ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_12;
  wire ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_13;
  wire ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_14;
  wire ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_15;
  wire ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_16;
  wire ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_17;
  wire ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_18;
  wire ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_19;
  wire ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_2;
  wire ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_20;
  wire ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_21;
  wire ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_22;
  wire ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_23;
  wire ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_24;
  wire ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_25;
  wire ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_3;
  wire ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_4;
  wire ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_5;
  wire ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_6;
  wire ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_7;
  wire ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_8;
  wire ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_9;
  wire ap_clk;
  wire ap_enable_reg_pp0_iter0;
  wire ap_enable_reg_pp0_iter1;
  wire ap_enable_reg_pp0_iter2;
  wire ap_enable_reg_pp0_iter3;
  wire ap_enable_reg_pp0_iter4;
  wire ap_enable_reg_pp0_iter5;
  wire ap_rst_n;
  wire ap_rst_n_inv;
  wire [15:0]fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg;
  wire [15:0]fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0;
  wire [15:0]fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1;
  wire [15:0]fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10;
  wire [15:0]fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11;
  wire [15:0]fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12;
  wire [15:0]fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13;
  wire [15:0]fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3;
  wire [15:0]fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4;
  wire [15:0]fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5;
  wire [15:0]fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7;
  wire \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[0]_srl3_n_0 ;
  wire \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[10]_srl3_n_0 ;
  wire \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[11]_srl3_n_0 ;
  wire \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[12]_srl3_n_0 ;
  wire \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[13]_srl3_n_0 ;
  wire \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[14]_srl3_n_0 ;
  wire \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[15]_srl3_n_0 ;
  wire \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[1]_srl3_n_0 ;
  wire \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[2]_srl3_n_0 ;
  wire \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[3]_srl3_n_0 ;
  wire \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[4]_srl3_n_0 ;
  wire \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[5]_srl3_n_0 ;
  wire \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[6]_srl3_n_0 ;
  wire \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[7]_srl3_n_0 ;
  wire \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[8]_srl3_n_0 ;
  wire \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[9]_srl3_n_0 ;
  wire [15:0]fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9;
  wire interrupt;
  wire [20:0]p_0_in;
  wire p_shl23_fu_398_p10;
  wire p_shl26_fu_381_p10;
  wire [19:3]p_shl_fu_432_p1;
  wire [4:0]s_axi_CTRL_ARADDR;
  wire s_axi_CTRL_ARREADY;
  wire s_axi_CTRL_ARVALID;
  wire [4:0]s_axi_CTRL_AWADDR;
  wire s_axi_CTRL_AWREADY;
  wire s_axi_CTRL_AWVALID;
  wire s_axi_CTRL_BREADY;
  wire s_axi_CTRL_BVALID;
  wire [15:0]\^s_axi_CTRL_RDATA ;
  wire s_axi_CTRL_RREADY;
  wire s_axi_CTRL_RVALID;
  wire [31:0]s_axi_CTRL_WDATA;
  wire s_axi_CTRL_WREADY;
  wire [3:0]s_axi_CTRL_WSTRB;
  wire s_axi_CTRL_WVALID;
  wire [16:0]tmp10_fu_333_p2;
  wire \tmp10_reg_547[11]_i_2_n_0 ;
  wire \tmp10_reg_547[11]_i_3_n_0 ;
  wire \tmp10_reg_547[11]_i_4_n_0 ;
  wire \tmp10_reg_547[11]_i_5_n_0 ;
  wire \tmp10_reg_547[15]_i_2_n_0 ;
  wire \tmp10_reg_547[15]_i_3_n_0 ;
  wire \tmp10_reg_547[15]_i_4_n_0 ;
  wire \tmp10_reg_547[15]_i_5_n_0 ;
  wire \tmp10_reg_547[15]_i_6_n_0 ;
  wire \tmp10_reg_547[3]_i_2_n_0 ;
  wire \tmp10_reg_547[3]_i_3_n_0 ;
  wire \tmp10_reg_547[3]_i_4_n_0 ;
  wire \tmp10_reg_547[3]_i_5_n_0 ;
  wire \tmp10_reg_547[7]_i_2_n_0 ;
  wire \tmp10_reg_547[7]_i_3_n_0 ;
  wire \tmp10_reg_547[7]_i_4_n_0 ;
  wire \tmp10_reg_547[7]_i_5_n_0 ;
  wire \tmp10_reg_547_reg[11]_i_1_n_0 ;
  wire \tmp10_reg_547_reg[11]_i_1_n_1 ;
  wire \tmp10_reg_547_reg[11]_i_1_n_2 ;
  wire \tmp10_reg_547_reg[11]_i_1_n_3 ;
  wire \tmp10_reg_547_reg[15]_i_1_n_0 ;
  wire \tmp10_reg_547_reg[15]_i_1_n_1 ;
  wire \tmp10_reg_547_reg[15]_i_1_n_2 ;
  wire \tmp10_reg_547_reg[15]_i_1_n_3 ;
  wire \tmp10_reg_547_reg[3]_i_1_n_0 ;
  wire \tmp10_reg_547_reg[3]_i_1_n_1 ;
  wire \tmp10_reg_547_reg[3]_i_1_n_2 ;
  wire \tmp10_reg_547_reg[3]_i_1_n_3 ;
  wire \tmp10_reg_547_reg[7]_i_1_n_0 ;
  wire \tmp10_reg_547_reg[7]_i_1_n_1 ;
  wire \tmp10_reg_547_reg[7]_i_1_n_2 ;
  wire \tmp10_reg_547_reg[7]_i_1_n_3 ;
  wire \tmp10_reg_547_reg_n_0_[0] ;
  wire \tmp10_reg_547_reg_n_0_[10] ;
  wire \tmp10_reg_547_reg_n_0_[11] ;
  wire \tmp10_reg_547_reg_n_0_[12] ;
  wire \tmp10_reg_547_reg_n_0_[13] ;
  wire \tmp10_reg_547_reg_n_0_[14] ;
  wire \tmp10_reg_547_reg_n_0_[15] ;
  wire \tmp10_reg_547_reg_n_0_[1] ;
  wire \tmp10_reg_547_reg_n_0_[2] ;
  wire \tmp10_reg_547_reg_n_0_[3] ;
  wire \tmp10_reg_547_reg_n_0_[4] ;
  wire \tmp10_reg_547_reg_n_0_[5] ;
  wire \tmp10_reg_547_reg_n_0_[6] ;
  wire \tmp10_reg_547_reg_n_0_[7] ;
  wire \tmp10_reg_547_reg_n_0_[8] ;
  wire \tmp10_reg_547_reg_n_0_[9] ;
  wire [16:0]tmp12_fu_339_p2;
  wire \tmp12_reg_553[11]_i_2_n_0 ;
  wire \tmp12_reg_553[11]_i_3_n_0 ;
  wire \tmp12_reg_553[11]_i_4_n_0 ;
  wire \tmp12_reg_553[11]_i_5_n_0 ;
  wire \tmp12_reg_553[15]_i_2_n_0 ;
  wire \tmp12_reg_553[15]_i_3_n_0 ;
  wire \tmp12_reg_553[15]_i_4_n_0 ;
  wire \tmp12_reg_553[15]_i_5_n_0 ;
  wire \tmp12_reg_553[15]_i_6_n_0 ;
  wire \tmp12_reg_553[3]_i_2_n_0 ;
  wire \tmp12_reg_553[3]_i_3_n_0 ;
  wire \tmp12_reg_553[3]_i_4_n_0 ;
  wire \tmp12_reg_553[3]_i_5_n_0 ;
  wire \tmp12_reg_553[7]_i_2_n_0 ;
  wire \tmp12_reg_553[7]_i_3_n_0 ;
  wire \tmp12_reg_553[7]_i_4_n_0 ;
  wire \tmp12_reg_553[7]_i_5_n_0 ;
  wire \tmp12_reg_553_reg[11]_i_1_n_0 ;
  wire \tmp12_reg_553_reg[11]_i_1_n_1 ;
  wire \tmp12_reg_553_reg[11]_i_1_n_2 ;
  wire \tmp12_reg_553_reg[11]_i_1_n_3 ;
  wire \tmp12_reg_553_reg[15]_i_1_n_0 ;
  wire \tmp12_reg_553_reg[15]_i_1_n_1 ;
  wire \tmp12_reg_553_reg[15]_i_1_n_2 ;
  wire \tmp12_reg_553_reg[15]_i_1_n_3 ;
  wire \tmp12_reg_553_reg[3]_i_1_n_0 ;
  wire \tmp12_reg_553_reg[3]_i_1_n_1 ;
  wire \tmp12_reg_553_reg[3]_i_1_n_2 ;
  wire \tmp12_reg_553_reg[3]_i_1_n_3 ;
  wire \tmp12_reg_553_reg[7]_i_1_n_0 ;
  wire \tmp12_reg_553_reg[7]_i_1_n_1 ;
  wire \tmp12_reg_553_reg[7]_i_1_n_2 ;
  wire \tmp12_reg_553_reg[7]_i_1_n_3 ;
  wire \tmp12_reg_553_reg_n_0_[0] ;
  wire \tmp12_reg_553_reg_n_0_[10] ;
  wire \tmp12_reg_553_reg_n_0_[11] ;
  wire \tmp12_reg_553_reg_n_0_[12] ;
  wire \tmp12_reg_553_reg_n_0_[13] ;
  wire \tmp12_reg_553_reg_n_0_[14] ;
  wire \tmp12_reg_553_reg_n_0_[15] ;
  wire \tmp12_reg_553_reg_n_0_[1] ;
  wire \tmp12_reg_553_reg_n_0_[2] ;
  wire \tmp12_reg_553_reg_n_0_[3] ;
  wire \tmp12_reg_553_reg_n_0_[4] ;
  wire \tmp12_reg_553_reg_n_0_[5] ;
  wire \tmp12_reg_553_reg_n_0_[6] ;
  wire \tmp12_reg_553_reg_n_0_[7] ;
  wire \tmp12_reg_553_reg_n_0_[8] ;
  wire \tmp12_reg_553_reg_n_0_[9] ;
  wire [16:0]tmp14_fu_345_p2;
  wire [16:0]tmp14_reg_559;
  wire [15:0]x;
  wire [3:0]\NLW_add_ln34_3_reg_565_reg[22]_i_1_CO_UNCONNECTED ;
  wire [3:1]\NLW_add_ln34_3_reg_565_reg[22]_i_1_O_UNCONNECTED ;
  wire [3:0]\NLW_tmp10_reg_547_reg[16]_i_1_CO_UNCONNECTED ;
  wire [3:1]\NLW_tmp10_reg_547_reg[16]_i_1_O_UNCONNECTED ;
  wire [3:0]\NLW_tmp12_reg_553_reg[16]_i_1_CO_UNCONNECTED ;
  wire [3:1]\NLW_tmp12_reg_553_reg[16]_i_1_O_UNCONNECTED ;

  assign s_axi_CTRL_BRESP[1] = \<const0> ;
  assign s_axi_CTRL_BRESP[0] = \<const0> ;
  assign s_axi_CTRL_RDATA[31] = \<const0> ;
  assign s_axi_CTRL_RDATA[30] = \<const0> ;
  assign s_axi_CTRL_RDATA[29] = \<const0> ;
  assign s_axi_CTRL_RDATA[28] = \<const0> ;
  assign s_axi_CTRL_RDATA[27] = \<const0> ;
  assign s_axi_CTRL_RDATA[26] = \<const0> ;
  assign s_axi_CTRL_RDATA[25] = \<const0> ;
  assign s_axi_CTRL_RDATA[24] = \<const0> ;
  assign s_axi_CTRL_RDATA[23] = \<const0> ;
  assign s_axi_CTRL_RDATA[22] = \<const0> ;
  assign s_axi_CTRL_RDATA[21] = \<const0> ;
  assign s_axi_CTRL_RDATA[20] = \<const0> ;
  assign s_axi_CTRL_RDATA[19] = \<const0> ;
  assign s_axi_CTRL_RDATA[18] = \<const0> ;
  assign s_axi_CTRL_RDATA[17] = \<const0> ;
  assign s_axi_CTRL_RDATA[16] = \<const0> ;
  assign s_axi_CTRL_RDATA[15:0] = \^s_axi_CTRL_RDATA [15:0];
  assign s_axi_CTRL_RRESP[1] = \<const0> ;
  assign s_axi_CTRL_RRESP[0] = \<const0> ;
  design_1_fir_filter_0_1_fir_filter_CTRL_s_axi CTRL_s_axi_U
       (.E(ap_enable_reg_pp0_iter4),
        .\FSM_onehot_rstate_reg[1]_0 (s_axi_CTRL_ARREADY),
        .\FSM_onehot_wstate_reg[1]_0 (s_axi_CTRL_AWREADY),
        .\FSM_onehot_wstate_reg[2]_0 (s_axi_CTRL_WREADY),
        .O13(tmp14_fu_345_p2),
        .Q(add_ln34_1_reg_585),
        .SR(ap_rst_n_inv),
        .ap_clk(ap_clk),
        .ap_enable_reg_pp0_iter0(ap_enable_reg_pp0_iter0),
        .ap_enable_reg_pp0_iter1(ap_enable_reg_pp0_iter1),
        .ap_enable_reg_pp0_iter2(ap_enable_reg_pp0_iter2),
        .ap_enable_reg_pp0_iter3(ap_enable_reg_pp0_iter3),
        .ap_enable_reg_pp0_iter5(ap_enable_reg_pp0_iter5),
        .ap_rst_n(ap_rst_n),
        .\int_x_reg[15]_0 (x),
        .\int_y_reg[15]_0 (add_ln34_4_reg_590),
        .interrupt(interrupt),
        .s_axi_CTRL_ARADDR(s_axi_CTRL_ARADDR),
        .s_axi_CTRL_ARVALID(s_axi_CTRL_ARVALID),
        .s_axi_CTRL_AWADDR(s_axi_CTRL_AWADDR[4:2]),
        .s_axi_CTRL_AWVALID(s_axi_CTRL_AWVALID),
        .s_axi_CTRL_BREADY(s_axi_CTRL_BREADY),
        .s_axi_CTRL_BVALID(s_axi_CTRL_BVALID),
        .s_axi_CTRL_RDATA(\^s_axi_CTRL_RDATA ),
        .s_axi_CTRL_RREADY(s_axi_CTRL_RREADY),
        .s_axi_CTRL_RVALID(s_axi_CTRL_RVALID),
        .s_axi_CTRL_WDATA(s_axi_CTRL_WDATA[15:0]),
        .s_axi_CTRL_WSTRB(s_axi_CTRL_WSTRB[1:0]),
        .s_axi_CTRL_WVALID(s_axi_CTRL_WVALID),
        .\tmp14_reg_559_reg[15] (fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5));
  GND GND
       (.G(\<const0> ));
  FDRE \add_ln34_1_reg_585_reg[0] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter4),
        .D(ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_25),
        .Q(add_ln34_1_reg_585[0]),
        .R(1'b0));
  FDRE \add_ln34_1_reg_585_reg[10] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter4),
        .D(ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_15),
        .Q(add_ln34_1_reg_585[10]),
        .R(1'b0));
  FDRE \add_ln34_1_reg_585_reg[11] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter4),
        .D(ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_14),
        .Q(add_ln34_1_reg_585[11]),
        .R(1'b0));
  FDRE \add_ln34_1_reg_585_reg[12] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter4),
        .D(ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_13),
        .Q(add_ln34_1_reg_585[12]),
        .R(1'b0));
  FDRE \add_ln34_1_reg_585_reg[13] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter4),
        .D(ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_12),
        .Q(add_ln34_1_reg_585[13]),
        .R(1'b0));
  FDRE \add_ln34_1_reg_585_reg[14] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter4),
        .D(ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_11),
        .Q(add_ln34_1_reg_585[14]),
        .R(1'b0));
  FDRE \add_ln34_1_reg_585_reg[15] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter4),
        .D(ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_10),
        .Q(add_ln34_1_reg_585[15]),
        .R(1'b0));
  FDRE \add_ln34_1_reg_585_reg[16] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter4),
        .D(ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_9),
        .Q(add_ln34_1_reg_585[16]),
        .R(1'b0));
  FDRE \add_ln34_1_reg_585_reg[17] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter4),
        .D(ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_8),
        .Q(add_ln34_1_reg_585[17]),
        .R(1'b0));
  FDRE \add_ln34_1_reg_585_reg[18] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter4),
        .D(ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_7),
        .Q(add_ln34_1_reg_585[18]),
        .R(1'b0));
  FDRE \add_ln34_1_reg_585_reg[19] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter4),
        .D(ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_6),
        .Q(add_ln34_1_reg_585[19]),
        .R(1'b0));
  FDRE \add_ln34_1_reg_585_reg[1] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter4),
        .D(ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_24),
        .Q(add_ln34_1_reg_585[1]),
        .R(1'b0));
  FDRE \add_ln34_1_reg_585_reg[20] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter4),
        .D(ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_5),
        .Q(add_ln34_1_reg_585[20]),
        .R(1'b0));
  FDRE \add_ln34_1_reg_585_reg[21] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter4),
        .D(ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_4),
        .Q(add_ln34_1_reg_585[21]),
        .R(1'b0));
  FDRE \add_ln34_1_reg_585_reg[22] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter4),
        .D(ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_3),
        .Q(add_ln34_1_reg_585[22]),
        .R(1'b0));
  FDRE \add_ln34_1_reg_585_reg[23] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter4),
        .D(ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_2),
        .Q(add_ln34_1_reg_585[23]),
        .R(1'b0));
  FDRE \add_ln34_1_reg_585_reg[24] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter4),
        .D(ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_1),
        .Q(add_ln34_1_reg_585[24]),
        .R(1'b0));
  FDRE \add_ln34_1_reg_585_reg[25] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter4),
        .D(ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_0),
        .Q(add_ln34_1_reg_585[25]),
        .R(1'b0));
  FDRE \add_ln34_1_reg_585_reg[2] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter4),
        .D(ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_23),
        .Q(add_ln34_1_reg_585[2]),
        .R(1'b0));
  FDRE \add_ln34_1_reg_585_reg[3] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter4),
        .D(ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_22),
        .Q(add_ln34_1_reg_585[3]),
        .R(1'b0));
  FDRE \add_ln34_1_reg_585_reg[4] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter4),
        .D(ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_21),
        .Q(add_ln34_1_reg_585[4]),
        .R(1'b0));
  FDRE \add_ln34_1_reg_585_reg[5] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter4),
        .D(ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_20),
        .Q(add_ln34_1_reg_585[5]),
        .R(1'b0));
  FDRE \add_ln34_1_reg_585_reg[6] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter4),
        .D(ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_19),
        .Q(add_ln34_1_reg_585[6]),
        .R(1'b0));
  FDRE \add_ln34_1_reg_585_reg[7] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter4),
        .D(ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_18),
        .Q(add_ln34_1_reg_585[7]),
        .R(1'b0));
  FDRE \add_ln34_1_reg_585_reg[8] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter4),
        .D(ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_17),
        .Q(add_ln34_1_reg_585[8]),
        .R(1'b0));
  FDRE \add_ln34_1_reg_585_reg[9] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter4),
        .D(ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_16),
        .Q(add_ln34_1_reg_585[9]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \add_ln34_3_reg_565[13]_i_10 
       (.I0(\tmp12_reg_553_reg_n_0_[8] ),
        .I1(\tmp12_reg_553_reg_n_0_[10] ),
        .I2(\tmp10_reg_547_reg_n_0_[9] ),
        .O(\add_ln34_3_reg_565[13]_i_10_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \add_ln34_3_reg_565[13]_i_11 
       (.I0(\tmp12_reg_553_reg_n_0_[7] ),
        .I1(\tmp12_reg_553_reg_n_0_[9] ),
        .I2(\tmp10_reg_547_reg_n_0_[8] ),
        .O(\add_ln34_3_reg_565[13]_i_11_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \add_ln34_3_reg_565[13]_i_12 
       (.I0(\tmp12_reg_553_reg_n_0_[6] ),
        .I1(\tmp12_reg_553_reg_n_0_[8] ),
        .I2(\tmp10_reg_547_reg_n_0_[7] ),
        .O(\add_ln34_3_reg_565[13]_i_12_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \add_ln34_3_reg_565[13]_i_13 
       (.I0(\tmp12_reg_553_reg_n_0_[5] ),
        .I1(\tmp12_reg_553_reg_n_0_[7] ),
        .I2(\tmp10_reg_547_reg_n_0_[6] ),
        .O(\add_ln34_3_reg_565[13]_i_13_n_0 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \add_ln34_3_reg_565[13]_i_2 
       (.I0(\tmp10_reg_547_reg_n_0_[8] ),
        .I1(\tmp12_reg_553_reg_n_0_[9] ),
        .I2(\tmp12_reg_553_reg_n_0_[7] ),
        .I3(\tmp10_reg_547_reg_n_0_[7] ),
        .I4(\add_ln34_3_reg_565[13]_i_10_n_0 ),
        .O(\add_ln34_3_reg_565[13]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \add_ln34_3_reg_565[13]_i_3 
       (.I0(\tmp10_reg_547_reg_n_0_[7] ),
        .I1(\tmp12_reg_553_reg_n_0_[8] ),
        .I2(\tmp12_reg_553_reg_n_0_[6] ),
        .I3(\tmp10_reg_547_reg_n_0_[6] ),
        .I4(\add_ln34_3_reg_565[13]_i_11_n_0 ),
        .O(\add_ln34_3_reg_565[13]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \add_ln34_3_reg_565[13]_i_4 
       (.I0(\tmp10_reg_547_reg_n_0_[6] ),
        .I1(\tmp12_reg_553_reg_n_0_[7] ),
        .I2(\tmp12_reg_553_reg_n_0_[5] ),
        .I3(\tmp10_reg_547_reg_n_0_[5] ),
        .I4(\add_ln34_3_reg_565[13]_i_12_n_0 ),
        .O(\add_ln34_3_reg_565[13]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \add_ln34_3_reg_565[13]_i_5 
       (.I0(\tmp10_reg_547_reg_n_0_[5] ),
        .I1(\tmp12_reg_553_reg_n_0_[6] ),
        .I2(\tmp12_reg_553_reg_n_0_[4] ),
        .I3(\tmp10_reg_547_reg_n_0_[4] ),
        .I4(\add_ln34_3_reg_565[13]_i_13_n_0 ),
        .O(\add_ln34_3_reg_565[13]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h6969699669969696)) 
    \add_ln34_3_reg_565[13]_i_6 
       (.I0(\add_ln34_3_reg_565[13]_i_2_n_0 ),
        .I1(\add_ln34_3_reg_565[17]_i_12_n_0 ),
        .I2(\tmp10_reg_547_reg_n_0_[8] ),
        .I3(\tmp12_reg_553_reg_n_0_[8] ),
        .I4(\tmp12_reg_553_reg_n_0_[10] ),
        .I5(\tmp10_reg_547_reg_n_0_[9] ),
        .O(\add_ln34_3_reg_565[13]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h6969699669969696)) 
    \add_ln34_3_reg_565[13]_i_7 
       (.I0(\add_ln34_3_reg_565[13]_i_3_n_0 ),
        .I1(\add_ln34_3_reg_565[13]_i_10_n_0 ),
        .I2(\tmp10_reg_547_reg_n_0_[7] ),
        .I3(\tmp12_reg_553_reg_n_0_[7] ),
        .I4(\tmp12_reg_553_reg_n_0_[9] ),
        .I5(\tmp10_reg_547_reg_n_0_[8] ),
        .O(\add_ln34_3_reg_565[13]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h6969699669969696)) 
    \add_ln34_3_reg_565[13]_i_8 
       (.I0(\add_ln34_3_reg_565[13]_i_4_n_0 ),
        .I1(\add_ln34_3_reg_565[13]_i_11_n_0 ),
        .I2(\tmp10_reg_547_reg_n_0_[6] ),
        .I3(\tmp12_reg_553_reg_n_0_[6] ),
        .I4(\tmp12_reg_553_reg_n_0_[8] ),
        .I5(\tmp10_reg_547_reg_n_0_[7] ),
        .O(\add_ln34_3_reg_565[13]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h6969699669969696)) 
    \add_ln34_3_reg_565[13]_i_9 
       (.I0(\add_ln34_3_reg_565[13]_i_5_n_0 ),
        .I1(\add_ln34_3_reg_565[13]_i_12_n_0 ),
        .I2(\tmp10_reg_547_reg_n_0_[5] ),
        .I3(\tmp12_reg_553_reg_n_0_[5] ),
        .I4(\tmp12_reg_553_reg_n_0_[7] ),
        .I5(\tmp10_reg_547_reg_n_0_[6] ),
        .O(\add_ln34_3_reg_565[13]_i_9_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \add_ln34_3_reg_565[17]_i_10 
       (.I0(\tmp12_reg_553_reg_n_0_[11] ),
        .I1(\tmp12_reg_553_reg_n_0_[13] ),
        .I2(\tmp10_reg_547_reg_n_0_[12] ),
        .O(\add_ln34_3_reg_565[17]_i_10_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \add_ln34_3_reg_565[17]_i_11 
       (.I0(\tmp12_reg_553_reg_n_0_[10] ),
        .I1(\tmp12_reg_553_reg_n_0_[12] ),
        .I2(\tmp10_reg_547_reg_n_0_[11] ),
        .O(\add_ln34_3_reg_565[17]_i_11_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \add_ln34_3_reg_565[17]_i_12 
       (.I0(\tmp12_reg_553_reg_n_0_[9] ),
        .I1(\tmp12_reg_553_reg_n_0_[11] ),
        .I2(\tmp10_reg_547_reg_n_0_[10] ),
        .O(\add_ln34_3_reg_565[17]_i_12_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \add_ln34_3_reg_565[17]_i_13 
       (.I0(\tmp12_reg_553_reg_n_0_[12] ),
        .I1(\tmp12_reg_553_reg_n_0_[14] ),
        .I2(\tmp10_reg_547_reg_n_0_[13] ),
        .O(\add_ln34_3_reg_565[17]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hE800FFE8FFE8E800)) 
    \add_ln34_3_reg_565[17]_i_2 
       (.I0(\tmp10_reg_547_reg_n_0_[12] ),
        .I1(\tmp12_reg_553_reg_n_0_[13] ),
        .I2(\tmp12_reg_553_reg_n_0_[11] ),
        .I3(\tmp10_reg_547_reg_n_0_[11] ),
        .I4(\tmp12_reg_553_reg_n_0_[12] ),
        .I5(\add_ln34_3_reg_565[21]_i_11_n_0 ),
        .O(\add_ln34_3_reg_565[17]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \add_ln34_3_reg_565[17]_i_3 
       (.I0(\tmp10_reg_547_reg_n_0_[11] ),
        .I1(\tmp12_reg_553_reg_n_0_[12] ),
        .I2(\tmp12_reg_553_reg_n_0_[10] ),
        .I3(\tmp10_reg_547_reg_n_0_[10] ),
        .I4(\add_ln34_3_reg_565[17]_i_10_n_0 ),
        .O(\add_ln34_3_reg_565[17]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \add_ln34_3_reg_565[17]_i_4 
       (.I0(\tmp10_reg_547_reg_n_0_[10] ),
        .I1(\tmp12_reg_553_reg_n_0_[11] ),
        .I2(\tmp12_reg_553_reg_n_0_[9] ),
        .I3(\tmp10_reg_547_reg_n_0_[9] ),
        .I4(\add_ln34_3_reg_565[17]_i_11_n_0 ),
        .O(\add_ln34_3_reg_565[17]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \add_ln34_3_reg_565[17]_i_5 
       (.I0(\tmp10_reg_547_reg_n_0_[9] ),
        .I1(\tmp12_reg_553_reg_n_0_[10] ),
        .I2(\tmp12_reg_553_reg_n_0_[8] ),
        .I3(\tmp10_reg_547_reg_n_0_[8] ),
        .I4(\add_ln34_3_reg_565[17]_i_12_n_0 ),
        .O(\add_ln34_3_reg_565[17]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h6969699669969696)) 
    \add_ln34_3_reg_565[17]_i_6 
       (.I0(\add_ln34_3_reg_565[17]_i_2_n_0 ),
        .I1(\add_ln34_3_reg_565[21]_i_12_n_0 ),
        .I2(\tmp10_reg_547_reg_n_0_[12] ),
        .I3(\tmp10_reg_547_reg_n_0_[13] ),
        .I4(\tmp12_reg_553_reg_n_0_[12] ),
        .I5(\tmp12_reg_553_reg_n_0_[14] ),
        .O(\add_ln34_3_reg_565[17]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h6969699669969696)) 
    \add_ln34_3_reg_565[17]_i_7 
       (.I0(\add_ln34_3_reg_565[17]_i_3_n_0 ),
        .I1(\add_ln34_3_reg_565[17]_i_13_n_0 ),
        .I2(\tmp10_reg_547_reg_n_0_[11] ),
        .I3(\tmp12_reg_553_reg_n_0_[11] ),
        .I4(\tmp12_reg_553_reg_n_0_[13] ),
        .I5(\tmp10_reg_547_reg_n_0_[12] ),
        .O(\add_ln34_3_reg_565[17]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h6969699669969696)) 
    \add_ln34_3_reg_565[17]_i_8 
       (.I0(\add_ln34_3_reg_565[17]_i_4_n_0 ),
        .I1(\add_ln34_3_reg_565[17]_i_10_n_0 ),
        .I2(\tmp10_reg_547_reg_n_0_[10] ),
        .I3(\tmp12_reg_553_reg_n_0_[10] ),
        .I4(\tmp12_reg_553_reg_n_0_[12] ),
        .I5(\tmp10_reg_547_reg_n_0_[11] ),
        .O(\add_ln34_3_reg_565[17]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h6969699669969696)) 
    \add_ln34_3_reg_565[17]_i_9 
       (.I0(\add_ln34_3_reg_565[17]_i_5_n_0 ),
        .I1(\add_ln34_3_reg_565[17]_i_11_n_0 ),
        .I2(\tmp10_reg_547_reg_n_0_[9] ),
        .I3(\tmp12_reg_553_reg_n_0_[9] ),
        .I4(\tmp12_reg_553_reg_n_0_[11] ),
        .I5(\tmp10_reg_547_reg_n_0_[10] ),
        .O(\add_ln34_3_reg_565[17]_i_9_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \add_ln34_3_reg_565[21]_i_10 
       (.I0(\tmp10_reg_547_reg_n_0_[15] ),
        .I1(p_shl23_fu_398_p10),
        .O(\add_ln34_3_reg_565[21]_i_10_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \add_ln34_3_reg_565[21]_i_11 
       (.I0(\tmp10_reg_547_reg_n_0_[13] ),
        .I1(\tmp12_reg_553_reg_n_0_[14] ),
        .O(\add_ln34_3_reg_565[21]_i_11_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \add_ln34_3_reg_565[21]_i_12 
       (.I0(\tmp12_reg_553_reg_n_0_[13] ),
        .I1(\tmp12_reg_553_reg_n_0_[15] ),
        .I2(\tmp10_reg_547_reg_n_0_[14] ),
        .O(\add_ln34_3_reg_565[21]_i_12_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \add_ln34_3_reg_565[21]_i_13 
       (.I0(\tmp12_reg_553_reg_n_0_[14] ),
        .I1(\tmp10_reg_547_reg_n_0_[13] ),
        .O(\add_ln34_3_reg_565[21]_i_13_n_0 ));
  LUT3 #(
    .INIT(8'h69)) 
    \add_ln34_3_reg_565[21]_i_14 
       (.I0(\tmp10_reg_547_reg_n_0_[14] ),
        .I1(p_shl26_fu_381_p10),
        .I2(\tmp12_reg_553_reg_n_0_[15] ),
        .O(\add_ln34_3_reg_565[21]_i_14_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \add_ln34_3_reg_565[21]_i_15 
       (.I0(\tmp12_reg_553_reg_n_0_[13] ),
        .I1(\tmp12_reg_553_reg_n_0_[15] ),
        .I2(\tmp10_reg_547_reg_n_0_[14] ),
        .O(\add_ln34_3_reg_565[21]_i_15_n_0 ));
  LUT5 #(
    .INIT(32'hD400FFD4)) 
    \add_ln34_3_reg_565[21]_i_2 
       (.I0(p_shl26_fu_381_p10),
        .I1(\tmp10_reg_547_reg_n_0_[14] ),
        .I2(\tmp12_reg_553_reg_n_0_[15] ),
        .I3(\tmp10_reg_547_reg_n_0_[15] ),
        .I4(p_shl23_fu_398_p10),
        .O(\add_ln34_3_reg_565[21]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h80EAEA80EA8080EA)) 
    \add_ln34_3_reg_565[21]_i_3 
       (.I0(\add_ln34_3_reg_565[21]_i_10_n_0 ),
        .I1(\tmp12_reg_553_reg_n_0_[14] ),
        .I2(\tmp10_reg_547_reg_n_0_[13] ),
        .I3(\tmp10_reg_547_reg_n_0_[14] ),
        .I4(p_shl26_fu_381_p10),
        .I5(\tmp12_reg_553_reg_n_0_[15] ),
        .O(\add_ln34_3_reg_565[21]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hE800FFE8FFE8E800)) 
    \add_ln34_3_reg_565[21]_i_4 
       (.I0(\tmp10_reg_547_reg_n_0_[14] ),
        .I1(\tmp12_reg_553_reg_n_0_[15] ),
        .I2(\tmp12_reg_553_reg_n_0_[13] ),
        .I3(\add_ln34_3_reg_565[21]_i_11_n_0 ),
        .I4(p_shl23_fu_398_p10),
        .I5(\tmp10_reg_547_reg_n_0_[15] ),
        .O(\add_ln34_3_reg_565[21]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \add_ln34_3_reg_565[21]_i_5 
       (.I0(\tmp12_reg_553_reg_n_0_[14] ),
        .I1(\tmp12_reg_553_reg_n_0_[12] ),
        .I2(\tmp10_reg_547_reg_n_0_[13] ),
        .I3(\tmp10_reg_547_reg_n_0_[12] ),
        .I4(\add_ln34_3_reg_565[21]_i_12_n_0 ),
        .O(\add_ln34_3_reg_565[21]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hD444222B)) 
    \add_ln34_3_reg_565[21]_i_6 
       (.I0(p_shl23_fu_398_p10),
        .I1(\tmp10_reg_547_reg_n_0_[15] ),
        .I2(\tmp12_reg_553_reg_n_0_[15] ),
        .I3(\tmp10_reg_547_reg_n_0_[14] ),
        .I4(p_shl26_fu_381_p10),
        .O(\add_ln34_3_reg_565[21]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h9EC7389E389E6138)) 
    \add_ln34_3_reg_565[21]_i_7 
       (.I0(\add_ln34_3_reg_565[21]_i_13_n_0 ),
        .I1(p_shl23_fu_398_p10),
        .I2(\tmp10_reg_547_reg_n_0_[15] ),
        .I3(p_shl26_fu_381_p10),
        .I4(\tmp10_reg_547_reg_n_0_[14] ),
        .I5(\tmp12_reg_553_reg_n_0_[15] ),
        .O(\add_ln34_3_reg_565[21]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h6999966669996999)) 
    \add_ln34_3_reg_565[21]_i_8 
       (.I0(\add_ln34_3_reg_565[21]_i_4_n_0 ),
        .I1(\add_ln34_3_reg_565[21]_i_14_n_0 ),
        .I2(\tmp10_reg_547_reg_n_0_[13] ),
        .I3(\tmp12_reg_553_reg_n_0_[14] ),
        .I4(\tmp10_reg_547_reg_n_0_[15] ),
        .I5(p_shl23_fu_398_p10),
        .O(\add_ln34_3_reg_565[21]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \add_ln34_3_reg_565[21]_i_9 
       (.I0(\add_ln34_3_reg_565[21]_i_5_n_0 ),
        .I1(\tmp10_reg_547_reg_n_0_[15] ),
        .I2(p_shl23_fu_398_p10),
        .I3(\tmp12_reg_553_reg_n_0_[14] ),
        .I4(\tmp10_reg_547_reg_n_0_[13] ),
        .I5(\add_ln34_3_reg_565[21]_i_15_n_0 ),
        .O(\add_ln34_3_reg_565[21]_i_9_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \add_ln34_3_reg_565[5]_i_2 
       (.I0(\tmp12_reg_553_reg_n_0_[1] ),
        .I1(\tmp12_reg_553_reg_n_0_[3] ),
        .I2(\tmp10_reg_547_reg_n_0_[2] ),
        .O(\add_ln34_3_reg_565[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h9669699669966996)) 
    \add_ln34_3_reg_565[5]_i_3 
       (.I0(\tmp10_reg_547_reg_n_0_[2] ),
        .I1(\tmp12_reg_553_reg_n_0_[3] ),
        .I2(\tmp12_reg_553_reg_n_0_[1] ),
        .I3(\tmp10_reg_547_reg_n_0_[0] ),
        .I4(\tmp12_reg_553_reg_n_0_[2] ),
        .I5(\tmp10_reg_547_reg_n_0_[1] ),
        .O(\add_ln34_3_reg_565[5]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \add_ln34_3_reg_565[5]_i_4 
       (.I0(\tmp12_reg_553_reg_n_0_[2] ),
        .I1(\tmp10_reg_547_reg_n_0_[1] ),
        .I2(\tmp12_reg_553_reg_n_0_[0] ),
        .O(\add_ln34_3_reg_565[5]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \add_ln34_3_reg_565[5]_i_5 
       (.I0(\tmp10_reg_547_reg_n_0_[0] ),
        .I1(\tmp12_reg_553_reg_n_0_[1] ),
        .O(\add_ln34_3_reg_565[5]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \add_ln34_3_reg_565[9]_i_10 
       (.I0(\tmp12_reg_553_reg_n_0_[4] ),
        .I1(\tmp12_reg_553_reg_n_0_[6] ),
        .I2(\tmp10_reg_547_reg_n_0_[5] ),
        .O(\add_ln34_3_reg_565[9]_i_10_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \add_ln34_3_reg_565[9]_i_11 
       (.I0(\tmp12_reg_553_reg_n_0_[3] ),
        .I1(\tmp12_reg_553_reg_n_0_[5] ),
        .I2(\tmp10_reg_547_reg_n_0_[4] ),
        .O(\add_ln34_3_reg_565[9]_i_11_n_0 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \add_ln34_3_reg_565[9]_i_2 
       (.I0(\tmp10_reg_547_reg_n_0_[4] ),
        .I1(\tmp12_reg_553_reg_n_0_[5] ),
        .I2(\tmp12_reg_553_reg_n_0_[3] ),
        .I3(\tmp10_reg_547_reg_n_0_[3] ),
        .I4(\add_ln34_3_reg_565[9]_i_10_n_0 ),
        .O(\add_ln34_3_reg_565[9]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    \add_ln34_3_reg_565[9]_i_3 
       (.I0(\tmp10_reg_547_reg_n_0_[3] ),
        .I1(\tmp12_reg_553_reg_n_0_[4] ),
        .I2(\tmp12_reg_553_reg_n_0_[2] ),
        .I3(\tmp10_reg_547_reg_n_0_[2] ),
        .I4(\add_ln34_3_reg_565[9]_i_11_n_0 ),
        .O(\add_ln34_3_reg_565[9]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hC08C8CC0)) 
    \add_ln34_3_reg_565[9]_i_4 
       (.I0(\tmp10_reg_547_reg_n_0_[0] ),
        .I1(\tmp10_reg_547_reg_n_0_[1] ),
        .I2(\tmp12_reg_553_reg_n_0_[2] ),
        .I3(\tmp12_reg_553_reg_n_0_[4] ),
        .I4(\tmp10_reg_547_reg_n_0_[3] ),
        .O(\add_ln34_3_reg_565[9]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hBC4343BC)) 
    \add_ln34_3_reg_565[9]_i_5 
       (.I0(\tmp10_reg_547_reg_n_0_[0] ),
        .I1(\tmp10_reg_547_reg_n_0_[1] ),
        .I2(\tmp12_reg_553_reg_n_0_[2] ),
        .I3(\tmp12_reg_553_reg_n_0_[4] ),
        .I4(\tmp10_reg_547_reg_n_0_[3] ),
        .O(\add_ln34_3_reg_565[9]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h6969699669969696)) 
    \add_ln34_3_reg_565[9]_i_6 
       (.I0(\add_ln34_3_reg_565[9]_i_2_n_0 ),
        .I1(\add_ln34_3_reg_565[13]_i_13_n_0 ),
        .I2(\tmp10_reg_547_reg_n_0_[4] ),
        .I3(\tmp12_reg_553_reg_n_0_[4] ),
        .I4(\tmp12_reg_553_reg_n_0_[6] ),
        .I5(\tmp10_reg_547_reg_n_0_[5] ),
        .O(\add_ln34_3_reg_565[9]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h6969699669969696)) 
    \add_ln34_3_reg_565[9]_i_7 
       (.I0(\add_ln34_3_reg_565[9]_i_3_n_0 ),
        .I1(\add_ln34_3_reg_565[9]_i_10_n_0 ),
        .I2(\tmp10_reg_547_reg_n_0_[3] ),
        .I3(\tmp12_reg_553_reg_n_0_[3] ),
        .I4(\tmp12_reg_553_reg_n_0_[5] ),
        .I5(\tmp10_reg_547_reg_n_0_[4] ),
        .O(\add_ln34_3_reg_565[9]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h6969699669969696)) 
    \add_ln34_3_reg_565[9]_i_8 
       (.I0(\add_ln34_3_reg_565[9]_i_4_n_0 ),
        .I1(\add_ln34_3_reg_565[9]_i_11_n_0 ),
        .I2(\tmp10_reg_547_reg_n_0_[2] ),
        .I3(\tmp12_reg_553_reg_n_0_[2] ),
        .I4(\tmp12_reg_553_reg_n_0_[4] ),
        .I5(\tmp10_reg_547_reg_n_0_[3] ),
        .O(\add_ln34_3_reg_565[9]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'h566A)) 
    \add_ln34_3_reg_565[9]_i_9 
       (.I0(\add_ln34_3_reg_565[9]_i_5_n_0 ),
        .I1(\tmp10_reg_547_reg_n_0_[2] ),
        .I2(\tmp12_reg_553_reg_n_0_[3] ),
        .I3(\tmp12_reg_553_reg_n_0_[1] ),
        .O(\add_ln34_3_reg_565[9]_i_9_n_0 ));
  FDRE \add_ln34_3_reg_565_pp0_iter2_reg_reg[10] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\add_ln34_3_reg_565_reg_n_0_[10] ),
        .Q(add_ln34_3_reg_565_pp0_iter2_reg_reg[8]),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_pp0_iter2_reg_reg[11] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\add_ln34_3_reg_565_reg_n_0_[11] ),
        .Q(add_ln34_3_reg_565_pp0_iter2_reg_reg[9]),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_pp0_iter2_reg_reg[12] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\add_ln34_3_reg_565_reg_n_0_[12] ),
        .Q(add_ln34_3_reg_565_pp0_iter2_reg_reg[10]),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_pp0_iter2_reg_reg[13] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\add_ln34_3_reg_565_reg_n_0_[13] ),
        .Q(add_ln34_3_reg_565_pp0_iter2_reg_reg[11]),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_pp0_iter2_reg_reg[14] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\add_ln34_3_reg_565_reg_n_0_[14] ),
        .Q(add_ln34_3_reg_565_pp0_iter2_reg_reg[12]),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_pp0_iter2_reg_reg[15] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\add_ln34_3_reg_565_reg_n_0_[15] ),
        .Q(add_ln34_3_reg_565_pp0_iter2_reg_reg[13]),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_pp0_iter2_reg_reg[16] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\add_ln34_3_reg_565_reg_n_0_[16] ),
        .Q(add_ln34_3_reg_565_pp0_iter2_reg_reg[14]),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_pp0_iter2_reg_reg[17] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\add_ln34_3_reg_565_reg_n_0_[17] ),
        .Q(add_ln34_3_reg_565_pp0_iter2_reg_reg[15]),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_pp0_iter2_reg_reg[18] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\add_ln34_3_reg_565_reg_n_0_[18] ),
        .Q(add_ln34_3_reg_565_pp0_iter2_reg_reg[16]),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_pp0_iter2_reg_reg[19] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\add_ln34_3_reg_565_reg_n_0_[19] ),
        .Q(add_ln34_3_reg_565_pp0_iter2_reg_reg[17]),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_pp0_iter2_reg_reg[20] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\add_ln34_3_reg_565_reg_n_0_[20] ),
        .Q(add_ln34_3_reg_565_pp0_iter2_reg_reg[18]),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_pp0_iter2_reg_reg[21] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\add_ln34_3_reg_565_reg_n_0_[21] ),
        .Q(add_ln34_3_reg_565_pp0_iter2_reg_reg[19]),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_pp0_iter2_reg_reg[22] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\add_ln34_3_reg_565_reg_n_0_[22] ),
        .Q(add_ln34_3_reg_565_pp0_iter2_reg_reg[20]),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_pp0_iter2_reg_reg[2] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\add_ln34_3_reg_565_reg_n_0_[2] ),
        .Q(add_ln34_3_reg_565_pp0_iter2_reg_reg[0]),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_pp0_iter2_reg_reg[3] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\add_ln34_3_reg_565_reg_n_0_[3] ),
        .Q(add_ln34_3_reg_565_pp0_iter2_reg_reg[1]),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_pp0_iter2_reg_reg[4] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\add_ln34_3_reg_565_reg_n_0_[4] ),
        .Q(add_ln34_3_reg_565_pp0_iter2_reg_reg[2]),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_pp0_iter2_reg_reg[5] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\add_ln34_3_reg_565_reg_n_0_[5] ),
        .Q(add_ln34_3_reg_565_pp0_iter2_reg_reg[3]),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_pp0_iter2_reg_reg[6] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\add_ln34_3_reg_565_reg_n_0_[6] ),
        .Q(add_ln34_3_reg_565_pp0_iter2_reg_reg[4]),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_pp0_iter2_reg_reg[7] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\add_ln34_3_reg_565_reg_n_0_[7] ),
        .Q(add_ln34_3_reg_565_pp0_iter2_reg_reg[5]),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_pp0_iter2_reg_reg[8] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\add_ln34_3_reg_565_reg_n_0_[8] ),
        .Q(add_ln34_3_reg_565_pp0_iter2_reg_reg[6]),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_pp0_iter2_reg_reg[9] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\add_ln34_3_reg_565_reg_n_0_[9] ),
        .Q(add_ln34_3_reg_565_pp0_iter2_reg_reg[7]),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_pp0_iter3_reg_reg[10] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_3_reg_565_pp0_iter2_reg_reg[8]),
        .Q(add_ln34_3_reg_565_pp0_iter3_reg_reg[8]),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_pp0_iter3_reg_reg[11] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_3_reg_565_pp0_iter2_reg_reg[9]),
        .Q(add_ln34_3_reg_565_pp0_iter3_reg_reg[9]),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_pp0_iter3_reg_reg[12] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_3_reg_565_pp0_iter2_reg_reg[10]),
        .Q(add_ln34_3_reg_565_pp0_iter3_reg_reg[10]),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_pp0_iter3_reg_reg[13] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_3_reg_565_pp0_iter2_reg_reg[11]),
        .Q(add_ln34_3_reg_565_pp0_iter3_reg_reg[11]),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_pp0_iter3_reg_reg[14] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_3_reg_565_pp0_iter2_reg_reg[12]),
        .Q(add_ln34_3_reg_565_pp0_iter3_reg_reg[12]),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_pp0_iter3_reg_reg[15] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_3_reg_565_pp0_iter2_reg_reg[13]),
        .Q(add_ln34_3_reg_565_pp0_iter3_reg_reg[13]),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_pp0_iter3_reg_reg[16] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_3_reg_565_pp0_iter2_reg_reg[14]),
        .Q(add_ln34_3_reg_565_pp0_iter3_reg_reg[14]),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_pp0_iter3_reg_reg[17] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_3_reg_565_pp0_iter2_reg_reg[15]),
        .Q(add_ln34_3_reg_565_pp0_iter3_reg_reg[15]),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_pp0_iter3_reg_reg[18] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_3_reg_565_pp0_iter2_reg_reg[16]),
        .Q(add_ln34_3_reg_565_pp0_iter3_reg_reg[16]),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_pp0_iter3_reg_reg[19] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_3_reg_565_pp0_iter2_reg_reg[17]),
        .Q(add_ln34_3_reg_565_pp0_iter3_reg_reg[17]),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_pp0_iter3_reg_reg[20] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_3_reg_565_pp0_iter2_reg_reg[18]),
        .Q(add_ln34_3_reg_565_pp0_iter3_reg_reg[18]),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_pp0_iter3_reg_reg[21] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_3_reg_565_pp0_iter2_reg_reg[19]),
        .Q(add_ln34_3_reg_565_pp0_iter3_reg_reg[19]),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_pp0_iter3_reg_reg[22] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_3_reg_565_pp0_iter2_reg_reg[20]),
        .Q(add_ln34_3_reg_565_pp0_iter3_reg_reg[20]),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_pp0_iter3_reg_reg[2] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_3_reg_565_pp0_iter2_reg_reg[0]),
        .Q(add_ln34_3_reg_565_pp0_iter3_reg_reg[0]),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_pp0_iter3_reg_reg[3] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_3_reg_565_pp0_iter2_reg_reg[1]),
        .Q(add_ln34_3_reg_565_pp0_iter3_reg_reg[1]),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_pp0_iter3_reg_reg[4] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_3_reg_565_pp0_iter2_reg_reg[2]),
        .Q(add_ln34_3_reg_565_pp0_iter3_reg_reg[2]),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_pp0_iter3_reg_reg[5] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_3_reg_565_pp0_iter2_reg_reg[3]),
        .Q(add_ln34_3_reg_565_pp0_iter3_reg_reg[3]),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_pp0_iter3_reg_reg[6] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_3_reg_565_pp0_iter2_reg_reg[4]),
        .Q(add_ln34_3_reg_565_pp0_iter3_reg_reg[4]),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_pp0_iter3_reg_reg[7] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_3_reg_565_pp0_iter2_reg_reg[5]),
        .Q(add_ln34_3_reg_565_pp0_iter3_reg_reg[5]),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_pp0_iter3_reg_reg[8] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_3_reg_565_pp0_iter2_reg_reg[6]),
        .Q(add_ln34_3_reg_565_pp0_iter3_reg_reg[6]),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_pp0_iter3_reg_reg[9] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_3_reg_565_pp0_iter2_reg_reg[7]),
        .Q(add_ln34_3_reg_565_pp0_iter3_reg_reg[7]),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_reg[10] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(p_0_in[8]),
        .Q(\add_ln34_3_reg_565_reg_n_0_[10] ),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_reg[11] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(p_0_in[9]),
        .Q(\add_ln34_3_reg_565_reg_n_0_[11] ),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_reg[12] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(p_0_in[10]),
        .Q(\add_ln34_3_reg_565_reg_n_0_[12] ),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_reg[13] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(p_0_in[11]),
        .Q(\add_ln34_3_reg_565_reg_n_0_[13] ),
        .R(1'b0));
  CARRY4 \add_ln34_3_reg_565_reg[13]_i_1 
       (.CI(\add_ln34_3_reg_565_reg[9]_i_1_n_0 ),
        .CO({\add_ln34_3_reg_565_reg[13]_i_1_n_0 ,\add_ln34_3_reg_565_reg[13]_i_1_n_1 ,\add_ln34_3_reg_565_reg[13]_i_1_n_2 ,\add_ln34_3_reg_565_reg[13]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\add_ln34_3_reg_565[13]_i_2_n_0 ,\add_ln34_3_reg_565[13]_i_3_n_0 ,\add_ln34_3_reg_565[13]_i_4_n_0 ,\add_ln34_3_reg_565[13]_i_5_n_0 }),
        .O(p_0_in[11:8]),
        .S({\add_ln34_3_reg_565[13]_i_6_n_0 ,\add_ln34_3_reg_565[13]_i_7_n_0 ,\add_ln34_3_reg_565[13]_i_8_n_0 ,\add_ln34_3_reg_565[13]_i_9_n_0 }));
  FDRE \add_ln34_3_reg_565_reg[14] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(p_0_in[12]),
        .Q(\add_ln34_3_reg_565_reg_n_0_[14] ),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_reg[15] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(p_0_in[13]),
        .Q(\add_ln34_3_reg_565_reg_n_0_[15] ),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_reg[16] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(p_0_in[14]),
        .Q(\add_ln34_3_reg_565_reg_n_0_[16] ),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_reg[17] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(p_0_in[15]),
        .Q(\add_ln34_3_reg_565_reg_n_0_[17] ),
        .R(1'b0));
  CARRY4 \add_ln34_3_reg_565_reg[17]_i_1 
       (.CI(\add_ln34_3_reg_565_reg[13]_i_1_n_0 ),
        .CO({\add_ln34_3_reg_565_reg[17]_i_1_n_0 ,\add_ln34_3_reg_565_reg[17]_i_1_n_1 ,\add_ln34_3_reg_565_reg[17]_i_1_n_2 ,\add_ln34_3_reg_565_reg[17]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\add_ln34_3_reg_565[17]_i_2_n_0 ,\add_ln34_3_reg_565[17]_i_3_n_0 ,\add_ln34_3_reg_565[17]_i_4_n_0 ,\add_ln34_3_reg_565[17]_i_5_n_0 }),
        .O(p_0_in[15:12]),
        .S({\add_ln34_3_reg_565[17]_i_6_n_0 ,\add_ln34_3_reg_565[17]_i_7_n_0 ,\add_ln34_3_reg_565[17]_i_8_n_0 ,\add_ln34_3_reg_565[17]_i_9_n_0 }));
  FDRE \add_ln34_3_reg_565_reg[18] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(p_0_in[16]),
        .Q(\add_ln34_3_reg_565_reg_n_0_[18] ),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_reg[19] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(p_0_in[17]),
        .Q(\add_ln34_3_reg_565_reg_n_0_[19] ),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_reg[20] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(p_0_in[18]),
        .Q(\add_ln34_3_reg_565_reg_n_0_[20] ),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_reg[21] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(p_0_in[19]),
        .Q(\add_ln34_3_reg_565_reg_n_0_[21] ),
        .R(1'b0));
  CARRY4 \add_ln34_3_reg_565_reg[21]_i_1 
       (.CI(\add_ln34_3_reg_565_reg[17]_i_1_n_0 ),
        .CO({\add_ln34_3_reg_565_reg[21]_i_1_n_0 ,\add_ln34_3_reg_565_reg[21]_i_1_n_1 ,\add_ln34_3_reg_565_reg[21]_i_1_n_2 ,\add_ln34_3_reg_565_reg[21]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\add_ln34_3_reg_565[21]_i_2_n_0 ,\add_ln34_3_reg_565[21]_i_3_n_0 ,\add_ln34_3_reg_565[21]_i_4_n_0 ,\add_ln34_3_reg_565[21]_i_5_n_0 }),
        .O(p_0_in[19:16]),
        .S({\add_ln34_3_reg_565[21]_i_6_n_0 ,\add_ln34_3_reg_565[21]_i_7_n_0 ,\add_ln34_3_reg_565[21]_i_8_n_0 ,\add_ln34_3_reg_565[21]_i_9_n_0 }));
  FDRE \add_ln34_3_reg_565_reg[22] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(p_0_in[20]),
        .Q(\add_ln34_3_reg_565_reg_n_0_[22] ),
        .R(1'b0));
  CARRY4 \add_ln34_3_reg_565_reg[22]_i_1 
       (.CI(\add_ln34_3_reg_565_reg[21]_i_1_n_0 ),
        .CO(\NLW_add_ln34_3_reg_565_reg[22]_i_1_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_add_ln34_3_reg_565_reg[22]_i_1_O_UNCONNECTED [3:1],p_0_in[20]}),
        .S({1'b0,1'b0,1'b0,1'b1}));
  FDRE \add_ln34_3_reg_565_reg[2] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(p_0_in[0]),
        .Q(\add_ln34_3_reg_565_reg_n_0_[2] ),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_reg[3] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(p_0_in[1]),
        .Q(\add_ln34_3_reg_565_reg_n_0_[3] ),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_reg[4] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(p_0_in[2]),
        .Q(\add_ln34_3_reg_565_reg_n_0_[4] ),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_reg[5] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(p_0_in[3]),
        .Q(\add_ln34_3_reg_565_reg_n_0_[5] ),
        .R(1'b0));
  CARRY4 \add_ln34_3_reg_565_reg[5]_i_1 
       (.CI(1'b0),
        .CO({\add_ln34_3_reg_565_reg[5]_i_1_n_0 ,\add_ln34_3_reg_565_reg[5]_i_1_n_1 ,\add_ln34_3_reg_565_reg[5]_i_1_n_2 ,\add_ln34_3_reg_565_reg[5]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\add_ln34_3_reg_565[5]_i_2_n_0 ,\tmp12_reg_553_reg_n_0_[0] ,\tmp10_reg_547_reg_n_0_[0] ,1'b0}),
        .O(p_0_in[3:0]),
        .S({\add_ln34_3_reg_565[5]_i_3_n_0 ,\add_ln34_3_reg_565[5]_i_4_n_0 ,\add_ln34_3_reg_565[5]_i_5_n_0 ,\tmp12_reg_553_reg_n_0_[0] }));
  FDRE \add_ln34_3_reg_565_reg[6] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(p_0_in[4]),
        .Q(\add_ln34_3_reg_565_reg_n_0_[6] ),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_reg[7] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(p_0_in[5]),
        .Q(\add_ln34_3_reg_565_reg_n_0_[7] ),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_reg[8] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(p_0_in[6]),
        .Q(\add_ln34_3_reg_565_reg_n_0_[8] ),
        .R(1'b0));
  FDRE \add_ln34_3_reg_565_reg[9] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(p_0_in[7]),
        .Q(\add_ln34_3_reg_565_reg_n_0_[9] ),
        .R(1'b0));
  CARRY4 \add_ln34_3_reg_565_reg[9]_i_1 
       (.CI(\add_ln34_3_reg_565_reg[5]_i_1_n_0 ),
        .CO({\add_ln34_3_reg_565_reg[9]_i_1_n_0 ,\add_ln34_3_reg_565_reg[9]_i_1_n_1 ,\add_ln34_3_reg_565_reg[9]_i_1_n_2 ,\add_ln34_3_reg_565_reg[9]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\add_ln34_3_reg_565[9]_i_2_n_0 ,\add_ln34_3_reg_565[9]_i_3_n_0 ,\add_ln34_3_reg_565[9]_i_4_n_0 ,\add_ln34_3_reg_565[9]_i_5_n_0 }),
        .O(p_0_in[7:4]),
        .S({\add_ln34_3_reg_565[9]_i_6_n_0 ,\add_ln34_3_reg_565[9]_i_7_n_0 ,\add_ln34_3_reg_565[9]_i_8_n_0 ,\add_ln34_3_reg_565[9]_i_9_n_0 }));
  FDRE \add_ln34_4_reg_590_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_54),
        .Q(add_ln34_4_reg_590[0]),
        .R(1'b0));
  FDRE \add_ln34_4_reg_590_reg[10] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_4_fu_463_p2[10]),
        .Q(add_ln34_4_reg_590[10]),
        .R(1'b0));
  FDRE \add_ln34_4_reg_590_reg[11] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_4_fu_463_p2[11]),
        .Q(add_ln34_4_reg_590[11]),
        .R(1'b0));
  FDRE \add_ln34_4_reg_590_reg[12] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_4_fu_463_p2[12]),
        .Q(add_ln34_4_reg_590[12]),
        .R(1'b0));
  FDRE \add_ln34_4_reg_590_reg[13] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_4_fu_463_p2[13]),
        .Q(add_ln34_4_reg_590[13]),
        .R(1'b0));
  FDRE \add_ln34_4_reg_590_reg[14] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_4_fu_463_p2[14]),
        .Q(add_ln34_4_reg_590[14]),
        .R(1'b0));
  FDRE \add_ln34_4_reg_590_reg[15] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_4_fu_463_p2[15]),
        .Q(add_ln34_4_reg_590[15]),
        .R(1'b0));
  FDRE \add_ln34_4_reg_590_reg[16] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_4_fu_463_p2[16]),
        .Q(add_ln34_4_reg_590[16]),
        .R(1'b0));
  FDRE \add_ln34_4_reg_590_reg[17] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_4_fu_463_p2[17]),
        .Q(add_ln34_4_reg_590[17]),
        .R(1'b0));
  FDRE \add_ln34_4_reg_590_reg[18] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_4_fu_463_p2[18]),
        .Q(add_ln34_4_reg_590[18]),
        .R(1'b0));
  FDRE \add_ln34_4_reg_590_reg[19] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_4_fu_463_p2[19]),
        .Q(add_ln34_4_reg_590[19]),
        .R(1'b0));
  FDRE \add_ln34_4_reg_590_reg[1] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_53),
        .Q(add_ln34_4_reg_590[1]),
        .R(1'b0));
  FDRE \add_ln34_4_reg_590_reg[20] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_4_fu_463_p2[20]),
        .Q(add_ln34_4_reg_590[20]),
        .R(1'b0));
  FDRE \add_ln34_4_reg_590_reg[21] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_4_fu_463_p2[21]),
        .Q(add_ln34_4_reg_590[21]),
        .R(1'b0));
  FDRE \add_ln34_4_reg_590_reg[22] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_4_fu_463_p2[22]),
        .Q(add_ln34_4_reg_590[22]),
        .R(1'b0));
  FDRE \add_ln34_4_reg_590_reg[23] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_4_fu_463_p2[23]),
        .Q(add_ln34_4_reg_590[23]),
        .R(1'b0));
  FDRE \add_ln34_4_reg_590_reg[24] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_4_fu_463_p2[24]),
        .Q(add_ln34_4_reg_590[24]),
        .R(1'b0));
  FDRE \add_ln34_4_reg_590_reg[2] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_4_fu_463_p2[2]),
        .Q(add_ln34_4_reg_590[2]),
        .R(1'b0));
  FDRE \add_ln34_4_reg_590_reg[3] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_4_fu_463_p2[3]),
        .Q(add_ln34_4_reg_590[3]),
        .R(1'b0));
  FDRE \add_ln34_4_reg_590_reg[4] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_4_fu_463_p2[4]),
        .Q(add_ln34_4_reg_590[4]),
        .R(1'b0));
  FDRE \add_ln34_4_reg_590_reg[5] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_4_fu_463_p2[5]),
        .Q(add_ln34_4_reg_590[5]),
        .R(1'b0));
  FDRE \add_ln34_4_reg_590_reg[6] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_4_fu_463_p2[6]),
        .Q(add_ln34_4_reg_590[6]),
        .R(1'b0));
  FDRE \add_ln34_4_reg_590_reg[7] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_4_fu_463_p2[7]),
        .Q(add_ln34_4_reg_590[7]),
        .R(1'b0));
  FDRE \add_ln34_4_reg_590_reg[8] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_4_fu_463_p2[8]),
        .Q(add_ln34_4_reg_590[8]),
        .R(1'b0));
  FDRE \add_ln34_4_reg_590_reg[9] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(add_ln34_4_fu_463_p2[9]),
        .Q(add_ln34_4_reg_590[9]),
        .R(1'b0));
  design_1_fir_filter_0_1_fir_filter_am_addmul_16s_16s_7ns_25_4_1 am_addmul_16s_16s_7ns_25_4_1_U2
       (.PCOUT({am_addmul_16s_16s_7ns_25_4_1_U2_n_0,am_addmul_16s_16s_7ns_25_4_1_U2_n_1,am_addmul_16s_16s_7ns_25_4_1_U2_n_2,am_addmul_16s_16s_7ns_25_4_1_U2_n_3,am_addmul_16s_16s_7ns_25_4_1_U2_n_4,am_addmul_16s_16s_7ns_25_4_1_U2_n_5,am_addmul_16s_16s_7ns_25_4_1_U2_n_6,am_addmul_16s_16s_7ns_25_4_1_U2_n_7,am_addmul_16s_16s_7ns_25_4_1_U2_n_8,am_addmul_16s_16s_7ns_25_4_1_U2_n_9,am_addmul_16s_16s_7ns_25_4_1_U2_n_10,am_addmul_16s_16s_7ns_25_4_1_U2_n_11,am_addmul_16s_16s_7ns_25_4_1_U2_n_12,am_addmul_16s_16s_7ns_25_4_1_U2_n_13,am_addmul_16s_16s_7ns_25_4_1_U2_n_14,am_addmul_16s_16s_7ns_25_4_1_U2_n_15,am_addmul_16s_16s_7ns_25_4_1_U2_n_16,am_addmul_16s_16s_7ns_25_4_1_U2_n_17,am_addmul_16s_16s_7ns_25_4_1_U2_n_18,am_addmul_16s_16s_7ns_25_4_1_U2_n_19,am_addmul_16s_16s_7ns_25_4_1_U2_n_20,am_addmul_16s_16s_7ns_25_4_1_U2_n_21,am_addmul_16s_16s_7ns_25_4_1_U2_n_22,am_addmul_16s_16s_7ns_25_4_1_U2_n_23,am_addmul_16s_16s_7ns_25_4_1_U2_n_24,am_addmul_16s_16s_7ns_25_4_1_U2_n_25,am_addmul_16s_16s_7ns_25_4_1_U2_n_26,am_addmul_16s_16s_7ns_25_4_1_U2_n_27,am_addmul_16s_16s_7ns_25_4_1_U2_n_28,am_addmul_16s_16s_7ns_25_4_1_U2_n_29,am_addmul_16s_16s_7ns_25_4_1_U2_n_30,am_addmul_16s_16s_7ns_25_4_1_U2_n_31,am_addmul_16s_16s_7ns_25_4_1_U2_n_32,am_addmul_16s_16s_7ns_25_4_1_U2_n_33,am_addmul_16s_16s_7ns_25_4_1_U2_n_34,am_addmul_16s_16s_7ns_25_4_1_U2_n_35,am_addmul_16s_16s_7ns_25_4_1_U2_n_36,am_addmul_16s_16s_7ns_25_4_1_U2_n_37,am_addmul_16s_16s_7ns_25_4_1_U2_n_38,am_addmul_16s_16s_7ns_25_4_1_U2_n_39,am_addmul_16s_16s_7ns_25_4_1_U2_n_40,am_addmul_16s_16s_7ns_25_4_1_U2_n_41,am_addmul_16s_16s_7ns_25_4_1_U2_n_42,am_addmul_16s_16s_7ns_25_4_1_U2_n_43,am_addmul_16s_16s_7ns_25_4_1_U2_n_44,am_addmul_16s_16s_7ns_25_4_1_U2_n_45,am_addmul_16s_16s_7ns_25_4_1_U2_n_46,am_addmul_16s_16s_7ns_25_4_1_U2_n_47}),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0),
        .ap_clk(ap_clk),
        .ap_enable_reg_pp0_iter0(ap_enable_reg_pp0_iter0),
        .p_reg_reg(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11));
  design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_21s_25_4_1 ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1
       (.ACOUT({ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_0,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_1,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_2,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_3,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_4,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_5,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_6,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_7,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_8,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_9,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_10,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_11,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_12,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_13,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_14,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_15,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_16,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_17,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_18,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_19,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_20,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_21,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_22,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_23,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_24,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_25,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_26,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_27,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_28,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_29}),
        .P({ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_0,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_1,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_2,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_3,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_4,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_5,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_6,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_7,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_8,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_9,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_10,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_11,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_12,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_13,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_14,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_15,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_16,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_17,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_18,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_19,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_20,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_21,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_22,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_23,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_24}),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9),
        .ap_clk(ap_clk),
        .ap_enable_reg_pp0_iter0(ap_enable_reg_pp0_iter0),
        .p_shl_fu_432_p1(p_shl_fu_432_p1));
  design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_25s_25_4_1 ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4
       (.ACOUT({ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_0,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_1,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_2,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_3,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_4,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_5,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_6,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_7,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_8,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_9,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_10,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_11,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_12,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_13,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_14,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_15,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_16,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_17,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_18,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_19,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_20,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_21,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_22,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_23,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_24,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_25,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_26,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_27,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_28,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_29}),
        .D({add_ln34_4_fu_463_p2,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_53,ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_54}),
        .PCOUT({am_addmul_16s_16s_7ns_25_4_1_U2_n_0,am_addmul_16s_16s_7ns_25_4_1_U2_n_1,am_addmul_16s_16s_7ns_25_4_1_U2_n_2,am_addmul_16s_16s_7ns_25_4_1_U2_n_3,am_addmul_16s_16s_7ns_25_4_1_U2_n_4,am_addmul_16s_16s_7ns_25_4_1_U2_n_5,am_addmul_16s_16s_7ns_25_4_1_U2_n_6,am_addmul_16s_16s_7ns_25_4_1_U2_n_7,am_addmul_16s_16s_7ns_25_4_1_U2_n_8,am_addmul_16s_16s_7ns_25_4_1_U2_n_9,am_addmul_16s_16s_7ns_25_4_1_U2_n_10,am_addmul_16s_16s_7ns_25_4_1_U2_n_11,am_addmul_16s_16s_7ns_25_4_1_U2_n_12,am_addmul_16s_16s_7ns_25_4_1_U2_n_13,am_addmul_16s_16s_7ns_25_4_1_U2_n_14,am_addmul_16s_16s_7ns_25_4_1_U2_n_15,am_addmul_16s_16s_7ns_25_4_1_U2_n_16,am_addmul_16s_16s_7ns_25_4_1_U2_n_17,am_addmul_16s_16s_7ns_25_4_1_U2_n_18,am_addmul_16s_16s_7ns_25_4_1_U2_n_19,am_addmul_16s_16s_7ns_25_4_1_U2_n_20,am_addmul_16s_16s_7ns_25_4_1_U2_n_21,am_addmul_16s_16s_7ns_25_4_1_U2_n_22,am_addmul_16s_16s_7ns_25_4_1_U2_n_23,am_addmul_16s_16s_7ns_25_4_1_U2_n_24,am_addmul_16s_16s_7ns_25_4_1_U2_n_25,am_addmul_16s_16s_7ns_25_4_1_U2_n_26,am_addmul_16s_16s_7ns_25_4_1_U2_n_27,am_addmul_16s_16s_7ns_25_4_1_U2_n_28,am_addmul_16s_16s_7ns_25_4_1_U2_n_29,am_addmul_16s_16s_7ns_25_4_1_U2_n_30,am_addmul_16s_16s_7ns_25_4_1_U2_n_31,am_addmul_16s_16s_7ns_25_4_1_U2_n_32,am_addmul_16s_16s_7ns_25_4_1_U2_n_33,am_addmul_16s_16s_7ns_25_4_1_U2_n_34,am_addmul_16s_16s_7ns_25_4_1_U2_n_35,am_addmul_16s_16s_7ns_25_4_1_U2_n_36,am_addmul_16s_16s_7ns_25_4_1_U2_n_37,am_addmul_16s_16s_7ns_25_4_1_U2_n_38,am_addmul_16s_16s_7ns_25_4_1_U2_n_39,am_addmul_16s_16s_7ns_25_4_1_U2_n_40,am_addmul_16s_16s_7ns_25_4_1_U2_n_41,am_addmul_16s_16s_7ns_25_4_1_U2_n_42,am_addmul_16s_16s_7ns_25_4_1_U2_n_43,am_addmul_16s_16s_7ns_25_4_1_U2_n_44,am_addmul_16s_16s_7ns_25_4_1_U2_n_45,am_addmul_16s_16s_7ns_25_4_1_U2_n_46,am_addmul_16s_16s_7ns_25_4_1_U2_n_47}),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13),
        .\add_ln34_4_reg_590_reg[24] (add_ln34_3_reg_565_pp0_iter3_reg_reg),
        .ap_clk(ap_clk),
        .ap_enable_reg_pp0_iter0(ap_enable_reg_pp0_iter0),
        .p_reg_reg(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11));
  design_1_fir_filter_0_1_fir_filter_ama_addmuladd_17s_17s_8ns_25s_26_4_1 ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3
       (.D({ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_0,ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_1,ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_2,ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_3,ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_4,ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_5,ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_6,ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_7,ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_8,ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_9,ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_10,ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_11,ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_12,ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_13,ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_14,ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_15,ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_16,ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_17,ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_18,ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_19,ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_20,ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_21,ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_22,ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_23,ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_24,ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_25}),
        .P({ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_0,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_1,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_2,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_3,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_4,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_5,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_6,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_7,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_8,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_9,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_10,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_11,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_12,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_13,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_14,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_15,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_16,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_17,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_18,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_19,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_20,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_21,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_22,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_23,ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_24}),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3),
        .ap_clk(ap_clk),
        .p_reg_reg(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg),
        .p_reg_reg_0(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12),
        .p_reg_reg_1(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9));
  FDRE #(
    .INIT(1'b0)) 
    ap_enable_reg_pp0_iter1_reg
       (.C(ap_clk),
        .CE(1'b1),
        .D(ap_enable_reg_pp0_iter0),
        .Q(ap_enable_reg_pp0_iter1),
        .R(ap_rst_n_inv));
  FDRE #(
    .INIT(1'b0)) 
    ap_enable_reg_pp0_iter2_reg
       (.C(ap_clk),
        .CE(1'b1),
        .D(ap_enable_reg_pp0_iter1),
        .Q(ap_enable_reg_pp0_iter2),
        .R(ap_rst_n_inv));
  FDRE #(
    .INIT(1'b0)) 
    ap_enable_reg_pp0_iter3_reg
       (.C(ap_clk),
        .CE(1'b1),
        .D(ap_enable_reg_pp0_iter2),
        .Q(ap_enable_reg_pp0_iter3),
        .R(ap_rst_n_inv));
  FDRE #(
    .INIT(1'b0)) 
    ap_enable_reg_pp0_iter4_reg
       (.C(ap_clk),
        .CE(1'b1),
        .D(ap_enable_reg_pp0_iter3),
        .Q(ap_enable_reg_pp0_iter4),
        .R(ap_rst_n_inv));
  FDRE #(
    .INIT(1'b0)) 
    ap_enable_reg_pp0_iter5_reg
       (.C(ap_clk),
        .CE(1'b1),
        .D(ap_enable_reg_pp0_iter4),
        .Q(ap_enable_reg_pp0_iter5),
        .R(ap_rst_n_inv));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0_reg[0] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9[0]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0_reg[10] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9[10]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0_reg[11] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9[11]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0_reg[12] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9[12]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0_reg[13] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9[13]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0_reg[14] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9[14]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0_reg[15] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9[15]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0_reg[1] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9[1]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0_reg[2] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9[2]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0_reg[3] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9[3]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0_reg[4] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9[4]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0_reg[5] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9[5]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0_reg[6] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9[6]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0_reg[7] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9[7]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0_reg[8] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9[8]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0_reg[9] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9[9]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0[9]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10_reg[0] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13[0]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10_reg[10] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13[10]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10_reg[11] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13[11]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10_reg[12] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13[12]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10_reg[13] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13[13]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10_reg[14] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13[14]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10_reg[15] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13[15]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10_reg[1] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13[1]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10_reg[2] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13[2]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10_reg[3] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13[3]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10_reg[4] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13[4]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10_reg[5] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13[5]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10_reg[6] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13[6]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10_reg[7] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13[7]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10_reg[8] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13[8]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10_reg[9] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13[9]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[9]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11_reg[0] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[0]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11_reg[10] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[10]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11_reg[11] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[11]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11_reg[12] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[12]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11_reg[13] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[13]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11_reg[14] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[14]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11_reg[15] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[15]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11_reg[1] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[1]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11_reg[2] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[2]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11_reg[3] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[3]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11_reg[4] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[4]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11_reg[5] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[5]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11_reg[6] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[6]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11_reg[7] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[7]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11_reg[8] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[8]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11_reg[9] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[9]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[9]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12_reg[0] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3[0]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12_reg[10] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3[10]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12_reg[11] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3[11]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12_reg[12] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3[12]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12_reg[13] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3[13]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12_reg[14] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3[14]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12_reg[15] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3[15]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12_reg[1] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3[1]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12_reg[2] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3[2]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12_reg[3] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3[3]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12_reg[4] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3[4]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12_reg[5] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3[5]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12_reg[6] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3[6]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12_reg[7] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3[7]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12_reg[8] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3[8]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12_reg[9] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3[9]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12[9]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13_reg[0] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4[0]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13_reg[10] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4[10]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13_reg[11] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4[11]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13_reg[12] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4[12]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13_reg[13] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4[13]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13_reg[14] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4[14]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13_reg[15] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4[15]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13_reg[1] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4[1]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13_reg[2] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4[2]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13_reg[3] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4[3]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13_reg[4] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4[4]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13_reg[5] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4[5]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13_reg[6] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4[6]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13_reg[7] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4[7]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13_reg[8] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4[8]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13_reg[9] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4[9]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13[9]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1_reg[0] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[0]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1_reg[10] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[10]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1_reg[11] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[11]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1_reg[12] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[12]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1_reg[13] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[13]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1_reg[14] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[14]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1_reg[15] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[15]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1_reg[1] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[1]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1_reg[2] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[2]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1_reg[3] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[3]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1_reg[4] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[4]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1_reg[5] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[5]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1_reg[6] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[6]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1_reg[7] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[7]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1_reg[8] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[8]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1_reg[9] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[9]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[9]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3_reg[0] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg[0]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3_reg[10] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg[10]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3_reg[11] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg[11]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3_reg[12] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg[12]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3_reg[13] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg[13]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3_reg[14] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg[14]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3_reg[15] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg[15]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3_reg[1] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg[1]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3_reg[2] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg[2]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3_reg[3] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg[3]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3_reg[4] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg[4]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3_reg[5] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg[5]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3_reg[6] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg[6]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3_reg[7] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg[7]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3_reg[8] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg[8]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3_reg[9] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg[9]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3[9]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4_reg[0] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0[0]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4_reg[10] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0[10]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4_reg[11] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0[11]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4_reg[12] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0[12]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4_reg[13] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0[13]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4_reg[14] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0[14]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4_reg[15] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0[15]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4_reg[1] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0[1]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4_reg[2] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0[2]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4_reg[3] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0[3]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4_reg[4] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0[4]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4_reg[5] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0[5]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4_reg[6] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0[6]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4_reg[7] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0[7]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4_reg[8] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0[8]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4_reg[9] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0[9]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4[9]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5_reg[0] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[0]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5_reg[10] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[10]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5_reg[11] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[11]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5_reg[12] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[12]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5_reg[13] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[13]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5_reg[14] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[14]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5_reg[15] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[15]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5_reg[1] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[1]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5_reg[2] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[2]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5_reg[3] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[3]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5_reg[4] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[4]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5_reg[5] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[5]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5_reg[6] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[6]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5_reg[7] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[7]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5_reg[8] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[8]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5_reg[9] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[9]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5[9]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7_reg[0] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(x[0]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7_reg[10] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(x[10]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7_reg[11] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(x[11]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7_reg[12] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(x[12]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7_reg[13] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(x[13]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7_reg[14] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(x[14]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7_reg[15] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(x[15]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7_reg[1] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(x[1]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7_reg[2] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(x[2]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7_reg[3] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(x[3]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7_reg[4] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(x[4]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7_reg[5] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(x[5]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7_reg[6] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(x[6]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7_reg[7] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(x[7]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7_reg[8] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(x[8]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7_reg[9] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(x[9]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[9]),
        .R(1'b0));
  (* srl_bus_name = "inst/\\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg " *) 
  (* srl_name = "inst/\\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[0]_srl3 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[0]_srl3 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ap_enable_reg_pp0_iter0),
        .CLK(ap_clk),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[0]),
        .Q(\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[0]_srl3_n_0 ));
  (* srl_bus_name = "inst/\\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg " *) 
  (* srl_name = "inst/\\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[10]_srl3 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[10]_srl3 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ap_enable_reg_pp0_iter0),
        .CLK(ap_clk),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[10]),
        .Q(\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[10]_srl3_n_0 ));
  (* srl_bus_name = "inst/\\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg " *) 
  (* srl_name = "inst/\\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[11]_srl3 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[11]_srl3 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ap_enable_reg_pp0_iter0),
        .CLK(ap_clk),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[11]),
        .Q(\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[11]_srl3_n_0 ));
  (* srl_bus_name = "inst/\\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg " *) 
  (* srl_name = "inst/\\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[12]_srl3 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[12]_srl3 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ap_enable_reg_pp0_iter0),
        .CLK(ap_clk),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[12]),
        .Q(\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[12]_srl3_n_0 ));
  (* srl_bus_name = "inst/\\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg " *) 
  (* srl_name = "inst/\\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[13]_srl3 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[13]_srl3 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ap_enable_reg_pp0_iter0),
        .CLK(ap_clk),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[13]),
        .Q(\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[13]_srl3_n_0 ));
  (* srl_bus_name = "inst/\\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg " *) 
  (* srl_name = "inst/\\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[14]_srl3 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[14]_srl3 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ap_enable_reg_pp0_iter0),
        .CLK(ap_clk),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[14]),
        .Q(\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[14]_srl3_n_0 ));
  (* srl_bus_name = "inst/\\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg " *) 
  (* srl_name = "inst/\\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[15]_srl3 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[15]_srl3 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ap_enable_reg_pp0_iter0),
        .CLK(ap_clk),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[15]),
        .Q(\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[15]_srl3_n_0 ));
  (* srl_bus_name = "inst/\\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg " *) 
  (* srl_name = "inst/\\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[1]_srl3 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[1]_srl3 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ap_enable_reg_pp0_iter0),
        .CLK(ap_clk),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[1]),
        .Q(\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[1]_srl3_n_0 ));
  (* srl_bus_name = "inst/\\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg " *) 
  (* srl_name = "inst/\\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[2]_srl3 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[2]_srl3 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ap_enable_reg_pp0_iter0),
        .CLK(ap_clk),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[2]),
        .Q(\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[2]_srl3_n_0 ));
  (* srl_bus_name = "inst/\\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg " *) 
  (* srl_name = "inst/\\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[3]_srl3 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[3]_srl3 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ap_enable_reg_pp0_iter0),
        .CLK(ap_clk),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[3]),
        .Q(\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[3]_srl3_n_0 ));
  (* srl_bus_name = "inst/\\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg " *) 
  (* srl_name = "inst/\\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[4]_srl3 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[4]_srl3 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ap_enable_reg_pp0_iter0),
        .CLK(ap_clk),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[4]),
        .Q(\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[4]_srl3_n_0 ));
  (* srl_bus_name = "inst/\\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg " *) 
  (* srl_name = "inst/\\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[5]_srl3 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[5]_srl3 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ap_enable_reg_pp0_iter0),
        .CLK(ap_clk),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[5]),
        .Q(\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[5]_srl3_n_0 ));
  (* srl_bus_name = "inst/\\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg " *) 
  (* srl_name = "inst/\\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[6]_srl3 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[6]_srl3 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ap_enable_reg_pp0_iter0),
        .CLK(ap_clk),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[6]),
        .Q(\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[6]_srl3_n_0 ));
  (* srl_bus_name = "inst/\\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg " *) 
  (* srl_name = "inst/\\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[7]_srl3 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[7]_srl3 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ap_enable_reg_pp0_iter0),
        .CLK(ap_clk),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[7]),
        .Q(\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[7]_srl3_n_0 ));
  (* srl_bus_name = "inst/\\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg " *) 
  (* srl_name = "inst/\\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[8]_srl3 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[8]_srl3 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ap_enable_reg_pp0_iter0),
        .CLK(ap_clk),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[8]),
        .Q(\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[8]_srl3_n_0 ));
  (* srl_bus_name = "inst/\\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg " *) 
  (* srl_name = "inst/\\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[9]_srl3 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[9]_srl3 
       (.A0(1'b0),
        .A1(1'b1),
        .A2(1'b0),
        .A3(1'b0),
        .CE(ap_enable_reg_pp0_iter0),
        .CLK(ap_clk),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[9]),
        .Q(\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[9]_srl3_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9_reg[0] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12[0]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9_reg[10] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12[10]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9_reg[11] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12[11]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9_reg[12] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12[12]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9_reg[13] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12[13]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9_reg[14] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12[14]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9_reg[15] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12[15]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9_reg[1] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12[1]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9_reg[2] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12[2]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9_reg[3] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12[3]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9_reg[4] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12[4]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9_reg[5] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12[5]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9_reg[6] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12[6]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9_reg[7] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12[7]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9_reg[8] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12[8]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9_reg[9] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12[9]),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9[9]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_reg[0] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[0]_srl3_n_0 ),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_reg[10] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[10]_srl3_n_0 ),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_reg[11] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[11]_srl3_n_0 ),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_reg[12] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[12]_srl3_n_0 ),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_reg[13] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[13]_srl3_n_0 ),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_reg[14] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[14]_srl3_n_0 ),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_reg[15] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[15]_srl3_n_0 ),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_reg[1] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[1]_srl3_n_0 ),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_reg[2] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[2]_srl3_n_0 ),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_reg[3] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[3]_srl3_n_0 ),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_reg[4] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[4]_srl3_n_0 ),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_reg[5] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[5]_srl3_n_0 ),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_reg[6] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[6]_srl3_n_0 ),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_reg[7] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[7]_srl3_n_0 ),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_reg[8] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[8]_srl3_n_0 ),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_reg[9] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter0),
        .D(\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[9]_srl3_n_0 ),
        .Q(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg[9]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp10_reg_547[11]_i_2 
       (.I0(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[11]),
        .I1(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[11]),
        .O(\tmp10_reg_547[11]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp10_reg_547[11]_i_3 
       (.I0(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[10]),
        .I1(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[10]),
        .O(\tmp10_reg_547[11]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp10_reg_547[11]_i_4 
       (.I0(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[9]),
        .I1(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[9]),
        .O(\tmp10_reg_547[11]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp10_reg_547[11]_i_5 
       (.I0(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[8]),
        .I1(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[8]),
        .O(\tmp10_reg_547[11]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \tmp10_reg_547[15]_i_2 
       (.I0(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[15]),
        .O(\tmp10_reg_547[15]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp10_reg_547[15]_i_3 
       (.I0(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[15]),
        .I1(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[15]),
        .O(\tmp10_reg_547[15]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp10_reg_547[15]_i_4 
       (.I0(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[14]),
        .I1(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[14]),
        .O(\tmp10_reg_547[15]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp10_reg_547[15]_i_5 
       (.I0(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[13]),
        .I1(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[13]),
        .O(\tmp10_reg_547[15]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp10_reg_547[15]_i_6 
       (.I0(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[12]),
        .I1(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[12]),
        .O(\tmp10_reg_547[15]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp10_reg_547[3]_i_2 
       (.I0(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[3]),
        .I1(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[3]),
        .O(\tmp10_reg_547[3]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp10_reg_547[3]_i_3 
       (.I0(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[2]),
        .I1(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[2]),
        .O(\tmp10_reg_547[3]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp10_reg_547[3]_i_4 
       (.I0(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[1]),
        .I1(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[1]),
        .O(\tmp10_reg_547[3]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp10_reg_547[3]_i_5 
       (.I0(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[0]),
        .I1(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[0]),
        .O(\tmp10_reg_547[3]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp10_reg_547[7]_i_2 
       (.I0(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[7]),
        .I1(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[7]),
        .O(\tmp10_reg_547[7]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp10_reg_547[7]_i_3 
       (.I0(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[6]),
        .I1(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[6]),
        .O(\tmp10_reg_547[7]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp10_reg_547[7]_i_4 
       (.I0(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[5]),
        .I1(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[5]),
        .O(\tmp10_reg_547[7]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp10_reg_547[7]_i_5 
       (.I0(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[4]),
        .I1(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10[4]),
        .O(\tmp10_reg_547[7]_i_5_n_0 ));
  FDRE \tmp10_reg_547_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp10_fu_333_p2[0]),
        .Q(\tmp10_reg_547_reg_n_0_[0] ),
        .R(1'b0));
  FDRE \tmp10_reg_547_reg[10] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp10_fu_333_p2[10]),
        .Q(\tmp10_reg_547_reg_n_0_[10] ),
        .R(1'b0));
  FDRE \tmp10_reg_547_reg[11] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp10_fu_333_p2[11]),
        .Q(\tmp10_reg_547_reg_n_0_[11] ),
        .R(1'b0));
  CARRY4 \tmp10_reg_547_reg[11]_i_1 
       (.CI(\tmp10_reg_547_reg[7]_i_1_n_0 ),
        .CO({\tmp10_reg_547_reg[11]_i_1_n_0 ,\tmp10_reg_547_reg[11]_i_1_n_1 ,\tmp10_reg_547_reg[11]_i_1_n_2 ,\tmp10_reg_547_reg[11]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[11:8]),
        .O(tmp10_fu_333_p2[11:8]),
        .S({\tmp10_reg_547[11]_i_2_n_0 ,\tmp10_reg_547[11]_i_3_n_0 ,\tmp10_reg_547[11]_i_4_n_0 ,\tmp10_reg_547[11]_i_5_n_0 }));
  FDRE \tmp10_reg_547_reg[12] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp10_fu_333_p2[12]),
        .Q(\tmp10_reg_547_reg_n_0_[12] ),
        .R(1'b0));
  FDRE \tmp10_reg_547_reg[13] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp10_fu_333_p2[13]),
        .Q(\tmp10_reg_547_reg_n_0_[13] ),
        .R(1'b0));
  FDRE \tmp10_reg_547_reg[14] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp10_fu_333_p2[14]),
        .Q(\tmp10_reg_547_reg_n_0_[14] ),
        .R(1'b0));
  FDRE \tmp10_reg_547_reg[15] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp10_fu_333_p2[15]),
        .Q(\tmp10_reg_547_reg_n_0_[15] ),
        .R(1'b0));
  CARRY4 \tmp10_reg_547_reg[15]_i_1 
       (.CI(\tmp10_reg_547_reg[11]_i_1_n_0 ),
        .CO({\tmp10_reg_547_reg[15]_i_1_n_0 ,\tmp10_reg_547_reg[15]_i_1_n_1 ,\tmp10_reg_547_reg[15]_i_1_n_2 ,\tmp10_reg_547_reg[15]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\tmp10_reg_547[15]_i_2_n_0 ,fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[14:12]}),
        .O(tmp10_fu_333_p2[15:12]),
        .S({\tmp10_reg_547[15]_i_3_n_0 ,\tmp10_reg_547[15]_i_4_n_0 ,\tmp10_reg_547[15]_i_5_n_0 ,\tmp10_reg_547[15]_i_6_n_0 }));
  FDRE \tmp10_reg_547_reg[16] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp10_fu_333_p2[16]),
        .Q(p_shl26_fu_381_p10),
        .R(1'b0));
  CARRY4 \tmp10_reg_547_reg[16]_i_1 
       (.CI(\tmp10_reg_547_reg[15]_i_1_n_0 ),
        .CO(\NLW_tmp10_reg_547_reg[16]_i_1_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_tmp10_reg_547_reg[16]_i_1_O_UNCONNECTED [3:1],tmp10_fu_333_p2[16]}),
        .S({1'b0,1'b0,1'b0,1'b1}));
  FDRE \tmp10_reg_547_reg[1] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp10_fu_333_p2[1]),
        .Q(\tmp10_reg_547_reg_n_0_[1] ),
        .R(1'b0));
  FDRE \tmp10_reg_547_reg[2] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp10_fu_333_p2[2]),
        .Q(\tmp10_reg_547_reg_n_0_[2] ),
        .R(1'b0));
  FDRE \tmp10_reg_547_reg[3] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp10_fu_333_p2[3]),
        .Q(\tmp10_reg_547_reg_n_0_[3] ),
        .R(1'b0));
  CARRY4 \tmp10_reg_547_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\tmp10_reg_547_reg[3]_i_1_n_0 ,\tmp10_reg_547_reg[3]_i_1_n_1 ,\tmp10_reg_547_reg[3]_i_1_n_2 ,\tmp10_reg_547_reg[3]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[3:0]),
        .O(tmp10_fu_333_p2[3:0]),
        .S({\tmp10_reg_547[3]_i_2_n_0 ,\tmp10_reg_547[3]_i_3_n_0 ,\tmp10_reg_547[3]_i_4_n_0 ,\tmp10_reg_547[3]_i_5_n_0 }));
  FDRE \tmp10_reg_547_reg[4] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp10_fu_333_p2[4]),
        .Q(\tmp10_reg_547_reg_n_0_[4] ),
        .R(1'b0));
  FDRE \tmp10_reg_547_reg[5] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp10_fu_333_p2[5]),
        .Q(\tmp10_reg_547_reg_n_0_[5] ),
        .R(1'b0));
  FDRE \tmp10_reg_547_reg[6] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp10_fu_333_p2[6]),
        .Q(\tmp10_reg_547_reg_n_0_[6] ),
        .R(1'b0));
  FDRE \tmp10_reg_547_reg[7] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp10_fu_333_p2[7]),
        .Q(\tmp10_reg_547_reg_n_0_[7] ),
        .R(1'b0));
  CARRY4 \tmp10_reg_547_reg[7]_i_1 
       (.CI(\tmp10_reg_547_reg[3]_i_1_n_0 ),
        .CO({\tmp10_reg_547_reg[7]_i_1_n_0 ,\tmp10_reg_547_reg[7]_i_1_n_1 ,\tmp10_reg_547_reg[7]_i_1_n_2 ,\tmp10_reg_547_reg[7]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11[7:4]),
        .O(tmp10_fu_333_p2[7:4]),
        .S({\tmp10_reg_547[7]_i_2_n_0 ,\tmp10_reg_547[7]_i_3_n_0 ,\tmp10_reg_547[7]_i_4_n_0 ,\tmp10_reg_547[7]_i_5_n_0 }));
  FDRE \tmp10_reg_547_reg[8] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp10_fu_333_p2[8]),
        .Q(\tmp10_reg_547_reg_n_0_[8] ),
        .R(1'b0));
  FDRE \tmp10_reg_547_reg[9] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp10_fu_333_p2[9]),
        .Q(\tmp10_reg_547_reg_n_0_[9] ),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp12_reg_553[11]_i_2 
       (.I0(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[11]),
        .I1(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[11]),
        .O(\tmp12_reg_553[11]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp12_reg_553[11]_i_3 
       (.I0(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[10]),
        .I1(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[10]),
        .O(\tmp12_reg_553[11]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp12_reg_553[11]_i_4 
       (.I0(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[9]),
        .I1(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[9]),
        .O(\tmp12_reg_553[11]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp12_reg_553[11]_i_5 
       (.I0(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[8]),
        .I1(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[8]),
        .O(\tmp12_reg_553[11]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \tmp12_reg_553[15]_i_2 
       (.I0(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[15]),
        .O(\tmp12_reg_553[15]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp12_reg_553[15]_i_3 
       (.I0(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[15]),
        .I1(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[15]),
        .O(\tmp12_reg_553[15]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp12_reg_553[15]_i_4 
       (.I0(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[14]),
        .I1(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[14]),
        .O(\tmp12_reg_553[15]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp12_reg_553[15]_i_5 
       (.I0(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[13]),
        .I1(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[13]),
        .O(\tmp12_reg_553[15]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp12_reg_553[15]_i_6 
       (.I0(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[12]),
        .I1(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[12]),
        .O(\tmp12_reg_553[15]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp12_reg_553[3]_i_2 
       (.I0(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[3]),
        .I1(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[3]),
        .O(\tmp12_reg_553[3]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp12_reg_553[3]_i_3 
       (.I0(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[2]),
        .I1(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[2]),
        .O(\tmp12_reg_553[3]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp12_reg_553[3]_i_4 
       (.I0(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[1]),
        .I1(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[1]),
        .O(\tmp12_reg_553[3]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp12_reg_553[3]_i_5 
       (.I0(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[0]),
        .I1(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[0]),
        .O(\tmp12_reg_553[3]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp12_reg_553[7]_i_2 
       (.I0(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[7]),
        .I1(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[7]),
        .O(\tmp12_reg_553[7]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp12_reg_553[7]_i_3 
       (.I0(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[6]),
        .I1(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[6]),
        .O(\tmp12_reg_553[7]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp12_reg_553[7]_i_4 
       (.I0(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[5]),
        .I1(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[5]),
        .O(\tmp12_reg_553[7]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp12_reg_553[7]_i_5 
       (.I0(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[4]),
        .I1(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1[4]),
        .O(\tmp12_reg_553[7]_i_5_n_0 ));
  FDRE \tmp12_reg_553_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp12_fu_339_p2[0]),
        .Q(\tmp12_reg_553_reg_n_0_[0] ),
        .R(1'b0));
  FDRE \tmp12_reg_553_reg[10] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp12_fu_339_p2[10]),
        .Q(\tmp12_reg_553_reg_n_0_[10] ),
        .R(1'b0));
  FDRE \tmp12_reg_553_reg[11] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp12_fu_339_p2[11]),
        .Q(\tmp12_reg_553_reg_n_0_[11] ),
        .R(1'b0));
  CARRY4 \tmp12_reg_553_reg[11]_i_1 
       (.CI(\tmp12_reg_553_reg[7]_i_1_n_0 ),
        .CO({\tmp12_reg_553_reg[11]_i_1_n_0 ,\tmp12_reg_553_reg[11]_i_1_n_1 ,\tmp12_reg_553_reg[11]_i_1_n_2 ,\tmp12_reg_553_reg[11]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[11:8]),
        .O(tmp12_fu_339_p2[11:8]),
        .S({\tmp12_reg_553[11]_i_2_n_0 ,\tmp12_reg_553[11]_i_3_n_0 ,\tmp12_reg_553[11]_i_4_n_0 ,\tmp12_reg_553[11]_i_5_n_0 }));
  FDRE \tmp12_reg_553_reg[12] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp12_fu_339_p2[12]),
        .Q(\tmp12_reg_553_reg_n_0_[12] ),
        .R(1'b0));
  FDRE \tmp12_reg_553_reg[13] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp12_fu_339_p2[13]),
        .Q(\tmp12_reg_553_reg_n_0_[13] ),
        .R(1'b0));
  FDRE \tmp12_reg_553_reg[14] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp12_fu_339_p2[14]),
        .Q(\tmp12_reg_553_reg_n_0_[14] ),
        .R(1'b0));
  FDRE \tmp12_reg_553_reg[15] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp12_fu_339_p2[15]),
        .Q(\tmp12_reg_553_reg_n_0_[15] ),
        .R(1'b0));
  CARRY4 \tmp12_reg_553_reg[15]_i_1 
       (.CI(\tmp12_reg_553_reg[11]_i_1_n_0 ),
        .CO({\tmp12_reg_553_reg[15]_i_1_n_0 ,\tmp12_reg_553_reg[15]_i_1_n_1 ,\tmp12_reg_553_reg[15]_i_1_n_2 ,\tmp12_reg_553_reg[15]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\tmp12_reg_553[15]_i_2_n_0 ,fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[14:12]}),
        .O(tmp12_fu_339_p2[15:12]),
        .S({\tmp12_reg_553[15]_i_3_n_0 ,\tmp12_reg_553[15]_i_4_n_0 ,\tmp12_reg_553[15]_i_5_n_0 ,\tmp12_reg_553[15]_i_6_n_0 }));
  FDRE \tmp12_reg_553_reg[16] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp12_fu_339_p2[16]),
        .Q(p_shl23_fu_398_p10),
        .R(1'b0));
  CARRY4 \tmp12_reg_553_reg[16]_i_1 
       (.CI(\tmp12_reg_553_reg[15]_i_1_n_0 ),
        .CO(\NLW_tmp12_reg_553_reg[16]_i_1_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_tmp12_reg_553_reg[16]_i_1_O_UNCONNECTED [3:1],tmp12_fu_339_p2[16]}),
        .S({1'b0,1'b0,1'b0,1'b1}));
  FDRE \tmp12_reg_553_reg[1] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp12_fu_339_p2[1]),
        .Q(\tmp12_reg_553_reg_n_0_[1] ),
        .R(1'b0));
  FDRE \tmp12_reg_553_reg[2] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp12_fu_339_p2[2]),
        .Q(\tmp12_reg_553_reg_n_0_[2] ),
        .R(1'b0));
  FDRE \tmp12_reg_553_reg[3] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp12_fu_339_p2[3]),
        .Q(\tmp12_reg_553_reg_n_0_[3] ),
        .R(1'b0));
  CARRY4 \tmp12_reg_553_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\tmp12_reg_553_reg[3]_i_1_n_0 ,\tmp12_reg_553_reg[3]_i_1_n_1 ,\tmp12_reg_553_reg[3]_i_1_n_2 ,\tmp12_reg_553_reg[3]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[3:0]),
        .O(tmp12_fu_339_p2[3:0]),
        .S({\tmp12_reg_553[3]_i_2_n_0 ,\tmp12_reg_553[3]_i_3_n_0 ,\tmp12_reg_553[3]_i_4_n_0 ,\tmp12_reg_553[3]_i_5_n_0 }));
  FDRE \tmp12_reg_553_reg[4] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp12_fu_339_p2[4]),
        .Q(\tmp12_reg_553_reg_n_0_[4] ),
        .R(1'b0));
  FDRE \tmp12_reg_553_reg[5] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp12_fu_339_p2[5]),
        .Q(\tmp12_reg_553_reg_n_0_[5] ),
        .R(1'b0));
  FDRE \tmp12_reg_553_reg[6] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp12_fu_339_p2[6]),
        .Q(\tmp12_reg_553_reg_n_0_[6] ),
        .R(1'b0));
  FDRE \tmp12_reg_553_reg[7] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp12_fu_339_p2[7]),
        .Q(\tmp12_reg_553_reg_n_0_[7] ),
        .R(1'b0));
  CARRY4 \tmp12_reg_553_reg[7]_i_1 
       (.CI(\tmp12_reg_553_reg[3]_i_1_n_0 ),
        .CO({\tmp12_reg_553_reg[7]_i_1_n_0 ,\tmp12_reg_553_reg[7]_i_1_n_1 ,\tmp12_reg_553_reg[7]_i_1_n_2 ,\tmp12_reg_553_reg[7]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7[7:4]),
        .O(tmp12_fu_339_p2[7:4]),
        .S({\tmp12_reg_553[7]_i_2_n_0 ,\tmp12_reg_553[7]_i_3_n_0 ,\tmp12_reg_553[7]_i_4_n_0 ,\tmp12_reg_553[7]_i_5_n_0 }));
  FDRE \tmp12_reg_553_reg[8] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp12_fu_339_p2[8]),
        .Q(\tmp12_reg_553_reg_n_0_[8] ),
        .R(1'b0));
  FDRE \tmp12_reg_553_reg[9] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp12_fu_339_p2[9]),
        .Q(\tmp12_reg_553_reg_n_0_[9] ),
        .R(1'b0));
  FDRE \tmp14_reg_559_pp0_iter1_reg_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp14_reg_559[0]),
        .Q(p_shl_fu_432_p1[3]),
        .R(1'b0));
  FDRE \tmp14_reg_559_pp0_iter1_reg_reg[10] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp14_reg_559[10]),
        .Q(p_shl_fu_432_p1[13]),
        .R(1'b0));
  FDRE \tmp14_reg_559_pp0_iter1_reg_reg[11] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp14_reg_559[11]),
        .Q(p_shl_fu_432_p1[14]),
        .R(1'b0));
  FDRE \tmp14_reg_559_pp0_iter1_reg_reg[12] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp14_reg_559[12]),
        .Q(p_shl_fu_432_p1[15]),
        .R(1'b0));
  FDRE \tmp14_reg_559_pp0_iter1_reg_reg[13] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp14_reg_559[13]),
        .Q(p_shl_fu_432_p1[16]),
        .R(1'b0));
  FDRE \tmp14_reg_559_pp0_iter1_reg_reg[14] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp14_reg_559[14]),
        .Q(p_shl_fu_432_p1[17]),
        .R(1'b0));
  FDRE \tmp14_reg_559_pp0_iter1_reg_reg[15] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp14_reg_559[15]),
        .Q(p_shl_fu_432_p1[18]),
        .R(1'b0));
  FDRE \tmp14_reg_559_pp0_iter1_reg_reg[16] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp14_reg_559[16]),
        .Q(p_shl_fu_432_p1[19]),
        .R(1'b0));
  FDRE \tmp14_reg_559_pp0_iter1_reg_reg[1] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp14_reg_559[1]),
        .Q(p_shl_fu_432_p1[4]),
        .R(1'b0));
  FDRE \tmp14_reg_559_pp0_iter1_reg_reg[2] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp14_reg_559[2]),
        .Q(p_shl_fu_432_p1[5]),
        .R(1'b0));
  FDRE \tmp14_reg_559_pp0_iter1_reg_reg[3] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp14_reg_559[3]),
        .Q(p_shl_fu_432_p1[6]),
        .R(1'b0));
  FDRE \tmp14_reg_559_pp0_iter1_reg_reg[4] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp14_reg_559[4]),
        .Q(p_shl_fu_432_p1[7]),
        .R(1'b0));
  FDRE \tmp14_reg_559_pp0_iter1_reg_reg[5] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp14_reg_559[5]),
        .Q(p_shl_fu_432_p1[8]),
        .R(1'b0));
  FDRE \tmp14_reg_559_pp0_iter1_reg_reg[6] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp14_reg_559[6]),
        .Q(p_shl_fu_432_p1[9]),
        .R(1'b0));
  FDRE \tmp14_reg_559_pp0_iter1_reg_reg[7] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp14_reg_559[7]),
        .Q(p_shl_fu_432_p1[10]),
        .R(1'b0));
  FDRE \tmp14_reg_559_pp0_iter1_reg_reg[8] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp14_reg_559[8]),
        .Q(p_shl_fu_432_p1[11]),
        .R(1'b0));
  FDRE \tmp14_reg_559_pp0_iter1_reg_reg[9] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp14_reg_559[9]),
        .Q(p_shl_fu_432_p1[12]),
        .R(1'b0));
  FDRE \tmp14_reg_559_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp14_fu_345_p2[0]),
        .Q(tmp14_reg_559[0]),
        .R(1'b0));
  FDRE \tmp14_reg_559_reg[10] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp14_fu_345_p2[10]),
        .Q(tmp14_reg_559[10]),
        .R(1'b0));
  FDRE \tmp14_reg_559_reg[11] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp14_fu_345_p2[11]),
        .Q(tmp14_reg_559[11]),
        .R(1'b0));
  FDRE \tmp14_reg_559_reg[12] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp14_fu_345_p2[12]),
        .Q(tmp14_reg_559[12]),
        .R(1'b0));
  FDRE \tmp14_reg_559_reg[13] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp14_fu_345_p2[13]),
        .Q(tmp14_reg_559[13]),
        .R(1'b0));
  FDRE \tmp14_reg_559_reg[14] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp14_fu_345_p2[14]),
        .Q(tmp14_reg_559[14]),
        .R(1'b0));
  FDRE \tmp14_reg_559_reg[15] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp14_fu_345_p2[15]),
        .Q(tmp14_reg_559[15]),
        .R(1'b0));
  FDRE \tmp14_reg_559_reg[16] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp14_fu_345_p2[16]),
        .Q(tmp14_reg_559[16]),
        .R(1'b0));
  FDRE \tmp14_reg_559_reg[1] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp14_fu_345_p2[1]),
        .Q(tmp14_reg_559[1]),
        .R(1'b0));
  FDRE \tmp14_reg_559_reg[2] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp14_fu_345_p2[2]),
        .Q(tmp14_reg_559[2]),
        .R(1'b0));
  FDRE \tmp14_reg_559_reg[3] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp14_fu_345_p2[3]),
        .Q(tmp14_reg_559[3]),
        .R(1'b0));
  FDRE \tmp14_reg_559_reg[4] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp14_fu_345_p2[4]),
        .Q(tmp14_reg_559[4]),
        .R(1'b0));
  FDRE \tmp14_reg_559_reg[5] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp14_fu_345_p2[5]),
        .Q(tmp14_reg_559[5]),
        .R(1'b0));
  FDRE \tmp14_reg_559_reg[6] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp14_fu_345_p2[6]),
        .Q(tmp14_reg_559[6]),
        .R(1'b0));
  FDRE \tmp14_reg_559_reg[7] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp14_fu_345_p2[7]),
        .Q(tmp14_reg_559[7]),
        .R(1'b0));
  FDRE \tmp14_reg_559_reg[8] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp14_fu_345_p2[8]),
        .Q(tmp14_reg_559[8]),
        .R(1'b0));
  FDRE \tmp14_reg_559_reg[9] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(tmp14_fu_345_p2[9]),
        .Q(tmp14_reg_559[9]),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "fir_filter_CTRL_s_axi" *) 
module design_1_fir_filter_0_1_fir_filter_CTRL_s_axi
   (SR,
    interrupt,
    ap_enable_reg_pp0_iter0,
    \int_x_reg[15]_0 ,
    s_axi_CTRL_BVALID,
    \FSM_onehot_wstate_reg[2]_0 ,
    \FSM_onehot_wstate_reg[1]_0 ,
    s_axi_CTRL_RVALID,
    \FSM_onehot_rstate_reg[1]_0 ,
    s_axi_CTRL_RDATA,
    O13,
    ap_clk,
    ap_rst_n,
    s_axi_CTRL_WDATA,
    s_axi_CTRL_WSTRB,
    ap_enable_reg_pp0_iter5,
    s_axi_CTRL_ARADDR,
    Q,
    \int_y_reg[15]_0 ,
    \tmp14_reg_559_reg[15] ,
    s_axi_CTRL_AWADDR,
    s_axi_CTRL_AWVALID,
    s_axi_CTRL_ARVALID,
    s_axi_CTRL_RREADY,
    s_axi_CTRL_WVALID,
    s_axi_CTRL_BREADY,
    ap_enable_reg_pp0_iter1,
    ap_enable_reg_pp0_iter3,
    E,
    ap_enable_reg_pp0_iter2);
  output [0:0]SR;
  output interrupt;
  output ap_enable_reg_pp0_iter0;
  output [15:0]\int_x_reg[15]_0 ;
  output s_axi_CTRL_BVALID;
  output \FSM_onehot_wstate_reg[2]_0 ;
  output \FSM_onehot_wstate_reg[1]_0 ;
  output s_axi_CTRL_RVALID;
  output \FSM_onehot_rstate_reg[1]_0 ;
  output [15:0]s_axi_CTRL_RDATA;
  output [16:0]O13;
  input ap_clk;
  input ap_rst_n;
  input [15:0]s_axi_CTRL_WDATA;
  input [1:0]s_axi_CTRL_WSTRB;
  input ap_enable_reg_pp0_iter5;
  input [4:0]s_axi_CTRL_ARADDR;
  input [25:0]Q;
  input [24:0]\int_y_reg[15]_0 ;
  input [15:0]\tmp14_reg_559_reg[15] ;
  input [2:0]s_axi_CTRL_AWADDR;
  input s_axi_CTRL_AWVALID;
  input s_axi_CTRL_ARVALID;
  input s_axi_CTRL_RREADY;
  input s_axi_CTRL_WVALID;
  input s_axi_CTRL_BREADY;
  input ap_enable_reg_pp0_iter1;
  input ap_enable_reg_pp0_iter3;
  input [0:0]E;
  input ap_enable_reg_pp0_iter2;

  wire [0:0]E;
  wire \FSM_onehot_rstate[1]_i_1_n_0 ;
  wire \FSM_onehot_rstate[2]_i_1_n_0 ;
  wire \FSM_onehot_rstate_reg[1]_0 ;
  wire \FSM_onehot_wstate[1]_i_2_n_0 ;
  wire \FSM_onehot_wstate[2]_i_1_n_0 ;
  wire \FSM_onehot_wstate[3]_i_1_n_0 ;
  wire \FSM_onehot_wstate_reg[1]_0 ;
  wire \FSM_onehot_wstate_reg[2]_0 ;
  wire [16:0]O13;
  wire [25:0]Q;
  wire [0:0]SR;
  wire ap_clk;
  wire ap_enable_reg_pp0_iter0;
  wire ap_enable_reg_pp0_iter1;
  wire ap_enable_reg_pp0_iter2;
  wire ap_enable_reg_pp0_iter3;
  wire ap_enable_reg_pp0_iter5;
  wire ap_idle;
  wire ap_rst_n;
  wire ar_hs;
  wire auto_restart_status_i_1_n_0;
  wire auto_restart_status_reg_n_0;
  wire int_ap_ready;
  wire int_ap_ready_i_1_n_0;
  wire int_ap_ready_i_2_n_0;
  wire int_ap_start1;
  wire int_ap_start_i_1_n_0;
  wire int_auto_restart_i_1_n_0;
  wire int_gie_i_1_n_0;
  wire int_gie_i_2_n_0;
  wire int_gie_reg_n_0;
  wire int_ier10_out;
  wire \int_ier[0]_i_1_n_0 ;
  wire \int_ier[1]_i_1_n_0 ;
  wire \int_ier_reg_n_0_[0] ;
  wire \int_ier_reg_n_0_[1] ;
  wire int_interrupt0;
  wire int_isr7_out;
  wire \int_isr[0]_i_1_n_0 ;
  wire \int_isr[1]_i_1_n_0 ;
  wire \int_isr_reg_n_0_[0] ;
  wire \int_isr_reg_n_0_[1] ;
  wire int_task_ap_done;
  wire int_task_ap_done_i_1_n_0;
  wire int_task_ap_done_i_2_n_0;
  wire \int_x[0]_i_1_n_0 ;
  wire \int_x[10]_i_1_n_0 ;
  wire \int_x[11]_i_1_n_0 ;
  wire \int_x[12]_i_1_n_0 ;
  wire \int_x[13]_i_1_n_0 ;
  wire \int_x[14]_i_1_n_0 ;
  wire \int_x[15]_i_1_n_0 ;
  wire \int_x[15]_i_2_n_0 ;
  wire \int_x[1]_i_1_n_0 ;
  wire \int_x[2]_i_1_n_0 ;
  wire \int_x[3]_i_1_n_0 ;
  wire \int_x[4]_i_1_n_0 ;
  wire \int_x[5]_i_1_n_0 ;
  wire \int_x[6]_i_1_n_0 ;
  wire \int_x[7]_i_1_n_0 ;
  wire \int_x[8]_i_1_n_0 ;
  wire \int_x[9]_i_1_n_0 ;
  wire [15:0]\int_x_reg[15]_0 ;
  wire [15:0]int_y;
  wire \int_y[13]_i_2_n_0 ;
  wire \int_y[13]_i_3_n_0 ;
  wire \int_y[13]_i_4_n_0 ;
  wire \int_y[13]_i_5_n_0 ;
  wire \int_y[15]_i_2_n_0 ;
  wire \int_y[15]_i_3_n_0 ;
  wire \int_y[15]_i_4_n_0 ;
  wire \int_y[1]_i_10_n_0 ;
  wire \int_y[1]_i_11_n_0 ;
  wire \int_y[1]_i_12_n_0 ;
  wire \int_y[1]_i_13_n_0 ;
  wire \int_y[1]_i_14_n_0 ;
  wire \int_y[1]_i_15_n_0 ;
  wire \int_y[1]_i_3_n_0 ;
  wire \int_y[1]_i_4_n_0 ;
  wire \int_y[1]_i_5_n_0 ;
  wire \int_y[1]_i_6_n_0 ;
  wire \int_y[1]_i_8_n_0 ;
  wire \int_y[1]_i_9_n_0 ;
  wire \int_y[5]_i_2_n_0 ;
  wire \int_y[5]_i_3_n_0 ;
  wire \int_y[5]_i_4_n_0 ;
  wire \int_y[5]_i_5_n_0 ;
  wire \int_y[9]_i_2_n_0 ;
  wire \int_y[9]_i_3_n_0 ;
  wire \int_y[9]_i_4_n_0 ;
  wire \int_y[9]_i_5_n_0 ;
  wire int_y_ap_vld;
  wire int_y_ap_vld_i_1_n_0;
  wire int_y_ap_vld_i_2_n_0;
  wire \int_y_reg[13]_i_1_n_0 ;
  wire \int_y_reg[13]_i_1_n_1 ;
  wire \int_y_reg[13]_i_1_n_2 ;
  wire \int_y_reg[13]_i_1_n_3 ;
  wire [24:0]\int_y_reg[15]_0 ;
  wire \int_y_reg[15]_i_1_n_3 ;
  wire \int_y_reg[1]_i_1_n_0 ;
  wire \int_y_reg[1]_i_1_n_1 ;
  wire \int_y_reg[1]_i_1_n_2 ;
  wire \int_y_reg[1]_i_1_n_3 ;
  wire \int_y_reg[1]_i_2_n_0 ;
  wire \int_y_reg[1]_i_2_n_1 ;
  wire \int_y_reg[1]_i_2_n_2 ;
  wire \int_y_reg[1]_i_2_n_3 ;
  wire \int_y_reg[1]_i_7_n_0 ;
  wire \int_y_reg[1]_i_7_n_1 ;
  wire \int_y_reg[1]_i_7_n_2 ;
  wire \int_y_reg[1]_i_7_n_3 ;
  wire \int_y_reg[5]_i_1_n_0 ;
  wire \int_y_reg[5]_i_1_n_1 ;
  wire \int_y_reg[5]_i_1_n_2 ;
  wire \int_y_reg[5]_i_1_n_3 ;
  wire \int_y_reg[9]_i_1_n_0 ;
  wire \int_y_reg[9]_i_1_n_1 ;
  wire \int_y_reg[9]_i_1_n_2 ;
  wire \int_y_reg[9]_i_1_n_3 ;
  wire interrupt;
  wire [7:2]p_3_in;
  wire [9:0]rdata;
  wire \rdata[0]_i_2_n_0 ;
  wire \rdata[0]_i_3_n_0 ;
  wire \rdata[10]_i_1_n_0 ;
  wire \rdata[11]_i_1_n_0 ;
  wire \rdata[12]_i_1_n_0 ;
  wire \rdata[13]_i_1_n_0 ;
  wire \rdata[14]_i_1_n_0 ;
  wire \rdata[15]_i_1_n_0 ;
  wire \rdata[15]_i_3_n_0 ;
  wire \rdata[1]_i_2_n_0 ;
  wire \rdata[1]_i_3_n_0 ;
  wire \rdata[3]_i_2_n_0 ;
  wire \rdata[4]_i_1_n_0 ;
  wire \rdata[5]_i_1_n_0 ;
  wire \rdata[6]_i_1_n_0 ;
  wire \rdata[8]_i_1_n_0 ;
  wire \rdata[9]_i_2_n_0 ;
  wire [4:0]s_axi_CTRL_ARADDR;
  wire s_axi_CTRL_ARVALID;
  wire [2:0]s_axi_CTRL_AWADDR;
  wire s_axi_CTRL_AWVALID;
  wire s_axi_CTRL_BREADY;
  wire s_axi_CTRL_BVALID;
  wire [15:0]s_axi_CTRL_RDATA;
  wire s_axi_CTRL_RREADY;
  wire s_axi_CTRL_RVALID;
  wire [15:0]s_axi_CTRL_WDATA;
  wire [1:0]s_axi_CTRL_WSTRB;
  wire s_axi_CTRL_WVALID;
  wire \tmp14_reg_559[11]_i_2_n_0 ;
  wire \tmp14_reg_559[11]_i_3_n_0 ;
  wire \tmp14_reg_559[11]_i_4_n_0 ;
  wire \tmp14_reg_559[11]_i_5_n_0 ;
  wire \tmp14_reg_559[15]_i_2_n_0 ;
  wire \tmp14_reg_559[15]_i_3_n_0 ;
  wire \tmp14_reg_559[15]_i_4_n_0 ;
  wire \tmp14_reg_559[15]_i_5_n_0 ;
  wire \tmp14_reg_559[15]_i_6_n_0 ;
  wire \tmp14_reg_559[3]_i_2_n_0 ;
  wire \tmp14_reg_559[3]_i_3_n_0 ;
  wire \tmp14_reg_559[3]_i_4_n_0 ;
  wire \tmp14_reg_559[3]_i_5_n_0 ;
  wire \tmp14_reg_559[7]_i_2_n_0 ;
  wire \tmp14_reg_559[7]_i_3_n_0 ;
  wire \tmp14_reg_559[7]_i_4_n_0 ;
  wire \tmp14_reg_559[7]_i_5_n_0 ;
  wire \tmp14_reg_559_reg[11]_i_1_n_0 ;
  wire \tmp14_reg_559_reg[11]_i_1_n_1 ;
  wire \tmp14_reg_559_reg[11]_i_1_n_2 ;
  wire \tmp14_reg_559_reg[11]_i_1_n_3 ;
  wire [15:0]\tmp14_reg_559_reg[15] ;
  wire \tmp14_reg_559_reg[15]_i_1_n_0 ;
  wire \tmp14_reg_559_reg[15]_i_1_n_1 ;
  wire \tmp14_reg_559_reg[15]_i_1_n_2 ;
  wire \tmp14_reg_559_reg[15]_i_1_n_3 ;
  wire \tmp14_reg_559_reg[3]_i_1_n_0 ;
  wire \tmp14_reg_559_reg[3]_i_1_n_1 ;
  wire \tmp14_reg_559_reg[3]_i_1_n_2 ;
  wire \tmp14_reg_559_reg[3]_i_1_n_3 ;
  wire \tmp14_reg_559_reg[7]_i_1_n_0 ;
  wire \tmp14_reg_559_reg[7]_i_1_n_1 ;
  wire \tmp14_reg_559_reg[7]_i_1_n_2 ;
  wire \tmp14_reg_559_reg[7]_i_1_n_3 ;
  wire \waddr[2]_i_1_n_0 ;
  wire \waddr[3]_i_1_n_0 ;
  wire \waddr[4]_i_1_n_0 ;
  wire \waddr_reg_n_0_[2] ;
  wire \waddr_reg_n_0_[3] ;
  wire \waddr_reg_n_0_[4] ;
  wire [15:0]y;
  wire [3:1]\NLW_int_y_reg[15]_i_1_CO_UNCONNECTED ;
  wire [3:2]\NLW_int_y_reg[15]_i_1_O_UNCONNECTED ;
  wire [1:0]\NLW_int_y_reg[1]_i_1_O_UNCONNECTED ;
  wire [3:0]\NLW_int_y_reg[1]_i_2_O_UNCONNECTED ;
  wire [3:0]\NLW_int_y_reg[1]_i_7_O_UNCONNECTED ;
  wire [3:0]\NLW_tmp14_reg_559_reg[16]_i_1_CO_UNCONNECTED ;
  wire [3:1]\NLW_tmp14_reg_559_reg[16]_i_1_O_UNCONNECTED ;

  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h8BFB)) 
    \FSM_onehot_rstate[1]_i_1 
       (.I0(s_axi_CTRL_RREADY),
        .I1(s_axi_CTRL_RVALID),
        .I2(\FSM_onehot_rstate_reg[1]_0 ),
        .I3(s_axi_CTRL_ARVALID),
        .O(\FSM_onehot_rstate[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h8F88)) 
    \FSM_onehot_rstate[2]_i_1 
       (.I0(s_axi_CTRL_ARVALID),
        .I1(\FSM_onehot_rstate_reg[1]_0 ),
        .I2(s_axi_CTRL_RREADY),
        .I3(s_axi_CTRL_RVALID),
        .O(\FSM_onehot_rstate[2]_i_1_n_0 ));
  (* FSM_ENCODED_STATES = "RDIDLE:010,RDDATA:100,iSTATE:001" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_rstate_reg[1] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\FSM_onehot_rstate[1]_i_1_n_0 ),
        .Q(\FSM_onehot_rstate_reg[1]_0 ),
        .R(SR));
  (* FSM_ENCODED_STATES = "RDIDLE:010,RDDATA:100,iSTATE:001" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_rstate_reg[2] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\FSM_onehot_rstate[2]_i_1_n_0 ),
        .Q(s_axi_CTRL_RVALID),
        .R(SR));
  LUT1 #(
    .INIT(2'h1)) 
    \FSM_onehot_wstate[1]_i_1 
       (.I0(ap_rst_n),
        .O(SR));
  LUT5 #(
    .INIT(32'hAE0CAE3F)) 
    \FSM_onehot_wstate[1]_i_2 
       (.I0(s_axi_CTRL_BREADY),
        .I1(\FSM_onehot_wstate_reg[1]_0 ),
        .I2(s_axi_CTRL_AWVALID),
        .I3(s_axi_CTRL_BVALID),
        .I4(\FSM_onehot_wstate_reg[2]_0 ),
        .O(\FSM_onehot_wstate[1]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h8F88)) 
    \FSM_onehot_wstate[2]_i_1 
       (.I0(s_axi_CTRL_AWVALID),
        .I1(\FSM_onehot_wstate_reg[1]_0 ),
        .I2(s_axi_CTRL_WVALID),
        .I3(\FSM_onehot_wstate_reg[2]_0 ),
        .O(\FSM_onehot_wstate[2]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h88F8)) 
    \FSM_onehot_wstate[3]_i_1 
       (.I0(s_axi_CTRL_WVALID),
        .I1(\FSM_onehot_wstate_reg[2]_0 ),
        .I2(s_axi_CTRL_BVALID),
        .I3(s_axi_CTRL_BREADY),
        .O(\FSM_onehot_wstate[3]_i_1_n_0 ));
  (* FSM_ENCODED_STATES = "WRDATA:0100,WRRESP:1000,WRIDLE:0010,iSTATE:0001" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_wstate_reg[1] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\FSM_onehot_wstate[1]_i_2_n_0 ),
        .Q(\FSM_onehot_wstate_reg[1]_0 ),
        .R(SR));
  (* FSM_ENCODED_STATES = "WRDATA:0100,WRRESP:1000,WRIDLE:0010,iSTATE:0001" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_wstate_reg[2] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\FSM_onehot_wstate[2]_i_1_n_0 ),
        .Q(\FSM_onehot_wstate_reg[2]_0 ),
        .R(SR));
  (* FSM_ENCODED_STATES = "WRDATA:0100,WRRESP:1000,WRIDLE:0010,iSTATE:0001" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_wstate_reg[3] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\FSM_onehot_wstate[3]_i_1_n_0 ),
        .Q(s_axi_CTRL_BVALID),
        .R(SR));
  LUT3 #(
    .INIT(8'hBA)) 
    auto_restart_status_i_1
       (.I0(p_3_in[7]),
        .I1(ap_idle),
        .I2(auto_restart_status_reg_n_0),
        .O(auto_restart_status_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    auto_restart_status_reg
       (.C(ap_clk),
        .CE(1'b1),
        .D(auto_restart_status_i_1_n_0),
        .Q(auto_restart_status_reg_n_0),
        .R(SR));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    int_ap_idle_i_1
       (.I0(ap_enable_reg_pp0_iter1),
        .I1(ap_enable_reg_pp0_iter3),
        .I2(ap_enable_reg_pp0_iter0),
        .I3(E),
        .I4(ap_enable_reg_pp0_iter5),
        .I5(ap_enable_reg_pp0_iter2),
        .O(ap_idle));
  FDRE #(
    .INIT(1'b0)) 
    int_ap_idle_reg
       (.C(ap_clk),
        .CE(1'b1),
        .D(ap_idle),
        .Q(p_3_in[2]),
        .R(SR));
  LUT6 #(
    .INIT(64'hBFFFBFBF00FF0000)) 
    int_ap_ready_i_1
       (.I0(s_axi_CTRL_ARADDR[3]),
        .I1(int_ap_ready_i_2_n_0),
        .I2(ar_hs),
        .I3(p_3_in[7]),
        .I4(ap_enable_reg_pp0_iter0),
        .I5(int_ap_ready),
        .O(int_ap_ready_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'h0001)) 
    int_ap_ready_i_2
       (.I0(s_axi_CTRL_ARADDR[4]),
        .I1(s_axi_CTRL_ARADDR[0]),
        .I2(s_axi_CTRL_ARADDR[1]),
        .I3(s_axi_CTRL_ARADDR[2]),
        .O(int_ap_ready_i_2_n_0));
  FDRE #(
    .INIT(1'b0)) 
    int_ap_ready_reg
       (.C(ap_clk),
        .CE(1'b1),
        .D(int_ap_ready_i_1_n_0),
        .Q(int_ap_ready),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'hF888)) 
    int_ap_start_i_1
       (.I0(p_3_in[7]),
        .I1(ap_enable_reg_pp0_iter0),
        .I2(int_ap_start1),
        .I3(s_axi_CTRL_WDATA[0]),
        .O(int_ap_start_i_1_n_0));
  LUT6 #(
    .INIT(64'h0000100000000000)) 
    int_ap_start_i_2
       (.I0(\waddr_reg_n_0_[4] ),
        .I1(\waddr_reg_n_0_[3] ),
        .I2(s_axi_CTRL_WVALID),
        .I3(\FSM_onehot_wstate_reg[2]_0 ),
        .I4(\waddr_reg_n_0_[2] ),
        .I5(s_axi_CTRL_WSTRB[0]),
        .O(int_ap_start1));
  FDRE #(
    .INIT(1'b0)) 
    int_ap_start_reg
       (.C(ap_clk),
        .CE(1'b1),
        .D(int_ap_start_i_1_n_0),
        .Q(ap_enable_reg_pp0_iter0),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    int_auto_restart_i_1
       (.I0(s_axi_CTRL_WDATA[7]),
        .I1(int_ap_start1),
        .I2(p_3_in[7]),
        .O(int_auto_restart_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    int_auto_restart_reg
       (.C(ap_clk),
        .CE(1'b1),
        .D(int_auto_restart_i_1_n_0),
        .Q(p_3_in[7]),
        .R(SR));
  LUT5 #(
    .INIT(32'hBFFF8000)) 
    int_gie_i_1
       (.I0(s_axi_CTRL_WDATA[0]),
        .I1(int_gie_i_2_n_0),
        .I2(\waddr_reg_n_0_[2] ),
        .I3(s_axi_CTRL_WSTRB[0]),
        .I4(int_gie_reg_n_0),
        .O(int_gie_i_1_n_0));
  LUT4 #(
    .INIT(16'h0008)) 
    int_gie_i_2
       (.I0(\FSM_onehot_wstate_reg[2]_0 ),
        .I1(s_axi_CTRL_WVALID),
        .I2(\waddr_reg_n_0_[3] ),
        .I3(\waddr_reg_n_0_[4] ),
        .O(int_gie_i_2_n_0));
  FDRE #(
    .INIT(1'b0)) 
    int_gie_reg
       (.C(ap_clk),
        .CE(1'b1),
        .D(int_gie_i_1_n_0),
        .Q(int_gie_reg_n_0),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \int_ier[0]_i_1 
       (.I0(s_axi_CTRL_WDATA[0]),
        .I1(int_ier10_out),
        .I2(\int_ier_reg_n_0_[0] ),
        .O(\int_ier[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \int_ier[1]_i_1 
       (.I0(s_axi_CTRL_WDATA[1]),
        .I1(int_ier10_out),
        .I2(\int_ier_reg_n_0_[1] ),
        .O(\int_ier[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0400000000000000)) 
    \int_ier[1]_i_2 
       (.I0(\waddr_reg_n_0_[2] ),
        .I1(s_axi_CTRL_WSTRB[0]),
        .I2(\waddr_reg_n_0_[4] ),
        .I3(s_axi_CTRL_WVALID),
        .I4(\FSM_onehot_wstate_reg[2]_0 ),
        .I5(\waddr_reg_n_0_[3] ),
        .O(int_ier10_out));
  FDRE #(
    .INIT(1'b0)) 
    \int_ier_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\int_ier[0]_i_1_n_0 ),
        .Q(\int_ier_reg_n_0_[0] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \int_ier_reg[1] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\int_ier[1]_i_1_n_0 ),
        .Q(\int_ier_reg_n_0_[1] ),
        .R(SR));
  LUT3 #(
    .INIT(8'hA8)) 
    int_interrupt_i_1
       (.I0(int_gie_reg_n_0),
        .I1(\int_isr_reg_n_0_[1] ),
        .I2(\int_isr_reg_n_0_[0] ),
        .O(int_interrupt0));
  FDRE #(
    .INIT(1'b0)) 
    int_interrupt_reg
       (.C(ap_clk),
        .CE(1'b1),
        .D(int_interrupt0),
        .Q(interrupt),
        .R(SR));
  LUT5 #(
    .INIT(32'hF777F888)) 
    \int_isr[0]_i_1 
       (.I0(s_axi_CTRL_WDATA[0]),
        .I1(int_isr7_out),
        .I2(ap_enable_reg_pp0_iter5),
        .I3(\int_ier_reg_n_0_[0] ),
        .I4(\int_isr_reg_n_0_[0] ),
        .O(\int_isr[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h4000000000000000)) 
    \int_isr[0]_i_2 
       (.I0(\waddr_reg_n_0_[4] ),
        .I1(s_axi_CTRL_WVALID),
        .I2(\FSM_onehot_wstate_reg[2]_0 ),
        .I3(\waddr_reg_n_0_[3] ),
        .I4(\waddr_reg_n_0_[2] ),
        .I5(s_axi_CTRL_WSTRB[0]),
        .O(int_isr7_out));
  LUT5 #(
    .INIT(32'hF777F888)) 
    \int_isr[1]_i_1 
       (.I0(s_axi_CTRL_WDATA[1]),
        .I1(int_isr7_out),
        .I2(\int_ier_reg_n_0_[1] ),
        .I3(ap_enable_reg_pp0_iter0),
        .I4(\int_isr_reg_n_0_[1] ),
        .O(\int_isr[1]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \int_isr_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\int_isr[0]_i_1_n_0 ),
        .Q(\int_isr_reg_n_0_[0] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \int_isr_reg[1] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\int_isr[1]_i_1_n_0 ),
        .Q(\int_isr_reg_n_0_[1] ),
        .R(SR));
  LUT6 #(
    .INIT(64'h5FDF55D50FCF00C0)) 
    int_task_ap_done_i_1
       (.I0(int_task_ap_done_i_2_n_0),
        .I1(ap_idle),
        .I2(auto_restart_status_reg_n_0),
        .I3(p_3_in[2]),
        .I4(ap_enable_reg_pp0_iter5),
        .I5(int_task_ap_done),
        .O(int_task_ap_done_i_1_n_0));
  LUT6 #(
    .INIT(64'h0000000000000002)) 
    int_task_ap_done_i_2
       (.I0(ar_hs),
        .I1(s_axi_CTRL_ARADDR[4]),
        .I2(s_axi_CTRL_ARADDR[0]),
        .I3(s_axi_CTRL_ARADDR[1]),
        .I4(s_axi_CTRL_ARADDR[2]),
        .I5(s_axi_CTRL_ARADDR[3]),
        .O(int_task_ap_done_i_2_n_0));
  FDRE #(
    .INIT(1'b0)) 
    int_task_ap_done_reg
       (.C(ap_clk),
        .CE(1'b1),
        .D(int_task_ap_done_i_1_n_0),
        .Q(int_task_ap_done),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \int_x[0]_i_1 
       (.I0(s_axi_CTRL_WDATA[0]),
        .I1(s_axi_CTRL_WSTRB[0]),
        .I2(\int_x_reg[15]_0 [0]),
        .O(\int_x[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \int_x[10]_i_1 
       (.I0(s_axi_CTRL_WDATA[10]),
        .I1(s_axi_CTRL_WSTRB[1]),
        .I2(\int_x_reg[15]_0 [10]),
        .O(\int_x[10]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \int_x[11]_i_1 
       (.I0(s_axi_CTRL_WDATA[11]),
        .I1(s_axi_CTRL_WSTRB[1]),
        .I2(\int_x_reg[15]_0 [11]),
        .O(\int_x[11]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \int_x[12]_i_1 
       (.I0(s_axi_CTRL_WDATA[12]),
        .I1(s_axi_CTRL_WSTRB[1]),
        .I2(\int_x_reg[15]_0 [12]),
        .O(\int_x[12]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \int_x[13]_i_1 
       (.I0(s_axi_CTRL_WDATA[13]),
        .I1(s_axi_CTRL_WSTRB[1]),
        .I2(\int_x_reg[15]_0 [13]),
        .O(\int_x[13]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \int_x[14]_i_1 
       (.I0(s_axi_CTRL_WDATA[14]),
        .I1(s_axi_CTRL_WSTRB[1]),
        .I2(\int_x_reg[15]_0 [14]),
        .O(\int_x[14]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000800)) 
    \int_x[15]_i_1 
       (.I0(\FSM_onehot_wstate_reg[2]_0 ),
        .I1(s_axi_CTRL_WVALID),
        .I2(\waddr_reg_n_0_[3] ),
        .I3(\waddr_reg_n_0_[4] ),
        .I4(\waddr_reg_n_0_[2] ),
        .O(\int_x[15]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \int_x[15]_i_2 
       (.I0(s_axi_CTRL_WDATA[15]),
        .I1(s_axi_CTRL_WSTRB[1]),
        .I2(\int_x_reg[15]_0 [15]),
        .O(\int_x[15]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \int_x[1]_i_1 
       (.I0(s_axi_CTRL_WDATA[1]),
        .I1(s_axi_CTRL_WSTRB[0]),
        .I2(\int_x_reg[15]_0 [1]),
        .O(\int_x[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \int_x[2]_i_1 
       (.I0(s_axi_CTRL_WDATA[2]),
        .I1(s_axi_CTRL_WSTRB[0]),
        .I2(\int_x_reg[15]_0 [2]),
        .O(\int_x[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \int_x[3]_i_1 
       (.I0(s_axi_CTRL_WDATA[3]),
        .I1(s_axi_CTRL_WSTRB[0]),
        .I2(\int_x_reg[15]_0 [3]),
        .O(\int_x[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \int_x[4]_i_1 
       (.I0(s_axi_CTRL_WDATA[4]),
        .I1(s_axi_CTRL_WSTRB[0]),
        .I2(\int_x_reg[15]_0 [4]),
        .O(\int_x[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \int_x[5]_i_1 
       (.I0(s_axi_CTRL_WDATA[5]),
        .I1(s_axi_CTRL_WSTRB[0]),
        .I2(\int_x_reg[15]_0 [5]),
        .O(\int_x[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \int_x[6]_i_1 
       (.I0(s_axi_CTRL_WDATA[6]),
        .I1(s_axi_CTRL_WSTRB[0]),
        .I2(\int_x_reg[15]_0 [6]),
        .O(\int_x[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \int_x[7]_i_1 
       (.I0(s_axi_CTRL_WDATA[7]),
        .I1(s_axi_CTRL_WSTRB[0]),
        .I2(\int_x_reg[15]_0 [7]),
        .O(\int_x[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \int_x[8]_i_1 
       (.I0(s_axi_CTRL_WDATA[8]),
        .I1(s_axi_CTRL_WSTRB[1]),
        .I2(\int_x_reg[15]_0 [8]),
        .O(\int_x[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \int_x[9]_i_1 
       (.I0(s_axi_CTRL_WDATA[9]),
        .I1(s_axi_CTRL_WSTRB[1]),
        .I2(\int_x_reg[15]_0 [9]),
        .O(\int_x[9]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \int_x_reg[0] 
       (.C(ap_clk),
        .CE(\int_x[15]_i_1_n_0 ),
        .D(\int_x[0]_i_1_n_0 ),
        .Q(\int_x_reg[15]_0 [0]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \int_x_reg[10] 
       (.C(ap_clk),
        .CE(\int_x[15]_i_1_n_0 ),
        .D(\int_x[10]_i_1_n_0 ),
        .Q(\int_x_reg[15]_0 [10]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \int_x_reg[11] 
       (.C(ap_clk),
        .CE(\int_x[15]_i_1_n_0 ),
        .D(\int_x[11]_i_1_n_0 ),
        .Q(\int_x_reg[15]_0 [11]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \int_x_reg[12] 
       (.C(ap_clk),
        .CE(\int_x[15]_i_1_n_0 ),
        .D(\int_x[12]_i_1_n_0 ),
        .Q(\int_x_reg[15]_0 [12]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \int_x_reg[13] 
       (.C(ap_clk),
        .CE(\int_x[15]_i_1_n_0 ),
        .D(\int_x[13]_i_1_n_0 ),
        .Q(\int_x_reg[15]_0 [13]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \int_x_reg[14] 
       (.C(ap_clk),
        .CE(\int_x[15]_i_1_n_0 ),
        .D(\int_x[14]_i_1_n_0 ),
        .Q(\int_x_reg[15]_0 [14]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \int_x_reg[15] 
       (.C(ap_clk),
        .CE(\int_x[15]_i_1_n_0 ),
        .D(\int_x[15]_i_2_n_0 ),
        .Q(\int_x_reg[15]_0 [15]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \int_x_reg[1] 
       (.C(ap_clk),
        .CE(\int_x[15]_i_1_n_0 ),
        .D(\int_x[1]_i_1_n_0 ),
        .Q(\int_x_reg[15]_0 [1]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \int_x_reg[2] 
       (.C(ap_clk),
        .CE(\int_x[15]_i_1_n_0 ),
        .D(\int_x[2]_i_1_n_0 ),
        .Q(\int_x_reg[15]_0 [2]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \int_x_reg[3] 
       (.C(ap_clk),
        .CE(\int_x[15]_i_1_n_0 ),
        .D(\int_x[3]_i_1_n_0 ),
        .Q(\int_x_reg[15]_0 [3]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \int_x_reg[4] 
       (.C(ap_clk),
        .CE(\int_x[15]_i_1_n_0 ),
        .D(\int_x[4]_i_1_n_0 ),
        .Q(\int_x_reg[15]_0 [4]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \int_x_reg[5] 
       (.C(ap_clk),
        .CE(\int_x[15]_i_1_n_0 ),
        .D(\int_x[5]_i_1_n_0 ),
        .Q(\int_x_reg[15]_0 [5]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \int_x_reg[6] 
       (.C(ap_clk),
        .CE(\int_x[15]_i_1_n_0 ),
        .D(\int_x[6]_i_1_n_0 ),
        .Q(\int_x_reg[15]_0 [6]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \int_x_reg[7] 
       (.C(ap_clk),
        .CE(\int_x[15]_i_1_n_0 ),
        .D(\int_x[7]_i_1_n_0 ),
        .Q(\int_x_reg[15]_0 [7]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \int_x_reg[8] 
       (.C(ap_clk),
        .CE(\int_x[15]_i_1_n_0 ),
        .D(\int_x[8]_i_1_n_0 ),
        .Q(\int_x_reg[15]_0 [8]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \int_x_reg[9] 
       (.C(ap_clk),
        .CE(\int_x[15]_i_1_n_0 ),
        .D(\int_x[9]_i_1_n_0 ),
        .Q(\int_x_reg[15]_0 [9]),
        .R(SR));
  LUT2 #(
    .INIT(4'h6)) 
    \int_y[13]_i_2 
       (.I0(\int_y_reg[15]_0 [23]),
        .I1(Q[23]),
        .O(\int_y[13]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \int_y[13]_i_3 
       (.I0(\int_y_reg[15]_0 [22]),
        .I1(Q[22]),
        .O(\int_y[13]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \int_y[13]_i_4 
       (.I0(\int_y_reg[15]_0 [21]),
        .I1(Q[21]),
        .O(\int_y[13]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \int_y[13]_i_5 
       (.I0(\int_y_reg[15]_0 [20]),
        .I1(Q[20]),
        .O(\int_y[13]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \int_y[15]_i_2 
       (.I0(Q[24]),
        .O(\int_y[15]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \int_y[15]_i_3 
       (.I0(Q[24]),
        .I1(Q[25]),
        .O(\int_y[15]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \int_y[15]_i_4 
       (.I0(Q[24]),
        .I1(\int_y_reg[15]_0 [24]),
        .O(\int_y[15]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \int_y[1]_i_10 
       (.I0(\int_y_reg[15]_0 [5]),
        .I1(Q[5]),
        .O(\int_y[1]_i_10_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \int_y[1]_i_11 
       (.I0(\int_y_reg[15]_0 [4]),
        .I1(Q[4]),
        .O(\int_y[1]_i_11_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \int_y[1]_i_12 
       (.I0(\int_y_reg[15]_0 [3]),
        .I1(Q[3]),
        .O(\int_y[1]_i_12_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \int_y[1]_i_13 
       (.I0(\int_y_reg[15]_0 [2]),
        .I1(Q[2]),
        .O(\int_y[1]_i_13_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \int_y[1]_i_14 
       (.I0(\int_y_reg[15]_0 [1]),
        .I1(Q[1]),
        .O(\int_y[1]_i_14_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \int_y[1]_i_15 
       (.I0(\int_y_reg[15]_0 [0]),
        .I1(Q[0]),
        .O(\int_y[1]_i_15_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \int_y[1]_i_3 
       (.I0(\int_y_reg[15]_0 [11]),
        .I1(Q[11]),
        .O(\int_y[1]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \int_y[1]_i_4 
       (.I0(\int_y_reg[15]_0 [10]),
        .I1(Q[10]),
        .O(\int_y[1]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \int_y[1]_i_5 
       (.I0(\int_y_reg[15]_0 [9]),
        .I1(Q[9]),
        .O(\int_y[1]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \int_y[1]_i_6 
       (.I0(\int_y_reg[15]_0 [8]),
        .I1(Q[8]),
        .O(\int_y[1]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \int_y[1]_i_8 
       (.I0(\int_y_reg[15]_0 [7]),
        .I1(Q[7]),
        .O(\int_y[1]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \int_y[1]_i_9 
       (.I0(\int_y_reg[15]_0 [6]),
        .I1(Q[6]),
        .O(\int_y[1]_i_9_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \int_y[5]_i_2 
       (.I0(\int_y_reg[15]_0 [15]),
        .I1(Q[15]),
        .O(\int_y[5]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \int_y[5]_i_3 
       (.I0(\int_y_reg[15]_0 [14]),
        .I1(Q[14]),
        .O(\int_y[5]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \int_y[5]_i_4 
       (.I0(\int_y_reg[15]_0 [13]),
        .I1(Q[13]),
        .O(\int_y[5]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \int_y[5]_i_5 
       (.I0(\int_y_reg[15]_0 [12]),
        .I1(Q[12]),
        .O(\int_y[5]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \int_y[9]_i_2 
       (.I0(\int_y_reg[15]_0 [19]),
        .I1(Q[19]),
        .O(\int_y[9]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \int_y[9]_i_3 
       (.I0(\int_y_reg[15]_0 [18]),
        .I1(Q[18]),
        .O(\int_y[9]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \int_y[9]_i_4 
       (.I0(\int_y_reg[15]_0 [17]),
        .I1(Q[17]),
        .O(\int_y[9]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \int_y[9]_i_5 
       (.I0(\int_y_reg[15]_0 [16]),
        .I1(Q[16]),
        .O(\int_y[9]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hFEFFFFFFAAAAAAAA)) 
    int_y_ap_vld_i_1
       (.I0(ap_enable_reg_pp0_iter5),
        .I1(int_y_ap_vld_i_2_n_0),
        .I2(s_axi_CTRL_ARADDR[1]),
        .I3(s_axi_CTRL_ARADDR[3]),
        .I4(s_axi_CTRL_ARADDR[2]),
        .I5(int_y_ap_vld),
        .O(int_y_ap_vld_i_1_n_0));
  LUT4 #(
    .INIT(16'hF7FF)) 
    int_y_ap_vld_i_2
       (.I0(s_axi_CTRL_ARVALID),
        .I1(\FSM_onehot_rstate_reg[1]_0 ),
        .I2(s_axi_CTRL_ARADDR[0]),
        .I3(s_axi_CTRL_ARADDR[4]),
        .O(int_y_ap_vld_i_2_n_0));
  FDRE int_y_ap_vld_reg
       (.C(ap_clk),
        .CE(1'b1),
        .D(int_y_ap_vld_i_1_n_0),
        .Q(int_y_ap_vld),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \int_y_reg[0] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter5),
        .D(y[0]),
        .Q(int_y[0]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \int_y_reg[10] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter5),
        .D(y[10]),
        .Q(int_y[10]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \int_y_reg[11] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter5),
        .D(y[11]),
        .Q(int_y[11]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \int_y_reg[12] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter5),
        .D(y[12]),
        .Q(int_y[12]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \int_y_reg[13] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter5),
        .D(y[13]),
        .Q(int_y[13]),
        .R(SR));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \int_y_reg[13]_i_1 
       (.CI(\int_y_reg[9]_i_1_n_0 ),
        .CO({\int_y_reg[13]_i_1_n_0 ,\int_y_reg[13]_i_1_n_1 ,\int_y_reg[13]_i_1_n_2 ,\int_y_reg[13]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(\int_y_reg[15]_0 [23:20]),
        .O(y[13:10]),
        .S({\int_y[13]_i_2_n_0 ,\int_y[13]_i_3_n_0 ,\int_y[13]_i_4_n_0 ,\int_y[13]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \int_y_reg[14] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter5),
        .D(y[14]),
        .Q(int_y[14]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \int_y_reg[15] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter5),
        .D(y[15]),
        .Q(int_y[15]),
        .R(SR));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \int_y_reg[15]_i_1 
       (.CI(\int_y_reg[13]_i_1_n_0 ),
        .CO({\NLW_int_y_reg[15]_i_1_CO_UNCONNECTED [3:1],\int_y_reg[15]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,\int_y[15]_i_2_n_0 }),
        .O({\NLW_int_y_reg[15]_i_1_O_UNCONNECTED [3:2],y[15:14]}),
        .S({1'b0,1'b0,\int_y[15]_i_3_n_0 ,\int_y[15]_i_4_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \int_y_reg[1] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter5),
        .D(y[1]),
        .Q(int_y[1]),
        .R(SR));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \int_y_reg[1]_i_1 
       (.CI(\int_y_reg[1]_i_2_n_0 ),
        .CO({\int_y_reg[1]_i_1_n_0 ,\int_y_reg[1]_i_1_n_1 ,\int_y_reg[1]_i_1_n_2 ,\int_y_reg[1]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(\int_y_reg[15]_0 [11:8]),
        .O({y[1:0],\NLW_int_y_reg[1]_i_1_O_UNCONNECTED [1:0]}),
        .S({\int_y[1]_i_3_n_0 ,\int_y[1]_i_4_n_0 ,\int_y[1]_i_5_n_0 ,\int_y[1]_i_6_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \int_y_reg[1]_i_2 
       (.CI(\int_y_reg[1]_i_7_n_0 ),
        .CO({\int_y_reg[1]_i_2_n_0 ,\int_y_reg[1]_i_2_n_1 ,\int_y_reg[1]_i_2_n_2 ,\int_y_reg[1]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI(\int_y_reg[15]_0 [7:4]),
        .O(\NLW_int_y_reg[1]_i_2_O_UNCONNECTED [3:0]),
        .S({\int_y[1]_i_8_n_0 ,\int_y[1]_i_9_n_0 ,\int_y[1]_i_10_n_0 ,\int_y[1]_i_11_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \int_y_reg[1]_i_7 
       (.CI(1'b0),
        .CO({\int_y_reg[1]_i_7_n_0 ,\int_y_reg[1]_i_7_n_1 ,\int_y_reg[1]_i_7_n_2 ,\int_y_reg[1]_i_7_n_3 }),
        .CYINIT(1'b0),
        .DI(\int_y_reg[15]_0 [3:0]),
        .O(\NLW_int_y_reg[1]_i_7_O_UNCONNECTED [3:0]),
        .S({\int_y[1]_i_12_n_0 ,\int_y[1]_i_13_n_0 ,\int_y[1]_i_14_n_0 ,\int_y[1]_i_15_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \int_y_reg[2] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter5),
        .D(y[2]),
        .Q(int_y[2]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \int_y_reg[3] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter5),
        .D(y[3]),
        .Q(int_y[3]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \int_y_reg[4] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter5),
        .D(y[4]),
        .Q(int_y[4]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \int_y_reg[5] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter5),
        .D(y[5]),
        .Q(int_y[5]),
        .R(SR));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \int_y_reg[5]_i_1 
       (.CI(\int_y_reg[1]_i_1_n_0 ),
        .CO({\int_y_reg[5]_i_1_n_0 ,\int_y_reg[5]_i_1_n_1 ,\int_y_reg[5]_i_1_n_2 ,\int_y_reg[5]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(\int_y_reg[15]_0 [15:12]),
        .O(y[5:2]),
        .S({\int_y[5]_i_2_n_0 ,\int_y[5]_i_3_n_0 ,\int_y[5]_i_4_n_0 ,\int_y[5]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \int_y_reg[6] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter5),
        .D(y[6]),
        .Q(int_y[6]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \int_y_reg[7] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter5),
        .D(y[7]),
        .Q(int_y[7]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \int_y_reg[8] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter5),
        .D(y[8]),
        .Q(int_y[8]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \int_y_reg[9] 
       (.C(ap_clk),
        .CE(ap_enable_reg_pp0_iter5),
        .D(y[9]),
        .Q(int_y[9]),
        .R(SR));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \int_y_reg[9]_i_1 
       (.CI(\int_y_reg[5]_i_1_n_0 ),
        .CO({\int_y_reg[9]_i_1_n_0 ,\int_y_reg[9]_i_1_n_1 ,\int_y_reg[9]_i_1_n_2 ,\int_y_reg[9]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(\int_y_reg[15]_0 [19:16]),
        .O(y[9:6]),
        .S({\int_y[9]_i_2_n_0 ,\int_y[9]_i_3_n_0 ,\int_y[9]_i_4_n_0 ,\int_y[9]_i_5_n_0 }));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h000000B8)) 
    \rdata[0]_i_1 
       (.I0(\rdata[0]_i_2_n_0 ),
        .I1(s_axi_CTRL_ARADDR[4]),
        .I2(\rdata[0]_i_3_n_0 ),
        .I3(s_axi_CTRL_ARADDR[1]),
        .I4(s_axi_CTRL_ARADDR[0]),
        .O(rdata[0]));
  LUT5 #(
    .INIT(32'hA0A0CFC0)) 
    \rdata[0]_i_2 
       (.I0(int_y_ap_vld),
        .I1(int_y[0]),
        .I2(s_axi_CTRL_ARADDR[3]),
        .I3(\int_x_reg[15]_0 [0]),
        .I4(s_axi_CTRL_ARADDR[2]),
        .O(\rdata[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \rdata[0]_i_3 
       (.I0(\int_isr_reg_n_0_[0] ),
        .I1(\int_ier_reg_n_0_[0] ),
        .I2(s_axi_CTRL_ARADDR[3]),
        .I3(int_gie_reg_n_0),
        .I4(s_axi_CTRL_ARADDR[2]),
        .I5(ap_enable_reg_pp0_iter0),
        .O(\rdata[0]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \rdata[10]_i_1 
       (.I0(int_y[10]),
        .I1(s_axi_CTRL_ARADDR[3]),
        .I2(\int_x_reg[15]_0 [10]),
        .O(\rdata[10]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \rdata[11]_i_1 
       (.I0(int_y[11]),
        .I1(s_axi_CTRL_ARADDR[3]),
        .I2(\int_x_reg[15]_0 [11]),
        .O(\rdata[11]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \rdata[12]_i_1 
       (.I0(int_y[12]),
        .I1(s_axi_CTRL_ARADDR[3]),
        .I2(\int_x_reg[15]_0 [12]),
        .O(\rdata[12]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \rdata[13]_i_1 
       (.I0(int_y[13]),
        .I1(s_axi_CTRL_ARADDR[3]),
        .I2(\int_x_reg[15]_0 [13]),
        .O(\rdata[13]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \rdata[14]_i_1 
       (.I0(int_y[14]),
        .I1(s_axi_CTRL_ARADDR[3]),
        .I2(\int_x_reg[15]_0 [14]),
        .O(\rdata[14]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFD000000000000)) 
    \rdata[15]_i_1 
       (.I0(s_axi_CTRL_ARADDR[4]),
        .I1(s_axi_CTRL_ARADDR[2]),
        .I2(s_axi_CTRL_ARADDR[1]),
        .I3(s_axi_CTRL_ARADDR[0]),
        .I4(s_axi_CTRL_ARVALID),
        .I5(\FSM_onehot_rstate_reg[1]_0 ),
        .O(\rdata[15]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \rdata[15]_i_2 
       (.I0(\FSM_onehot_rstate_reg[1]_0 ),
        .I1(s_axi_CTRL_ARVALID),
        .O(ar_hs));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \rdata[15]_i_3 
       (.I0(int_y[15]),
        .I1(s_axi_CTRL_ARADDR[3]),
        .I2(\int_x_reg[15]_0 [15]),
        .O(\rdata[15]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h00040007)) 
    \rdata[1]_i_1 
       (.I0(\rdata[1]_i_2_n_0 ),
        .I1(s_axi_CTRL_ARADDR[4]),
        .I2(s_axi_CTRL_ARADDR[0]),
        .I3(s_axi_CTRL_ARADDR[1]),
        .I4(\rdata[1]_i_3_n_0 ),
        .O(rdata[1]));
  LUT4 #(
    .INIT(16'hF4F7)) 
    \rdata[1]_i_2 
       (.I0(int_y[1]),
        .I1(s_axi_CTRL_ARADDR[3]),
        .I2(s_axi_CTRL_ARADDR[2]),
        .I3(\int_x_reg[15]_0 [1]),
        .O(\rdata[1]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h53F053FF)) 
    \rdata[1]_i_3 
       (.I0(\int_isr_reg_n_0_[1] ),
        .I1(\int_ier_reg_n_0_[1] ),
        .I2(s_axi_CTRL_ARADDR[2]),
        .I3(s_axi_CTRL_ARADDR[3]),
        .I4(int_task_ap_done),
        .O(\rdata[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h000000000AFC0A0C)) 
    \rdata[2]_i_1 
       (.I0(int_y[2]),
        .I1(\int_x_reg[15]_0 [2]),
        .I2(\rdata[3]_i_2_n_0 ),
        .I3(s_axi_CTRL_ARADDR[3]),
        .I4(p_3_in[2]),
        .I5(\rdata[9]_i_2_n_0 ),
        .O(rdata[2]));
  LUT6 #(
    .INIT(64'h000000000AFC0A0C)) 
    \rdata[3]_i_1 
       (.I0(int_y[3]),
        .I1(\int_x_reg[15]_0 [3]),
        .I2(\rdata[3]_i_2_n_0 ),
        .I3(s_axi_CTRL_ARADDR[3]),
        .I4(int_ap_ready),
        .I5(\rdata[9]_i_2_n_0 ),
        .O(rdata[3]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'h45)) 
    \rdata[3]_i_2 
       (.I0(s_axi_CTRL_ARADDR[1]),
        .I1(s_axi_CTRL_ARADDR[0]),
        .I2(s_axi_CTRL_ARADDR[4]),
        .O(\rdata[3]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \rdata[4]_i_1 
       (.I0(int_y[4]),
        .I1(s_axi_CTRL_ARADDR[3]),
        .I2(\int_x_reg[15]_0 [4]),
        .O(\rdata[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \rdata[5]_i_1 
       (.I0(int_y[5]),
        .I1(s_axi_CTRL_ARADDR[3]),
        .I2(\int_x_reg[15]_0 [5]),
        .O(\rdata[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \rdata[6]_i_1 
       (.I0(int_y[6]),
        .I1(s_axi_CTRL_ARADDR[3]),
        .I2(\int_x_reg[15]_0 [6]),
        .O(\rdata[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00000000ACAC0F00)) 
    \rdata[7]_i_1 
       (.I0(int_y[7]),
        .I1(\int_x_reg[15]_0 [7]),
        .I2(s_axi_CTRL_ARADDR[3]),
        .I3(p_3_in[7]),
        .I4(s_axi_CTRL_ARADDR[4]),
        .I5(\rdata[9]_i_2_n_0 ),
        .O(rdata[7]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \rdata[8]_i_1 
       (.I0(int_y[8]),
        .I1(s_axi_CTRL_ARADDR[3]),
        .I2(\int_x_reg[15]_0 [8]),
        .O(\rdata[8]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0A000A000F0C000C)) 
    \rdata[9]_i_1 
       (.I0(int_y[9]),
        .I1(interrupt),
        .I2(\rdata[9]_i_2_n_0 ),
        .I3(s_axi_CTRL_ARADDR[4]),
        .I4(\int_x_reg[15]_0 [9]),
        .I5(s_axi_CTRL_ARADDR[3]),
        .O(rdata[9]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    \rdata[9]_i_2 
       (.I0(s_axi_CTRL_ARADDR[2]),
        .I1(s_axi_CTRL_ARADDR[1]),
        .I2(s_axi_CTRL_ARADDR[0]),
        .O(\rdata[9]_i_2_n_0 ));
  FDRE \rdata_reg[0] 
       (.C(ap_clk),
        .CE(ar_hs),
        .D(rdata[0]),
        .Q(s_axi_CTRL_RDATA[0]),
        .R(1'b0));
  FDRE \rdata_reg[10] 
       (.C(ap_clk),
        .CE(ar_hs),
        .D(\rdata[10]_i_1_n_0 ),
        .Q(s_axi_CTRL_RDATA[10]),
        .R(\rdata[15]_i_1_n_0 ));
  FDRE \rdata_reg[11] 
       (.C(ap_clk),
        .CE(ar_hs),
        .D(\rdata[11]_i_1_n_0 ),
        .Q(s_axi_CTRL_RDATA[11]),
        .R(\rdata[15]_i_1_n_0 ));
  FDRE \rdata_reg[12] 
       (.C(ap_clk),
        .CE(ar_hs),
        .D(\rdata[12]_i_1_n_0 ),
        .Q(s_axi_CTRL_RDATA[12]),
        .R(\rdata[15]_i_1_n_0 ));
  FDRE \rdata_reg[13] 
       (.C(ap_clk),
        .CE(ar_hs),
        .D(\rdata[13]_i_1_n_0 ),
        .Q(s_axi_CTRL_RDATA[13]),
        .R(\rdata[15]_i_1_n_0 ));
  FDRE \rdata_reg[14] 
       (.C(ap_clk),
        .CE(ar_hs),
        .D(\rdata[14]_i_1_n_0 ),
        .Q(s_axi_CTRL_RDATA[14]),
        .R(\rdata[15]_i_1_n_0 ));
  FDRE \rdata_reg[15] 
       (.C(ap_clk),
        .CE(ar_hs),
        .D(\rdata[15]_i_3_n_0 ),
        .Q(s_axi_CTRL_RDATA[15]),
        .R(\rdata[15]_i_1_n_0 ));
  FDRE \rdata_reg[1] 
       (.C(ap_clk),
        .CE(ar_hs),
        .D(rdata[1]),
        .Q(s_axi_CTRL_RDATA[1]),
        .R(1'b0));
  FDRE \rdata_reg[2] 
       (.C(ap_clk),
        .CE(ar_hs),
        .D(rdata[2]),
        .Q(s_axi_CTRL_RDATA[2]),
        .R(1'b0));
  FDRE \rdata_reg[3] 
       (.C(ap_clk),
        .CE(ar_hs),
        .D(rdata[3]),
        .Q(s_axi_CTRL_RDATA[3]),
        .R(1'b0));
  FDRE \rdata_reg[4] 
       (.C(ap_clk),
        .CE(ar_hs),
        .D(\rdata[4]_i_1_n_0 ),
        .Q(s_axi_CTRL_RDATA[4]),
        .R(\rdata[15]_i_1_n_0 ));
  FDRE \rdata_reg[5] 
       (.C(ap_clk),
        .CE(ar_hs),
        .D(\rdata[5]_i_1_n_0 ),
        .Q(s_axi_CTRL_RDATA[5]),
        .R(\rdata[15]_i_1_n_0 ));
  FDRE \rdata_reg[6] 
       (.C(ap_clk),
        .CE(ar_hs),
        .D(\rdata[6]_i_1_n_0 ),
        .Q(s_axi_CTRL_RDATA[6]),
        .R(\rdata[15]_i_1_n_0 ));
  FDRE \rdata_reg[7] 
       (.C(ap_clk),
        .CE(ar_hs),
        .D(rdata[7]),
        .Q(s_axi_CTRL_RDATA[7]),
        .R(1'b0));
  FDRE \rdata_reg[8] 
       (.C(ap_clk),
        .CE(ar_hs),
        .D(\rdata[8]_i_1_n_0 ),
        .Q(s_axi_CTRL_RDATA[8]),
        .R(\rdata[15]_i_1_n_0 ));
  FDRE \rdata_reg[9] 
       (.C(ap_clk),
        .CE(ar_hs),
        .D(rdata[9]),
        .Q(s_axi_CTRL_RDATA[9]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp14_reg_559[11]_i_2 
       (.I0(\tmp14_reg_559_reg[15] [11]),
        .I1(\int_x_reg[15]_0 [11]),
        .O(\tmp14_reg_559[11]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp14_reg_559[11]_i_3 
       (.I0(\tmp14_reg_559_reg[15] [10]),
        .I1(\int_x_reg[15]_0 [10]),
        .O(\tmp14_reg_559[11]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp14_reg_559[11]_i_4 
       (.I0(\tmp14_reg_559_reg[15] [9]),
        .I1(\int_x_reg[15]_0 [9]),
        .O(\tmp14_reg_559[11]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp14_reg_559[11]_i_5 
       (.I0(\tmp14_reg_559_reg[15] [8]),
        .I1(\int_x_reg[15]_0 [8]),
        .O(\tmp14_reg_559[11]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \tmp14_reg_559[15]_i_2 
       (.I0(\tmp14_reg_559_reg[15] [15]),
        .O(\tmp14_reg_559[15]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp14_reg_559[15]_i_3 
       (.I0(\tmp14_reg_559_reg[15] [15]),
        .I1(\int_x_reg[15]_0 [15]),
        .O(\tmp14_reg_559[15]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp14_reg_559[15]_i_4 
       (.I0(\tmp14_reg_559_reg[15] [14]),
        .I1(\int_x_reg[15]_0 [14]),
        .O(\tmp14_reg_559[15]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp14_reg_559[15]_i_5 
       (.I0(\tmp14_reg_559_reg[15] [13]),
        .I1(\int_x_reg[15]_0 [13]),
        .O(\tmp14_reg_559[15]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp14_reg_559[15]_i_6 
       (.I0(\tmp14_reg_559_reg[15] [12]),
        .I1(\int_x_reg[15]_0 [12]),
        .O(\tmp14_reg_559[15]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp14_reg_559[3]_i_2 
       (.I0(\tmp14_reg_559_reg[15] [3]),
        .I1(\int_x_reg[15]_0 [3]),
        .O(\tmp14_reg_559[3]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp14_reg_559[3]_i_3 
       (.I0(\tmp14_reg_559_reg[15] [2]),
        .I1(\int_x_reg[15]_0 [2]),
        .O(\tmp14_reg_559[3]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp14_reg_559[3]_i_4 
       (.I0(\tmp14_reg_559_reg[15] [1]),
        .I1(\int_x_reg[15]_0 [1]),
        .O(\tmp14_reg_559[3]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp14_reg_559[3]_i_5 
       (.I0(\tmp14_reg_559_reg[15] [0]),
        .I1(\int_x_reg[15]_0 [0]),
        .O(\tmp14_reg_559[3]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp14_reg_559[7]_i_2 
       (.I0(\tmp14_reg_559_reg[15] [7]),
        .I1(\int_x_reg[15]_0 [7]),
        .O(\tmp14_reg_559[7]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp14_reg_559[7]_i_3 
       (.I0(\tmp14_reg_559_reg[15] [6]),
        .I1(\int_x_reg[15]_0 [6]),
        .O(\tmp14_reg_559[7]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp14_reg_559[7]_i_4 
       (.I0(\tmp14_reg_559_reg[15] [5]),
        .I1(\int_x_reg[15]_0 [5]),
        .O(\tmp14_reg_559[7]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \tmp14_reg_559[7]_i_5 
       (.I0(\tmp14_reg_559_reg[15] [4]),
        .I1(\int_x_reg[15]_0 [4]),
        .O(\tmp14_reg_559[7]_i_5_n_0 ));
  CARRY4 \tmp14_reg_559_reg[11]_i_1 
       (.CI(\tmp14_reg_559_reg[7]_i_1_n_0 ),
        .CO({\tmp14_reg_559_reg[11]_i_1_n_0 ,\tmp14_reg_559_reg[11]_i_1_n_1 ,\tmp14_reg_559_reg[11]_i_1_n_2 ,\tmp14_reg_559_reg[11]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(\tmp14_reg_559_reg[15] [11:8]),
        .O(O13[11:8]),
        .S({\tmp14_reg_559[11]_i_2_n_0 ,\tmp14_reg_559[11]_i_3_n_0 ,\tmp14_reg_559[11]_i_4_n_0 ,\tmp14_reg_559[11]_i_5_n_0 }));
  CARRY4 \tmp14_reg_559_reg[15]_i_1 
       (.CI(\tmp14_reg_559_reg[11]_i_1_n_0 ),
        .CO({\tmp14_reg_559_reg[15]_i_1_n_0 ,\tmp14_reg_559_reg[15]_i_1_n_1 ,\tmp14_reg_559_reg[15]_i_1_n_2 ,\tmp14_reg_559_reg[15]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\tmp14_reg_559[15]_i_2_n_0 ,\tmp14_reg_559_reg[15] [14:12]}),
        .O(O13[15:12]),
        .S({\tmp14_reg_559[15]_i_3_n_0 ,\tmp14_reg_559[15]_i_4_n_0 ,\tmp14_reg_559[15]_i_5_n_0 ,\tmp14_reg_559[15]_i_6_n_0 }));
  CARRY4 \tmp14_reg_559_reg[16]_i_1 
       (.CI(\tmp14_reg_559_reg[15]_i_1_n_0 ),
        .CO(\NLW_tmp14_reg_559_reg[16]_i_1_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_tmp14_reg_559_reg[16]_i_1_O_UNCONNECTED [3:1],O13[16]}),
        .S({1'b0,1'b0,1'b0,1'b1}));
  CARRY4 \tmp14_reg_559_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\tmp14_reg_559_reg[3]_i_1_n_0 ,\tmp14_reg_559_reg[3]_i_1_n_1 ,\tmp14_reg_559_reg[3]_i_1_n_2 ,\tmp14_reg_559_reg[3]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(\tmp14_reg_559_reg[15] [3:0]),
        .O(O13[3:0]),
        .S({\tmp14_reg_559[3]_i_2_n_0 ,\tmp14_reg_559[3]_i_3_n_0 ,\tmp14_reg_559[3]_i_4_n_0 ,\tmp14_reg_559[3]_i_5_n_0 }));
  CARRY4 \tmp14_reg_559_reg[7]_i_1 
       (.CI(\tmp14_reg_559_reg[3]_i_1_n_0 ),
        .CO({\tmp14_reg_559_reg[7]_i_1_n_0 ,\tmp14_reg_559_reg[7]_i_1_n_1 ,\tmp14_reg_559_reg[7]_i_1_n_2 ,\tmp14_reg_559_reg[7]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(\tmp14_reg_559_reg[15] [7:4]),
        .O(O13[7:4]),
        .S({\tmp14_reg_559[7]_i_2_n_0 ,\tmp14_reg_559[7]_i_3_n_0 ,\tmp14_reg_559[7]_i_4_n_0 ,\tmp14_reg_559[7]_i_5_n_0 }));
  LUT4 #(
    .INIT(16'hBF80)) 
    \waddr[2]_i_1 
       (.I0(s_axi_CTRL_AWADDR[0]),
        .I1(\FSM_onehot_wstate_reg[1]_0 ),
        .I2(s_axi_CTRL_AWVALID),
        .I3(\waddr_reg_n_0_[2] ),
        .O(\waddr[2]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hBF80)) 
    \waddr[3]_i_1 
       (.I0(s_axi_CTRL_AWADDR[1]),
        .I1(\FSM_onehot_wstate_reg[1]_0 ),
        .I2(s_axi_CTRL_AWVALID),
        .I3(\waddr_reg_n_0_[3] ),
        .O(\waddr[3]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hBF80)) 
    \waddr[4]_i_1 
       (.I0(s_axi_CTRL_AWADDR[2]),
        .I1(\FSM_onehot_wstate_reg[1]_0 ),
        .I2(s_axi_CTRL_AWVALID),
        .I3(\waddr_reg_n_0_[4] ),
        .O(\waddr[4]_i_1_n_0 ));
  FDRE \waddr_reg[2] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\waddr[2]_i_1_n_0 ),
        .Q(\waddr_reg_n_0_[2] ),
        .R(1'b0));
  FDRE \waddr_reg[3] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\waddr[3]_i_1_n_0 ),
        .Q(\waddr_reg_n_0_[3] ),
        .R(1'b0));
  FDRE \waddr_reg[4] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\waddr[4]_i_1_n_0 ),
        .Q(\waddr_reg_n_0_[4] ),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "fir_filter_am_addmul_16s_16s_7ns_25_4_1" *) 
module design_1_fir_filter_0_1_fir_filter_am_addmul_16s_16s_7ns_25_4_1
   (PCOUT,
    ap_enable_reg_pp0_iter0,
    ap_clk,
    Q,
    p_reg_reg);
  output [47:0]PCOUT;
  input ap_enable_reg_pp0_iter0;
  input ap_clk;
  input [15:0]Q;
  input [15:0]p_reg_reg;

  wire [47:0]PCOUT;
  wire [15:0]Q;
  wire ap_clk;
  wire ap_enable_reg_pp0_iter0;
  wire [15:0]p_reg_reg;

  design_1_fir_filter_0_1_fir_filter_am_addmul_16s_16s_7ns_25_4_1_DSP48_0 fir_filter_am_addmul_16s_16s_7ns_25_4_1_DSP48_0_U
       (.PCOUT(PCOUT),
        .Q(Q),
        .ap_clk(ap_clk),
        .ap_enable_reg_pp0_iter0(ap_enable_reg_pp0_iter0),
        .p_reg_reg_0(p_reg_reg));
endmodule

(* ORIG_REF_NAME = "fir_filter_am_addmul_16s_16s_7ns_25_4_1_DSP48_0" *) 
module design_1_fir_filter_0_1_fir_filter_am_addmul_16s_16s_7ns_25_4_1_DSP48_0
   (PCOUT,
    ap_enable_reg_pp0_iter0,
    ap_clk,
    Q,
    p_reg_reg_0);
  output [47:0]PCOUT;
  input ap_enable_reg_pp0_iter0;
  input ap_clk;
  input [15:0]Q;
  input [15:0]p_reg_reg_0;

  wire [47:0]PCOUT;
  wire [15:0]Q;
  wire ap_clk;
  wire ap_enable_reg_pp0_iter0;
  wire [15:0]p_reg_reg_0;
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
    .ACASCREG(2),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(2),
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
       (.A({p_reg_reg_0[15],p_reg_reg_0[15],p_reg_reg_0[15],p_reg_reg_0[15],p_reg_reg_0[15],p_reg_reg_0[15],p_reg_reg_0[15],p_reg_reg_0[15],p_reg_reg_0[15],p_reg_reg_0[15],p_reg_reg_0[15],p_reg_reg_0[15],p_reg_reg_0[15],p_reg_reg_0[15],p_reg_reg_0}),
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
        .CEA1(ap_enable_reg_pp0_iter0),
        .CEA2(ap_enable_reg_pp0_iter0),
        .CEAD(1'b1),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b1),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(ap_enable_reg_pp0_iter0),
        .CEINMODE(1'b0),
        .CEM(1'b1),
        .CEP(1'b1),
        .CLK(ap_clk),
        .D({Q[15],Q[15],Q[15],Q[15],Q[15],Q[15],Q[15],Q[15],Q[15],Q}),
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

(* ORIG_REF_NAME = "fir_filter_ama_addmuladd_16s_16s_7ns_21s_25_4_1" *) 
module design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_21s_25_4_1
   (P,
    ap_enable_reg_pp0_iter0,
    ap_clk,
    Q,
    ACOUT,
    p_shl_fu_432_p1);
  output [24:0]P;
  input ap_enable_reg_pp0_iter0;
  input ap_clk;
  input [15:0]Q;
  input [29:0]ACOUT;
  input [16:0]p_shl_fu_432_p1;

  wire [29:0]ACOUT;
  wire [24:0]P;
  wire [15:0]Q;
  wire ap_clk;
  wire ap_enable_reg_pp0_iter0;
  wire [16:0]p_shl_fu_432_p1;

  design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_21s_25_4_1_DSP48_0 fir_filter_ama_addmuladd_16s_16s_7ns_21s_25_4_1_DSP48_0_U
       (.ACOUT(ACOUT),
        .P(P),
        .Q(Q),
        .ap_clk(ap_clk),
        .ap_enable_reg_pp0_iter0(ap_enable_reg_pp0_iter0),
        .p_shl_fu_432_p1(p_shl_fu_432_p1));
endmodule

(* ORIG_REF_NAME = "fir_filter_ama_addmuladd_16s_16s_7ns_21s_25_4_1_DSP48_0" *) 
module design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_21s_25_4_1_DSP48_0
   (P,
    ap_enable_reg_pp0_iter0,
    ap_clk,
    Q,
    ACOUT,
    p_shl_fu_432_p1);
  output [24:0]P;
  input ap_enable_reg_pp0_iter0;
  input ap_clk;
  input [15:0]Q;
  input [29:0]ACOUT;
  input [16:0]p_shl_fu_432_p1;

  wire [29:0]ACOUT;
  wire [20:2]C;
  wire [24:0]P;
  wire [15:0]Q;
  wire ap_clk;
  wire ap_enable_reg_pp0_iter0;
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
  wire p_reg_reg_i_1_n_2;
  wire p_reg_reg_i_1_n_3;
  wire p_reg_reg_i_20_n_0;
  wire p_reg_reg_i_21_n_0;
  wire p_reg_reg_i_22_n_0;
  wire p_reg_reg_i_23_n_0;
  wire p_reg_reg_i_2_n_0;
  wire p_reg_reg_i_2_n_1;
  wire p_reg_reg_i_2_n_2;
  wire p_reg_reg_i_2_n_3;
  wire p_reg_reg_i_3_n_0;
  wire p_reg_reg_i_3_n_1;
  wire p_reg_reg_i_3_n_2;
  wire p_reg_reg_i_3_n_3;
  wire p_reg_reg_i_4_n_0;
  wire p_reg_reg_i_4_n_1;
  wire p_reg_reg_i_4_n_2;
  wire p_reg_reg_i_4_n_3;
  wire p_reg_reg_i_5_n_0;
  wire p_reg_reg_i_5_n_1;
  wire p_reg_reg_i_5_n_2;
  wire p_reg_reg_i_5_n_3;
  wire p_reg_reg_i_6_n_0;
  wire p_reg_reg_i_7__0_n_0;
  wire p_reg_reg_i_8__0_n_0;
  wire p_reg_reg_i_9_n_0;
  wire [16:0]p_shl_fu_432_p1;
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
  wire [3:2]NLW_p_reg_reg_i_1_CO_UNCONNECTED;
  wire [3:3]NLW_p_reg_reg_i_1_O_UNCONNECTED;

  DSP48E1 #(
    .ACASCREG(2),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(2),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("CASCADE"),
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
       (.A({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .ACIN(ACOUT),
        .ACOUT(NLW_p_reg_reg_ACOUT_UNCONNECTED[29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b1,1'b1,1'b1,1'b0,1'b1,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(NLW_p_reg_reg_BCOUT_UNCONNECTED[17:0]),
        .C({C[20],C[20],C[20],C[20],C[20],C[20],C[20],C[20],C[20],C[20],C[20],C[20],C[20],C[20],C[20],C[20],C[20],C[20],C[20],C[20],C[20],C[20],C[20],C[20],C[20],C[20],C[20],C,p_shl_fu_432_p1[0],1'b0}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(NLW_p_reg_reg_CARRYCASCOUT_UNCONNECTED),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(NLW_p_reg_reg_CARRYOUT_UNCONNECTED[3:0]),
        .CEA1(ap_enable_reg_pp0_iter0),
        .CEA2(ap_enable_reg_pp0_iter0),
        .CEAD(1'b1),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b1),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(ap_enable_reg_pp0_iter0),
        .CEINMODE(1'b0),
        .CEM(1'b1),
        .CEP(1'b1),
        .CLK(ap_clk),
        .D({Q[15],Q[15],Q[15],Q[15],Q[15],Q[15],Q[15],Q[15],Q[15],Q}),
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
  CARRY4 p_reg_reg_i_1
       (.CI(p_reg_reg_i_2_n_0),
        .CO({NLW_p_reg_reg_i_1_CO_UNCONNECTED[3:2],p_reg_reg_i_1_n_2,p_reg_reg_i_1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,p_shl_fu_432_p1[15],p_reg_reg_i_6_n_0}),
        .O({NLW_p_reg_reg_i_1_O_UNCONNECTED[3],C[20:18]}),
        .S({1'b0,1'b1,p_reg_reg_i_7__0_n_0,p_reg_reg_i_8__0_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_10
       (.I0(p_shl_fu_432_p1[13]),
        .I1(p_shl_fu_432_p1[15]),
        .O(p_reg_reg_i_10_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_11
       (.I0(p_shl_fu_432_p1[12]),
        .I1(p_shl_fu_432_p1[14]),
        .O(p_reg_reg_i_11_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_12
       (.I0(p_shl_fu_432_p1[11]),
        .I1(p_shl_fu_432_p1[13]),
        .O(p_reg_reg_i_12_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_13
       (.I0(p_shl_fu_432_p1[10]),
        .I1(p_shl_fu_432_p1[12]),
        .O(p_reg_reg_i_13_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_14
       (.I0(p_shl_fu_432_p1[9]),
        .I1(p_shl_fu_432_p1[11]),
        .O(p_reg_reg_i_14_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_15
       (.I0(p_shl_fu_432_p1[8]),
        .I1(p_shl_fu_432_p1[10]),
        .O(p_reg_reg_i_15_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_16
       (.I0(p_shl_fu_432_p1[7]),
        .I1(p_shl_fu_432_p1[9]),
        .O(p_reg_reg_i_16_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_17
       (.I0(p_shl_fu_432_p1[6]),
        .I1(p_shl_fu_432_p1[8]),
        .O(p_reg_reg_i_17_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_18
       (.I0(p_shl_fu_432_p1[5]),
        .I1(p_shl_fu_432_p1[7]),
        .O(p_reg_reg_i_18_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_19
       (.I0(p_shl_fu_432_p1[4]),
        .I1(p_shl_fu_432_p1[6]),
        .O(p_reg_reg_i_19_n_0));
  CARRY4 p_reg_reg_i_2
       (.CI(p_reg_reg_i_3_n_0),
        .CO({p_reg_reg_i_2_n_0,p_reg_reg_i_2_n_1,p_reg_reg_i_2_n_2,p_reg_reg_i_2_n_3}),
        .CYINIT(1'b0),
        .DI({p_shl_fu_432_p1[16],p_shl_fu_432_p1[13:11]}),
        .O(C[17:14]),
        .S({p_reg_reg_i_9_n_0,p_reg_reg_i_10_n_0,p_reg_reg_i_11_n_0,p_reg_reg_i_12_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_20
       (.I0(p_shl_fu_432_p1[3]),
        .I1(p_shl_fu_432_p1[5]),
        .O(p_reg_reg_i_20_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_21
       (.I0(p_shl_fu_432_p1[2]),
        .I1(p_shl_fu_432_p1[4]),
        .O(p_reg_reg_i_21_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_22
       (.I0(p_shl_fu_432_p1[1]),
        .I1(p_shl_fu_432_p1[3]),
        .O(p_reg_reg_i_22_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_23
       (.I0(p_shl_fu_432_p1[0]),
        .I1(p_shl_fu_432_p1[2]),
        .O(p_reg_reg_i_23_n_0));
  CARRY4 p_reg_reg_i_3
       (.CI(p_reg_reg_i_4_n_0),
        .CO({p_reg_reg_i_3_n_0,p_reg_reg_i_3_n_1,p_reg_reg_i_3_n_2,p_reg_reg_i_3_n_3}),
        .CYINIT(1'b0),
        .DI(p_shl_fu_432_p1[10:7]),
        .O(C[13:10]),
        .S({p_reg_reg_i_13_n_0,p_reg_reg_i_14_n_0,p_reg_reg_i_15_n_0,p_reg_reg_i_16_n_0}));
  CARRY4 p_reg_reg_i_4
       (.CI(p_reg_reg_i_5_n_0),
        .CO({p_reg_reg_i_4_n_0,p_reg_reg_i_4_n_1,p_reg_reg_i_4_n_2,p_reg_reg_i_4_n_3}),
        .CYINIT(1'b0),
        .DI(p_shl_fu_432_p1[6:3]),
        .O(C[9:6]),
        .S({p_reg_reg_i_17_n_0,p_reg_reg_i_18_n_0,p_reg_reg_i_19_n_0,p_reg_reg_i_20_n_0}));
  CARRY4 p_reg_reg_i_5
       (.CI(1'b0),
        .CO({p_reg_reg_i_5_n_0,p_reg_reg_i_5_n_1,p_reg_reg_i_5_n_2,p_reg_reg_i_5_n_3}),
        .CYINIT(1'b0),
        .DI({p_shl_fu_432_p1[2:0],1'b0}),
        .O(C[5:2]),
        .S({p_reg_reg_i_21_n_0,p_reg_reg_i_22_n_0,p_reg_reg_i_23_n_0,p_shl_fu_432_p1[1]}));
  LUT1 #(
    .INIT(2'h1)) 
    p_reg_reg_i_6
       (.I0(p_shl_fu_432_p1[16]),
        .O(p_reg_reg_i_6_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_reg_reg_i_7__0
       (.I0(p_shl_fu_432_p1[15]),
        .I1(p_shl_fu_432_p1[16]),
        .O(p_reg_reg_i_7__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_8__0
       (.I0(p_shl_fu_432_p1[16]),
        .I1(p_shl_fu_432_p1[15]),
        .O(p_reg_reg_i_8__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_9
       (.I0(p_shl_fu_432_p1[16]),
        .I1(p_shl_fu_432_p1[14]),
        .O(p_reg_reg_i_9_n_0));
endmodule

(* ORIG_REF_NAME = "fir_filter_ama_addmuladd_16s_16s_7ns_25s_25_4_1" *) 
module design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_25s_25_4_1
   (ACOUT,
    D,
    ap_enable_reg_pp0_iter0,
    ap_clk,
    Q,
    p_reg_reg,
    PCOUT,
    \add_ln34_4_reg_590_reg[24] );
  output [29:0]ACOUT;
  output [24:0]D;
  input ap_enable_reg_pp0_iter0;
  input ap_clk;
  input [15:0]Q;
  input [15:0]p_reg_reg;
  input [47:0]PCOUT;
  input [20:0]\add_ln34_4_reg_590_reg[24] ;

  wire [29:0]ACOUT;
  wire [24:0]D;
  wire [47:0]PCOUT;
  wire [15:0]Q;
  wire [20:0]\add_ln34_4_reg_590_reg[24] ;
  wire ap_clk;
  wire ap_enable_reg_pp0_iter0;
  wire [15:0]p_reg_reg;

  design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_25s_25_4_1_DSP48_0 fir_filter_ama_addmuladd_16s_16s_7ns_25s_25_4_1_DSP48_0_U
       (.ACOUT(ACOUT),
        .D(D),
        .PCOUT(PCOUT),
        .Q(Q),
        .\add_ln34_4_reg_590_reg[24] (\add_ln34_4_reg_590_reg[24] ),
        .ap_clk(ap_clk),
        .ap_enable_reg_pp0_iter0(ap_enable_reg_pp0_iter0),
        .p_reg_reg_0(p_reg_reg));
endmodule

(* ORIG_REF_NAME = "fir_filter_ama_addmuladd_16s_16s_7ns_25s_25_4_1_DSP48_0" *) 
module design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_25s_25_4_1_DSP48_0
   (ACOUT,
    D,
    ap_enable_reg_pp0_iter0,
    ap_clk,
    Q,
    p_reg_reg_0,
    PCOUT,
    \add_ln34_4_reg_590_reg[24] );
  output [29:0]ACOUT;
  output [24:0]D;
  input ap_enable_reg_pp0_iter0;
  input ap_clk;
  input [15:0]Q;
  input [15:0]p_reg_reg_0;
  input [47:0]PCOUT;
  input [20:0]\add_ln34_4_reg_590_reg[24] ;

  wire [29:0]ACOUT;
  wire [24:0]D;
  wire [47:0]PCOUT;
  wire [15:0]Q;
  wire \add_ln34_4_reg_590[13]_i_2_n_0 ;
  wire \add_ln34_4_reg_590[13]_i_3_n_0 ;
  wire \add_ln34_4_reg_590[13]_i_4_n_0 ;
  wire \add_ln34_4_reg_590[13]_i_5_n_0 ;
  wire \add_ln34_4_reg_590[17]_i_2_n_0 ;
  wire \add_ln34_4_reg_590[17]_i_3_n_0 ;
  wire \add_ln34_4_reg_590[17]_i_4_n_0 ;
  wire \add_ln34_4_reg_590[17]_i_5_n_0 ;
  wire \add_ln34_4_reg_590[21]_i_2_n_0 ;
  wire \add_ln34_4_reg_590[21]_i_3_n_0 ;
  wire \add_ln34_4_reg_590[21]_i_4_n_0 ;
  wire \add_ln34_4_reg_590[21]_i_5_n_0 ;
  wire \add_ln34_4_reg_590[24]_i_2_n_0 ;
  wire \add_ln34_4_reg_590[24]_i_3_n_0 ;
  wire \add_ln34_4_reg_590[24]_i_4_n_0 ;
  wire \add_ln34_4_reg_590[24]_i_5_n_0 ;
  wire \add_ln34_4_reg_590[5]_i_2_n_0 ;
  wire \add_ln34_4_reg_590[5]_i_3_n_0 ;
  wire \add_ln34_4_reg_590[5]_i_4_n_0 ;
  wire \add_ln34_4_reg_590[5]_i_5_n_0 ;
  wire \add_ln34_4_reg_590[9]_i_2_n_0 ;
  wire \add_ln34_4_reg_590[9]_i_3_n_0 ;
  wire \add_ln34_4_reg_590[9]_i_4_n_0 ;
  wire \add_ln34_4_reg_590[9]_i_5_n_0 ;
  wire \add_ln34_4_reg_590_reg[13]_i_1_n_0 ;
  wire \add_ln34_4_reg_590_reg[13]_i_1_n_1 ;
  wire \add_ln34_4_reg_590_reg[13]_i_1_n_2 ;
  wire \add_ln34_4_reg_590_reg[13]_i_1_n_3 ;
  wire \add_ln34_4_reg_590_reg[17]_i_1_n_0 ;
  wire \add_ln34_4_reg_590_reg[17]_i_1_n_1 ;
  wire \add_ln34_4_reg_590_reg[17]_i_1_n_2 ;
  wire \add_ln34_4_reg_590_reg[17]_i_1_n_3 ;
  wire \add_ln34_4_reg_590_reg[21]_i_1_n_0 ;
  wire \add_ln34_4_reg_590_reg[21]_i_1_n_1 ;
  wire \add_ln34_4_reg_590_reg[21]_i_1_n_2 ;
  wire \add_ln34_4_reg_590_reg[21]_i_1_n_3 ;
  wire [20:0]\add_ln34_4_reg_590_reg[24] ;
  wire \add_ln34_4_reg_590_reg[24]_i_1_n_2 ;
  wire \add_ln34_4_reg_590_reg[24]_i_1_n_3 ;
  wire \add_ln34_4_reg_590_reg[5]_i_1_n_0 ;
  wire \add_ln34_4_reg_590_reg[5]_i_1_n_1 ;
  wire \add_ln34_4_reg_590_reg[5]_i_1_n_2 ;
  wire \add_ln34_4_reg_590_reg[5]_i_1_n_3 ;
  wire \add_ln34_4_reg_590_reg[9]_i_1_n_0 ;
  wire \add_ln34_4_reg_590_reg[9]_i_1_n_1 ;
  wire \add_ln34_4_reg_590_reg[9]_i_1_n_2 ;
  wire \add_ln34_4_reg_590_reg[9]_i_1_n_3 ;
  wire ap_clk;
  wire ap_enable_reg_pp0_iter0;
  wire [15:0]p_reg_reg_0;
  wire p_reg_reg_n_100;
  wire p_reg_reg_n_101;
  wire p_reg_reg_n_102;
  wire p_reg_reg_n_103;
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
  wire [3:2]\NLW_add_ln34_4_reg_590_reg[24]_i_1_CO_UNCONNECTED ;
  wire [3:3]\NLW_add_ln34_4_reg_590_reg[24]_i_1_O_UNCONNECTED ;
  wire NLW_p_reg_reg_CARRYCASCOUT_UNCONNECTED;
  wire NLW_p_reg_reg_MULTSIGNOUT_UNCONNECTED;
  wire NLW_p_reg_reg_OVERFLOW_UNCONNECTED;
  wire NLW_p_reg_reg_PATTERNBDETECT_UNCONNECTED;
  wire NLW_p_reg_reg_PATTERNDETECT_UNCONNECTED;
  wire NLW_p_reg_reg_UNDERFLOW_UNCONNECTED;
  wire [17:0]NLW_p_reg_reg_BCOUT_UNCONNECTED;
  wire [3:0]NLW_p_reg_reg_CARRYOUT_UNCONNECTED;
  wire [47:25]NLW_p_reg_reg_P_UNCONNECTED;
  wire [47:0]NLW_p_reg_reg_PCOUT_UNCONNECTED;

  LUT2 #(
    .INIT(4'h6)) 
    \add_ln34_4_reg_590[13]_i_2 
       (.I0(\add_ln34_4_reg_590_reg[24] [11]),
        .I1(p_reg_reg_n_92),
        .O(\add_ln34_4_reg_590[13]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \add_ln34_4_reg_590[13]_i_3 
       (.I0(\add_ln34_4_reg_590_reg[24] [10]),
        .I1(p_reg_reg_n_93),
        .O(\add_ln34_4_reg_590[13]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \add_ln34_4_reg_590[13]_i_4 
       (.I0(\add_ln34_4_reg_590_reg[24] [9]),
        .I1(p_reg_reg_n_94),
        .O(\add_ln34_4_reg_590[13]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \add_ln34_4_reg_590[13]_i_5 
       (.I0(\add_ln34_4_reg_590_reg[24] [8]),
        .I1(p_reg_reg_n_95),
        .O(\add_ln34_4_reg_590[13]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \add_ln34_4_reg_590[17]_i_2 
       (.I0(\add_ln34_4_reg_590_reg[24] [15]),
        .I1(p_reg_reg_n_88),
        .O(\add_ln34_4_reg_590[17]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \add_ln34_4_reg_590[17]_i_3 
       (.I0(\add_ln34_4_reg_590_reg[24] [14]),
        .I1(p_reg_reg_n_89),
        .O(\add_ln34_4_reg_590[17]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \add_ln34_4_reg_590[17]_i_4 
       (.I0(\add_ln34_4_reg_590_reg[24] [13]),
        .I1(p_reg_reg_n_90),
        .O(\add_ln34_4_reg_590[17]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \add_ln34_4_reg_590[17]_i_5 
       (.I0(\add_ln34_4_reg_590_reg[24] [12]),
        .I1(p_reg_reg_n_91),
        .O(\add_ln34_4_reg_590[17]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \add_ln34_4_reg_590[21]_i_2 
       (.I0(\add_ln34_4_reg_590_reg[24] [19]),
        .I1(p_reg_reg_n_84),
        .O(\add_ln34_4_reg_590[21]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \add_ln34_4_reg_590[21]_i_3 
       (.I0(\add_ln34_4_reg_590_reg[24] [18]),
        .I1(p_reg_reg_n_85),
        .O(\add_ln34_4_reg_590[21]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \add_ln34_4_reg_590[21]_i_4 
       (.I0(\add_ln34_4_reg_590_reg[24] [17]),
        .I1(p_reg_reg_n_86),
        .O(\add_ln34_4_reg_590[21]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \add_ln34_4_reg_590[21]_i_5 
       (.I0(\add_ln34_4_reg_590_reg[24] [16]),
        .I1(p_reg_reg_n_87),
        .O(\add_ln34_4_reg_590[21]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \add_ln34_4_reg_590[24]_i_2 
       (.I0(p_reg_reg_n_83),
        .O(\add_ln34_4_reg_590[24]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \add_ln34_4_reg_590[24]_i_3 
       (.I0(p_reg_reg_n_82),
        .I1(p_reg_reg_n_81),
        .O(\add_ln34_4_reg_590[24]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \add_ln34_4_reg_590[24]_i_4 
       (.I0(p_reg_reg_n_83),
        .I1(p_reg_reg_n_82),
        .O(\add_ln34_4_reg_590[24]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \add_ln34_4_reg_590[24]_i_5 
       (.I0(p_reg_reg_n_83),
        .I1(\add_ln34_4_reg_590_reg[24] [20]),
        .O(\add_ln34_4_reg_590[24]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \add_ln34_4_reg_590[5]_i_2 
       (.I0(\add_ln34_4_reg_590_reg[24] [3]),
        .I1(p_reg_reg_n_100),
        .O(\add_ln34_4_reg_590[5]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \add_ln34_4_reg_590[5]_i_3 
       (.I0(\add_ln34_4_reg_590_reg[24] [2]),
        .I1(p_reg_reg_n_101),
        .O(\add_ln34_4_reg_590[5]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \add_ln34_4_reg_590[5]_i_4 
       (.I0(\add_ln34_4_reg_590_reg[24] [1]),
        .I1(p_reg_reg_n_102),
        .O(\add_ln34_4_reg_590[5]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \add_ln34_4_reg_590[5]_i_5 
       (.I0(\add_ln34_4_reg_590_reg[24] [0]),
        .I1(p_reg_reg_n_103),
        .O(\add_ln34_4_reg_590[5]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \add_ln34_4_reg_590[9]_i_2 
       (.I0(\add_ln34_4_reg_590_reg[24] [7]),
        .I1(p_reg_reg_n_96),
        .O(\add_ln34_4_reg_590[9]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \add_ln34_4_reg_590[9]_i_3 
       (.I0(\add_ln34_4_reg_590_reg[24] [6]),
        .I1(p_reg_reg_n_97),
        .O(\add_ln34_4_reg_590[9]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \add_ln34_4_reg_590[9]_i_4 
       (.I0(\add_ln34_4_reg_590_reg[24] [5]),
        .I1(p_reg_reg_n_98),
        .O(\add_ln34_4_reg_590[9]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \add_ln34_4_reg_590[9]_i_5 
       (.I0(\add_ln34_4_reg_590_reg[24] [4]),
        .I1(p_reg_reg_n_99),
        .O(\add_ln34_4_reg_590[9]_i_5_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \add_ln34_4_reg_590_reg[13]_i_1 
       (.CI(\add_ln34_4_reg_590_reg[9]_i_1_n_0 ),
        .CO({\add_ln34_4_reg_590_reg[13]_i_1_n_0 ,\add_ln34_4_reg_590_reg[13]_i_1_n_1 ,\add_ln34_4_reg_590_reg[13]_i_1_n_2 ,\add_ln34_4_reg_590_reg[13]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(\add_ln34_4_reg_590_reg[24] [11:8]),
        .O(D[13:10]),
        .S({\add_ln34_4_reg_590[13]_i_2_n_0 ,\add_ln34_4_reg_590[13]_i_3_n_0 ,\add_ln34_4_reg_590[13]_i_4_n_0 ,\add_ln34_4_reg_590[13]_i_5_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \add_ln34_4_reg_590_reg[17]_i_1 
       (.CI(\add_ln34_4_reg_590_reg[13]_i_1_n_0 ),
        .CO({\add_ln34_4_reg_590_reg[17]_i_1_n_0 ,\add_ln34_4_reg_590_reg[17]_i_1_n_1 ,\add_ln34_4_reg_590_reg[17]_i_1_n_2 ,\add_ln34_4_reg_590_reg[17]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(\add_ln34_4_reg_590_reg[24] [15:12]),
        .O(D[17:14]),
        .S({\add_ln34_4_reg_590[17]_i_2_n_0 ,\add_ln34_4_reg_590[17]_i_3_n_0 ,\add_ln34_4_reg_590[17]_i_4_n_0 ,\add_ln34_4_reg_590[17]_i_5_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \add_ln34_4_reg_590_reg[21]_i_1 
       (.CI(\add_ln34_4_reg_590_reg[17]_i_1_n_0 ),
        .CO({\add_ln34_4_reg_590_reg[21]_i_1_n_0 ,\add_ln34_4_reg_590_reg[21]_i_1_n_1 ,\add_ln34_4_reg_590_reg[21]_i_1_n_2 ,\add_ln34_4_reg_590_reg[21]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(\add_ln34_4_reg_590_reg[24] [19:16]),
        .O(D[21:18]),
        .S({\add_ln34_4_reg_590[21]_i_2_n_0 ,\add_ln34_4_reg_590[21]_i_3_n_0 ,\add_ln34_4_reg_590[21]_i_4_n_0 ,\add_ln34_4_reg_590[21]_i_5_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \add_ln34_4_reg_590_reg[24]_i_1 
       (.CI(\add_ln34_4_reg_590_reg[21]_i_1_n_0 ),
        .CO({\NLW_add_ln34_4_reg_590_reg[24]_i_1_CO_UNCONNECTED [3:2],\add_ln34_4_reg_590_reg[24]_i_1_n_2 ,\add_ln34_4_reg_590_reg[24]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,p_reg_reg_n_83,\add_ln34_4_reg_590[24]_i_2_n_0 }),
        .O({\NLW_add_ln34_4_reg_590_reg[24]_i_1_O_UNCONNECTED [3],D[24:22]}),
        .S({1'b0,\add_ln34_4_reg_590[24]_i_3_n_0 ,\add_ln34_4_reg_590[24]_i_4_n_0 ,\add_ln34_4_reg_590[24]_i_5_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \add_ln34_4_reg_590_reg[5]_i_1 
       (.CI(1'b0),
        .CO({\add_ln34_4_reg_590_reg[5]_i_1_n_0 ,\add_ln34_4_reg_590_reg[5]_i_1_n_1 ,\add_ln34_4_reg_590_reg[5]_i_1_n_2 ,\add_ln34_4_reg_590_reg[5]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(\add_ln34_4_reg_590_reg[24] [3:0]),
        .O(D[5:2]),
        .S({\add_ln34_4_reg_590[5]_i_2_n_0 ,\add_ln34_4_reg_590[5]_i_3_n_0 ,\add_ln34_4_reg_590[5]_i_4_n_0 ,\add_ln34_4_reg_590[5]_i_5_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \add_ln34_4_reg_590_reg[9]_i_1 
       (.CI(\add_ln34_4_reg_590_reg[5]_i_1_n_0 ),
        .CO({\add_ln34_4_reg_590_reg[9]_i_1_n_0 ,\add_ln34_4_reg_590_reg[9]_i_1_n_1 ,\add_ln34_4_reg_590_reg[9]_i_1_n_2 ,\add_ln34_4_reg_590_reg[9]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(\add_ln34_4_reg_590_reg[24] [7:4]),
        .O(D[9:6]),
        .S({\add_ln34_4_reg_590[9]_i_2_n_0 ,\add_ln34_4_reg_590[9]_i_3_n_0 ,\add_ln34_4_reg_590[9]_i_4_n_0 ,\add_ln34_4_reg_590[9]_i_5_n_0 }));
  DSP48E1 #(
    .ACASCREG(1),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(2),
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
       (.A({p_reg_reg_0[15],p_reg_reg_0[15],p_reg_reg_0[15],p_reg_reg_0[15],p_reg_reg_0[15],p_reg_reg_0[15],p_reg_reg_0[15],p_reg_reg_0[15],p_reg_reg_0[15],p_reg_reg_0[15],p_reg_reg_0[15],p_reg_reg_0[15],p_reg_reg_0[15],p_reg_reg_0[15],p_reg_reg_0}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(ACOUT),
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
        .CEA1(ap_enable_reg_pp0_iter0),
        .CEA2(1'b1),
        .CEAD(1'b1),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b1),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b1),
        .CEINMODE(1'b0),
        .CEM(1'b1),
        .CEP(1'b1),
        .CLK(ap_clk),
        .D({Q[15],Q[15],Q[15],Q[15],Q[15],Q[15],Q[15],Q[15],Q[15],Q}),
        .INMODE({1'b0,1'b0,1'b1,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_p_reg_reg_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_p_reg_reg_OVERFLOW_UNCONNECTED),
        .P({NLW_p_reg_reg_P_UNCONNECTED[47:25],p_reg_reg_n_81,p_reg_reg_n_82,p_reg_reg_n_83,p_reg_reg_n_84,p_reg_reg_n_85,p_reg_reg_n_86,p_reg_reg_n_87,p_reg_reg_n_88,p_reg_reg_n_89,p_reg_reg_n_90,p_reg_reg_n_91,p_reg_reg_n_92,p_reg_reg_n_93,p_reg_reg_n_94,p_reg_reg_n_95,p_reg_reg_n_96,p_reg_reg_n_97,p_reg_reg_n_98,p_reg_reg_n_99,p_reg_reg_n_100,p_reg_reg_n_101,p_reg_reg_n_102,p_reg_reg_n_103,D[1:0]}),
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

(* ORIG_REF_NAME = "fir_filter_ama_addmuladd_17s_17s_8ns_25s_26_4_1" *) 
module design_1_fir_filter_0_1_fir_filter_ama_addmuladd_17s_17s_8ns_25s_26_4_1
   (D,
    ap_clk,
    P,
    Q,
    p_reg_reg,
    p_reg_reg_0,
    p_reg_reg_1);
  output [25:0]D;
  input ap_clk;
  input [24:0]P;
  input [15:0]Q;
  input [15:0]p_reg_reg;
  input [15:0]p_reg_reg_0;
  input [15:0]p_reg_reg_1;

  wire [25:0]D;
  wire [24:0]P;
  wire [15:0]Q;
  wire ap_clk;
  wire [15:0]p_reg_reg;
  wire [15:0]p_reg_reg_0;
  wire [15:0]p_reg_reg_1;

  design_1_fir_filter_0_1_fir_filter_ama_addmuladd_17s_17s_8ns_25s_26_4_1_DSP48_0 fir_filter_ama_addmuladd_17s_17s_8ns_25s_26_4_1_DSP48_0_U
       (.D(D),
        .P(P),
        .Q(Q),
        .ap_clk(ap_clk),
        .p_reg_reg_0(p_reg_reg),
        .p_reg_reg_1(p_reg_reg_0),
        .p_reg_reg_2(p_reg_reg_1));
endmodule

(* ORIG_REF_NAME = "fir_filter_ama_addmuladd_17s_17s_8ns_25s_26_4_1_DSP48_0" *) 
module design_1_fir_filter_0_1_fir_filter_ama_addmuladd_17s_17s_8ns_25s_26_4_1_DSP48_0
   (D,
    ap_clk,
    P,
    Q,
    p_reg_reg_0,
    p_reg_reg_1,
    p_reg_reg_2);
  output [25:0]D;
  input ap_clk;
  input [24:0]P;
  input [15:0]Q;
  input [15:0]p_reg_reg_0;
  input [15:0]p_reg_reg_1;
  input [15:0]p_reg_reg_2;

  wire [25:0]D;
  wire [24:0]P;
  wire [15:0]Q;
  wire ap_clk;
  wire [15:0]p_reg_reg_0;
  wire [15:0]p_reg_reg_1;
  wire [15:0]p_reg_reg_2;
  wire p_reg_reg_i_10__0_n_0;
  wire p_reg_reg_i_10__0_n_1;
  wire p_reg_reg_i_10__0_n_2;
  wire p_reg_reg_i_10__0_n_3;
  wire p_reg_reg_i_11__0_n_0;
  wire p_reg_reg_i_12__0_n_0;
  wire p_reg_reg_i_13__0_n_0;
  wire p_reg_reg_i_14__0_n_0;
  wire p_reg_reg_i_15__0_n_0;
  wire p_reg_reg_i_16__0_n_0;
  wire p_reg_reg_i_17__0_n_0;
  wire p_reg_reg_i_18__0_n_0;
  wire p_reg_reg_i_19__0_n_0;
  wire p_reg_reg_i_20__0_n_0;
  wire p_reg_reg_i_21__0_n_0;
  wire p_reg_reg_i_22__0_n_0;
  wire p_reg_reg_i_23__0_n_0;
  wire p_reg_reg_i_24_n_0;
  wire p_reg_reg_i_25_n_0;
  wire p_reg_reg_i_26_n_0;
  wire p_reg_reg_i_27_n_0;
  wire p_reg_reg_i_28_n_0;
  wire p_reg_reg_i_29_n_0;
  wire p_reg_reg_i_2__0_n_0;
  wire p_reg_reg_i_2__0_n_1;
  wire p_reg_reg_i_2__0_n_2;
  wire p_reg_reg_i_2__0_n_3;
  wire p_reg_reg_i_30_n_0;
  wire p_reg_reg_i_31_n_0;
  wire p_reg_reg_i_32_n_0;
  wire p_reg_reg_i_33_n_0;
  wire p_reg_reg_i_34_n_0;
  wire p_reg_reg_i_35_n_0;
  wire p_reg_reg_i_36_n_0;
  wire p_reg_reg_i_37_n_0;
  wire p_reg_reg_i_38_n_0;
  wire p_reg_reg_i_39_n_0;
  wire p_reg_reg_i_3__0_n_0;
  wire p_reg_reg_i_3__0_n_1;
  wire p_reg_reg_i_3__0_n_2;
  wire p_reg_reg_i_3__0_n_3;
  wire p_reg_reg_i_40_n_0;
  wire p_reg_reg_i_41_n_0;
  wire p_reg_reg_i_42_n_0;
  wire p_reg_reg_i_43_n_0;
  wire p_reg_reg_i_44_n_0;
  wire p_reg_reg_i_4__0_n_0;
  wire p_reg_reg_i_4__0_n_1;
  wire p_reg_reg_i_4__0_n_2;
  wire p_reg_reg_i_4__0_n_3;
  wire p_reg_reg_i_5__0_n_0;
  wire p_reg_reg_i_5__0_n_1;
  wire p_reg_reg_i_5__0_n_2;
  wire p_reg_reg_i_5__0_n_3;
  wire p_reg_reg_i_7_n_0;
  wire p_reg_reg_i_7_n_1;
  wire p_reg_reg_i_7_n_2;
  wire p_reg_reg_i_7_n_3;
  wire p_reg_reg_i_8_n_0;
  wire p_reg_reg_i_8_n_1;
  wire p_reg_reg_i_8_n_2;
  wire p_reg_reg_i_8_n_3;
  wire p_reg_reg_i_9__0_n_0;
  wire p_reg_reg_i_9__0_n_1;
  wire p_reg_reg_i_9__0_n_2;
  wire p_reg_reg_i_9__0_n_3;
  wire [16:0]tmp16_fu_321_p2;
  wire [16:0]tmp17_fu_327_p2;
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
  wire [3:0]NLW_p_reg_reg_i_1__0_CO_UNCONNECTED;
  wire [3:1]NLW_p_reg_reg_i_1__0_O_UNCONNECTED;
  wire [3:0]NLW_p_reg_reg_i_6__0_CO_UNCONNECTED;
  wire [3:1]NLW_p_reg_reg_i_6__0_O_UNCONNECTED;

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
       (.A({tmp16_fu_321_p2[16],tmp16_fu_321_p2[16],tmp16_fu_321_p2[16],tmp16_fu_321_p2[16],tmp16_fu_321_p2[16],tmp16_fu_321_p2[16],tmp16_fu_321_p2[16],tmp16_fu_321_p2[16],tmp16_fu_321_p2[16],tmp16_fu_321_p2[16],tmp16_fu_321_p2[16],tmp16_fu_321_p2[16],tmp16_fu_321_p2[16],tmp16_fu_321_p2}),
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
        .CEA2(1'b1),
        .CEAD(1'b1),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b1),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b1),
        .CEINMODE(1'b0),
        .CEM(1'b1),
        .CEP(1'b1),
        .CLK(ap_clk),
        .D({tmp17_fu_327_p2[16],tmp17_fu_327_p2[16],tmp17_fu_327_p2[16],tmp17_fu_327_p2[16],tmp17_fu_327_p2[16],tmp17_fu_327_p2[16],tmp17_fu_327_p2[16],tmp17_fu_327_p2[16],tmp17_fu_327_p2}),
        .INMODE({1'b0,1'b0,1'b1,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(NLW_p_reg_reg_MULTSIGNOUT_UNCONNECTED),
        .OPMODE({1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(NLW_p_reg_reg_OVERFLOW_UNCONNECTED),
        .P({NLW_p_reg_reg_P_UNCONNECTED[47:26],D}),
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
  CARRY4 p_reg_reg_i_10__0
       (.CI(1'b0),
        .CO({p_reg_reg_i_10__0_n_0,p_reg_reg_i_10__0_n_1,p_reg_reg_i_10__0_n_2,p_reg_reg_i_10__0_n_3}),
        .CYINIT(1'b0),
        .DI(p_reg_reg_1[3:0]),
        .O(tmp16_fu_321_p2[3:0]),
        .S({p_reg_reg_i_41_n_0,p_reg_reg_i_42_n_0,p_reg_reg_i_43_n_0,p_reg_reg_i_44_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    p_reg_reg_i_11__0
       (.I0(Q[15]),
        .O(p_reg_reg_i_11__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_12__0
       (.I0(Q[15]),
        .I1(p_reg_reg_0[15]),
        .O(p_reg_reg_i_12__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_13__0
       (.I0(Q[14]),
        .I1(p_reg_reg_0[14]),
        .O(p_reg_reg_i_13__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_14__0
       (.I0(Q[13]),
        .I1(p_reg_reg_0[13]),
        .O(p_reg_reg_i_14__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_15__0
       (.I0(Q[12]),
        .I1(p_reg_reg_0[12]),
        .O(p_reg_reg_i_15__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_16__0
       (.I0(Q[11]),
        .I1(p_reg_reg_0[11]),
        .O(p_reg_reg_i_16__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_17__0
       (.I0(Q[10]),
        .I1(p_reg_reg_0[10]),
        .O(p_reg_reg_i_17__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_18__0
       (.I0(Q[9]),
        .I1(p_reg_reg_0[9]),
        .O(p_reg_reg_i_18__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_19__0
       (.I0(Q[8]),
        .I1(p_reg_reg_0[8]),
        .O(p_reg_reg_i_19__0_n_0));
  CARRY4 p_reg_reg_i_1__0
       (.CI(p_reg_reg_i_2__0_n_0),
        .CO(NLW_p_reg_reg_i_1__0_CO_UNCONNECTED[3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_p_reg_reg_i_1__0_O_UNCONNECTED[3:1],tmp17_fu_327_p2[16]}),
        .S({1'b0,1'b0,1'b0,1'b1}));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_20__0
       (.I0(Q[7]),
        .I1(p_reg_reg_0[7]),
        .O(p_reg_reg_i_20__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_21__0
       (.I0(Q[6]),
        .I1(p_reg_reg_0[6]),
        .O(p_reg_reg_i_21__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_22__0
       (.I0(Q[5]),
        .I1(p_reg_reg_0[5]),
        .O(p_reg_reg_i_22__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_23__0
       (.I0(Q[4]),
        .I1(p_reg_reg_0[4]),
        .O(p_reg_reg_i_23__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_24
       (.I0(Q[3]),
        .I1(p_reg_reg_0[3]),
        .O(p_reg_reg_i_24_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_25
       (.I0(Q[2]),
        .I1(p_reg_reg_0[2]),
        .O(p_reg_reg_i_25_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_26
       (.I0(Q[1]),
        .I1(p_reg_reg_0[1]),
        .O(p_reg_reg_i_26_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_27
       (.I0(Q[0]),
        .I1(p_reg_reg_0[0]),
        .O(p_reg_reg_i_27_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    p_reg_reg_i_28
       (.I0(p_reg_reg_1[15]),
        .O(p_reg_reg_i_28_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_29
       (.I0(p_reg_reg_1[15]),
        .I1(p_reg_reg_2[15]),
        .O(p_reg_reg_i_29_n_0));
  CARRY4 p_reg_reg_i_2__0
       (.CI(p_reg_reg_i_3__0_n_0),
        .CO({p_reg_reg_i_2__0_n_0,p_reg_reg_i_2__0_n_1,p_reg_reg_i_2__0_n_2,p_reg_reg_i_2__0_n_3}),
        .CYINIT(1'b0),
        .DI({p_reg_reg_i_11__0_n_0,Q[14:12]}),
        .O(tmp17_fu_327_p2[15:12]),
        .S({p_reg_reg_i_12__0_n_0,p_reg_reg_i_13__0_n_0,p_reg_reg_i_14__0_n_0,p_reg_reg_i_15__0_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_30
       (.I0(p_reg_reg_1[14]),
        .I1(p_reg_reg_2[14]),
        .O(p_reg_reg_i_30_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_31
       (.I0(p_reg_reg_1[13]),
        .I1(p_reg_reg_2[13]),
        .O(p_reg_reg_i_31_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_32
       (.I0(p_reg_reg_1[12]),
        .I1(p_reg_reg_2[12]),
        .O(p_reg_reg_i_32_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_33
       (.I0(p_reg_reg_1[11]),
        .I1(p_reg_reg_2[11]),
        .O(p_reg_reg_i_33_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_34
       (.I0(p_reg_reg_1[10]),
        .I1(p_reg_reg_2[10]),
        .O(p_reg_reg_i_34_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_35
       (.I0(p_reg_reg_1[9]),
        .I1(p_reg_reg_2[9]),
        .O(p_reg_reg_i_35_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_36
       (.I0(p_reg_reg_1[8]),
        .I1(p_reg_reg_2[8]),
        .O(p_reg_reg_i_36_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_37
       (.I0(p_reg_reg_1[7]),
        .I1(p_reg_reg_2[7]),
        .O(p_reg_reg_i_37_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_38
       (.I0(p_reg_reg_1[6]),
        .I1(p_reg_reg_2[6]),
        .O(p_reg_reg_i_38_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_39
       (.I0(p_reg_reg_1[5]),
        .I1(p_reg_reg_2[5]),
        .O(p_reg_reg_i_39_n_0));
  CARRY4 p_reg_reg_i_3__0
       (.CI(p_reg_reg_i_4__0_n_0),
        .CO({p_reg_reg_i_3__0_n_0,p_reg_reg_i_3__0_n_1,p_reg_reg_i_3__0_n_2,p_reg_reg_i_3__0_n_3}),
        .CYINIT(1'b0),
        .DI(Q[11:8]),
        .O(tmp17_fu_327_p2[11:8]),
        .S({p_reg_reg_i_16__0_n_0,p_reg_reg_i_17__0_n_0,p_reg_reg_i_18__0_n_0,p_reg_reg_i_19__0_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_40
       (.I0(p_reg_reg_1[4]),
        .I1(p_reg_reg_2[4]),
        .O(p_reg_reg_i_40_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_41
       (.I0(p_reg_reg_1[3]),
        .I1(p_reg_reg_2[3]),
        .O(p_reg_reg_i_41_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_42
       (.I0(p_reg_reg_1[2]),
        .I1(p_reg_reg_2[2]),
        .O(p_reg_reg_i_42_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_43
       (.I0(p_reg_reg_1[1]),
        .I1(p_reg_reg_2[1]),
        .O(p_reg_reg_i_43_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_reg_reg_i_44
       (.I0(p_reg_reg_1[0]),
        .I1(p_reg_reg_2[0]),
        .O(p_reg_reg_i_44_n_0));
  CARRY4 p_reg_reg_i_4__0
       (.CI(p_reg_reg_i_5__0_n_0),
        .CO({p_reg_reg_i_4__0_n_0,p_reg_reg_i_4__0_n_1,p_reg_reg_i_4__0_n_2,p_reg_reg_i_4__0_n_3}),
        .CYINIT(1'b0),
        .DI(Q[7:4]),
        .O(tmp17_fu_327_p2[7:4]),
        .S({p_reg_reg_i_20__0_n_0,p_reg_reg_i_21__0_n_0,p_reg_reg_i_22__0_n_0,p_reg_reg_i_23__0_n_0}));
  CARRY4 p_reg_reg_i_5__0
       (.CI(1'b0),
        .CO({p_reg_reg_i_5__0_n_0,p_reg_reg_i_5__0_n_1,p_reg_reg_i_5__0_n_2,p_reg_reg_i_5__0_n_3}),
        .CYINIT(1'b0),
        .DI(Q[3:0]),
        .O(tmp17_fu_327_p2[3:0]),
        .S({p_reg_reg_i_24_n_0,p_reg_reg_i_25_n_0,p_reg_reg_i_26_n_0,p_reg_reg_i_27_n_0}));
  CARRY4 p_reg_reg_i_6__0
       (.CI(p_reg_reg_i_7_n_0),
        .CO(NLW_p_reg_reg_i_6__0_CO_UNCONNECTED[3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_p_reg_reg_i_6__0_O_UNCONNECTED[3:1],tmp16_fu_321_p2[16]}),
        .S({1'b0,1'b0,1'b0,1'b1}));
  CARRY4 p_reg_reg_i_7
       (.CI(p_reg_reg_i_8_n_0),
        .CO({p_reg_reg_i_7_n_0,p_reg_reg_i_7_n_1,p_reg_reg_i_7_n_2,p_reg_reg_i_7_n_3}),
        .CYINIT(1'b0),
        .DI({p_reg_reg_i_28_n_0,p_reg_reg_1[14:12]}),
        .O(tmp16_fu_321_p2[15:12]),
        .S({p_reg_reg_i_29_n_0,p_reg_reg_i_30_n_0,p_reg_reg_i_31_n_0,p_reg_reg_i_32_n_0}));
  CARRY4 p_reg_reg_i_8
       (.CI(p_reg_reg_i_9__0_n_0),
        .CO({p_reg_reg_i_8_n_0,p_reg_reg_i_8_n_1,p_reg_reg_i_8_n_2,p_reg_reg_i_8_n_3}),
        .CYINIT(1'b0),
        .DI(p_reg_reg_1[11:8]),
        .O(tmp16_fu_321_p2[11:8]),
        .S({p_reg_reg_i_33_n_0,p_reg_reg_i_34_n_0,p_reg_reg_i_35_n_0,p_reg_reg_i_36_n_0}));
  CARRY4 p_reg_reg_i_9__0
       (.CI(p_reg_reg_i_10__0_n_0),
        .CO({p_reg_reg_i_9__0_n_0,p_reg_reg_i_9__0_n_1,p_reg_reg_i_9__0_n_2,p_reg_reg_i_9__0_n_3}),
        .CYINIT(1'b0),
        .DI(p_reg_reg_1[7:4]),
        .O(tmp16_fu_321_p2[7:4]),
        .S({p_reg_reg_i_37_n_0,p_reg_reg_i_38_n_0,p_reg_reg_i_39_n_0,p_reg_reg_i_40_n_0}));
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
