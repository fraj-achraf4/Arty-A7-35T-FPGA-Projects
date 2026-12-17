-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
-- Date        : Wed May 13 12:05:21 2026
-- Host        : DESKTOP-2F8F5S8 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/project_test_vivado/projet_hls/fir_system/fir_system.gen/sources_1/bd/design_1/ip/design_1_fir_filter_0_1/design_1_fir_filter_0_1_sim_netlist.vhdl
-- Design      : design_1_fir_filter_0_1
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7a35ticsg324-1L
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_fir_filter_0_1_fir_filter_CTRL_s_axi is
  port (
    SR : out STD_LOGIC_VECTOR ( 0 to 0 );
    interrupt : out STD_LOGIC;
    ap_enable_reg_pp0_iter0 : out STD_LOGIC;
    \int_x_reg[15]_0\ : out STD_LOGIC_VECTOR ( 15 downto 0 );
    s_axi_CTRL_BVALID : out STD_LOGIC;
    \FSM_onehot_wstate_reg[2]_0\ : out STD_LOGIC;
    \FSM_onehot_wstate_reg[1]_0\ : out STD_LOGIC;
    s_axi_CTRL_RVALID : out STD_LOGIC;
    \FSM_onehot_rstate_reg[1]_0\ : out STD_LOGIC;
    s_axi_CTRL_RDATA : out STD_LOGIC_VECTOR ( 15 downto 0 );
    O13 : out STD_LOGIC_VECTOR ( 16 downto 0 );
    ap_clk : in STD_LOGIC;
    ap_rst_n : in STD_LOGIC;
    s_axi_CTRL_WDATA : in STD_LOGIC_VECTOR ( 15 downto 0 );
    s_axi_CTRL_WSTRB : in STD_LOGIC_VECTOR ( 1 downto 0 );
    ap_enable_reg_pp0_iter5 : in STD_LOGIC;
    s_axi_CTRL_ARADDR : in STD_LOGIC_VECTOR ( 4 downto 0 );
    Q : in STD_LOGIC_VECTOR ( 25 downto 0 );
    \int_y_reg[15]_0\ : in STD_LOGIC_VECTOR ( 24 downto 0 );
    \tmp14_reg_559_reg[15]\ : in STD_LOGIC_VECTOR ( 15 downto 0 );
    s_axi_CTRL_AWADDR : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_CTRL_AWVALID : in STD_LOGIC;
    s_axi_CTRL_ARVALID : in STD_LOGIC;
    s_axi_CTRL_RREADY : in STD_LOGIC;
    s_axi_CTRL_WVALID : in STD_LOGIC;
    s_axi_CTRL_BREADY : in STD_LOGIC;
    ap_enable_reg_pp0_iter1 : in STD_LOGIC;
    ap_enable_reg_pp0_iter3 : in STD_LOGIC;
    E : in STD_LOGIC_VECTOR ( 0 to 0 );
    ap_enable_reg_pp0_iter2 : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_fir_filter_0_1_fir_filter_CTRL_s_axi : entity is "fir_filter_CTRL_s_axi";
end design_1_fir_filter_0_1_fir_filter_CTRL_s_axi;

architecture STRUCTURE of design_1_fir_filter_0_1_fir_filter_CTRL_s_axi is
  signal \FSM_onehot_rstate[1]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_rstate[2]_i_1_n_0\ : STD_LOGIC;
  signal \^fsm_onehot_rstate_reg[1]_0\ : STD_LOGIC;
  signal \FSM_onehot_wstate[1]_i_2_n_0\ : STD_LOGIC;
  signal \FSM_onehot_wstate[2]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_wstate[3]_i_1_n_0\ : STD_LOGIC;
  signal \^fsm_onehot_wstate_reg[1]_0\ : STD_LOGIC;
  signal \^fsm_onehot_wstate_reg[2]_0\ : STD_LOGIC;
  signal \^sr\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \^ap_enable_reg_pp0_iter0\ : STD_LOGIC;
  signal ap_idle : STD_LOGIC;
  signal ar_hs : STD_LOGIC;
  signal auto_restart_status_i_1_n_0 : STD_LOGIC;
  signal auto_restart_status_reg_n_0 : STD_LOGIC;
  signal int_ap_ready : STD_LOGIC;
  signal int_ap_ready_i_1_n_0 : STD_LOGIC;
  signal int_ap_ready_i_2_n_0 : STD_LOGIC;
  signal int_ap_start1 : STD_LOGIC;
  signal int_ap_start_i_1_n_0 : STD_LOGIC;
  signal int_auto_restart_i_1_n_0 : STD_LOGIC;
  signal int_gie_i_1_n_0 : STD_LOGIC;
  signal int_gie_i_2_n_0 : STD_LOGIC;
  signal int_gie_reg_n_0 : STD_LOGIC;
  signal int_ier10_out : STD_LOGIC;
  signal \int_ier[0]_i_1_n_0\ : STD_LOGIC;
  signal \int_ier[1]_i_1_n_0\ : STD_LOGIC;
  signal \int_ier_reg_n_0_[0]\ : STD_LOGIC;
  signal \int_ier_reg_n_0_[1]\ : STD_LOGIC;
  signal int_interrupt0 : STD_LOGIC;
  signal int_isr7_out : STD_LOGIC;
  signal \int_isr[0]_i_1_n_0\ : STD_LOGIC;
  signal \int_isr[1]_i_1_n_0\ : STD_LOGIC;
  signal \int_isr_reg_n_0_[0]\ : STD_LOGIC;
  signal \int_isr_reg_n_0_[1]\ : STD_LOGIC;
  signal int_task_ap_done : STD_LOGIC;
  signal int_task_ap_done_i_1_n_0 : STD_LOGIC;
  signal int_task_ap_done_i_2_n_0 : STD_LOGIC;
  signal \int_x[0]_i_1_n_0\ : STD_LOGIC;
  signal \int_x[10]_i_1_n_0\ : STD_LOGIC;
  signal \int_x[11]_i_1_n_0\ : STD_LOGIC;
  signal \int_x[12]_i_1_n_0\ : STD_LOGIC;
  signal \int_x[13]_i_1_n_0\ : STD_LOGIC;
  signal \int_x[14]_i_1_n_0\ : STD_LOGIC;
  signal \int_x[15]_i_1_n_0\ : STD_LOGIC;
  signal \int_x[15]_i_2_n_0\ : STD_LOGIC;
  signal \int_x[1]_i_1_n_0\ : STD_LOGIC;
  signal \int_x[2]_i_1_n_0\ : STD_LOGIC;
  signal \int_x[3]_i_1_n_0\ : STD_LOGIC;
  signal \int_x[4]_i_1_n_0\ : STD_LOGIC;
  signal \int_x[5]_i_1_n_0\ : STD_LOGIC;
  signal \int_x[6]_i_1_n_0\ : STD_LOGIC;
  signal \int_x[7]_i_1_n_0\ : STD_LOGIC;
  signal \int_x[8]_i_1_n_0\ : STD_LOGIC;
  signal \int_x[9]_i_1_n_0\ : STD_LOGIC;
  signal \^int_x_reg[15]_0\ : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal int_y : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \int_y[13]_i_2_n_0\ : STD_LOGIC;
  signal \int_y[13]_i_3_n_0\ : STD_LOGIC;
  signal \int_y[13]_i_4_n_0\ : STD_LOGIC;
  signal \int_y[13]_i_5_n_0\ : STD_LOGIC;
  signal \int_y[15]_i_2_n_0\ : STD_LOGIC;
  signal \int_y[15]_i_3_n_0\ : STD_LOGIC;
  signal \int_y[15]_i_4_n_0\ : STD_LOGIC;
  signal \int_y[1]_i_10_n_0\ : STD_LOGIC;
  signal \int_y[1]_i_11_n_0\ : STD_LOGIC;
  signal \int_y[1]_i_12_n_0\ : STD_LOGIC;
  signal \int_y[1]_i_13_n_0\ : STD_LOGIC;
  signal \int_y[1]_i_14_n_0\ : STD_LOGIC;
  signal \int_y[1]_i_15_n_0\ : STD_LOGIC;
  signal \int_y[1]_i_3_n_0\ : STD_LOGIC;
  signal \int_y[1]_i_4_n_0\ : STD_LOGIC;
  signal \int_y[1]_i_5_n_0\ : STD_LOGIC;
  signal \int_y[1]_i_6_n_0\ : STD_LOGIC;
  signal \int_y[1]_i_8_n_0\ : STD_LOGIC;
  signal \int_y[1]_i_9_n_0\ : STD_LOGIC;
  signal \int_y[5]_i_2_n_0\ : STD_LOGIC;
  signal \int_y[5]_i_3_n_0\ : STD_LOGIC;
  signal \int_y[5]_i_4_n_0\ : STD_LOGIC;
  signal \int_y[5]_i_5_n_0\ : STD_LOGIC;
  signal \int_y[9]_i_2_n_0\ : STD_LOGIC;
  signal \int_y[9]_i_3_n_0\ : STD_LOGIC;
  signal \int_y[9]_i_4_n_0\ : STD_LOGIC;
  signal \int_y[9]_i_5_n_0\ : STD_LOGIC;
  signal int_y_ap_vld : STD_LOGIC;
  signal int_y_ap_vld_i_1_n_0 : STD_LOGIC;
  signal int_y_ap_vld_i_2_n_0 : STD_LOGIC;
  signal \int_y_reg[13]_i_1_n_0\ : STD_LOGIC;
  signal \int_y_reg[13]_i_1_n_1\ : STD_LOGIC;
  signal \int_y_reg[13]_i_1_n_2\ : STD_LOGIC;
  signal \int_y_reg[13]_i_1_n_3\ : STD_LOGIC;
  signal \int_y_reg[15]_i_1_n_3\ : STD_LOGIC;
  signal \int_y_reg[1]_i_1_n_0\ : STD_LOGIC;
  signal \int_y_reg[1]_i_1_n_1\ : STD_LOGIC;
  signal \int_y_reg[1]_i_1_n_2\ : STD_LOGIC;
  signal \int_y_reg[1]_i_1_n_3\ : STD_LOGIC;
  signal \int_y_reg[1]_i_2_n_0\ : STD_LOGIC;
  signal \int_y_reg[1]_i_2_n_1\ : STD_LOGIC;
  signal \int_y_reg[1]_i_2_n_2\ : STD_LOGIC;
  signal \int_y_reg[1]_i_2_n_3\ : STD_LOGIC;
  signal \int_y_reg[1]_i_7_n_0\ : STD_LOGIC;
  signal \int_y_reg[1]_i_7_n_1\ : STD_LOGIC;
  signal \int_y_reg[1]_i_7_n_2\ : STD_LOGIC;
  signal \int_y_reg[1]_i_7_n_3\ : STD_LOGIC;
  signal \int_y_reg[5]_i_1_n_0\ : STD_LOGIC;
  signal \int_y_reg[5]_i_1_n_1\ : STD_LOGIC;
  signal \int_y_reg[5]_i_1_n_2\ : STD_LOGIC;
  signal \int_y_reg[5]_i_1_n_3\ : STD_LOGIC;
  signal \int_y_reg[9]_i_1_n_0\ : STD_LOGIC;
  signal \int_y_reg[9]_i_1_n_1\ : STD_LOGIC;
  signal \int_y_reg[9]_i_1_n_2\ : STD_LOGIC;
  signal \int_y_reg[9]_i_1_n_3\ : STD_LOGIC;
  signal \^interrupt\ : STD_LOGIC;
  signal p_3_in : STD_LOGIC_VECTOR ( 7 downto 2 );
  signal rdata : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal \rdata[0]_i_2_n_0\ : STD_LOGIC;
  signal \rdata[0]_i_3_n_0\ : STD_LOGIC;
  signal \rdata[10]_i_1_n_0\ : STD_LOGIC;
  signal \rdata[11]_i_1_n_0\ : STD_LOGIC;
  signal \rdata[12]_i_1_n_0\ : STD_LOGIC;
  signal \rdata[13]_i_1_n_0\ : STD_LOGIC;
  signal \rdata[14]_i_1_n_0\ : STD_LOGIC;
  signal \rdata[15]_i_1_n_0\ : STD_LOGIC;
  signal \rdata[15]_i_3_n_0\ : STD_LOGIC;
  signal \rdata[1]_i_2_n_0\ : STD_LOGIC;
  signal \rdata[1]_i_3_n_0\ : STD_LOGIC;
  signal \rdata[3]_i_2_n_0\ : STD_LOGIC;
  signal \rdata[4]_i_1_n_0\ : STD_LOGIC;
  signal \rdata[5]_i_1_n_0\ : STD_LOGIC;
  signal \rdata[6]_i_1_n_0\ : STD_LOGIC;
  signal \rdata[8]_i_1_n_0\ : STD_LOGIC;
  signal \rdata[9]_i_2_n_0\ : STD_LOGIC;
  signal \^s_axi_ctrl_bvalid\ : STD_LOGIC;
  signal \^s_axi_ctrl_rvalid\ : STD_LOGIC;
  signal \tmp14_reg_559[11]_i_2_n_0\ : STD_LOGIC;
  signal \tmp14_reg_559[11]_i_3_n_0\ : STD_LOGIC;
  signal \tmp14_reg_559[11]_i_4_n_0\ : STD_LOGIC;
  signal \tmp14_reg_559[11]_i_5_n_0\ : STD_LOGIC;
  signal \tmp14_reg_559[15]_i_2_n_0\ : STD_LOGIC;
  signal \tmp14_reg_559[15]_i_3_n_0\ : STD_LOGIC;
  signal \tmp14_reg_559[15]_i_4_n_0\ : STD_LOGIC;
  signal \tmp14_reg_559[15]_i_5_n_0\ : STD_LOGIC;
  signal \tmp14_reg_559[15]_i_6_n_0\ : STD_LOGIC;
  signal \tmp14_reg_559[3]_i_2_n_0\ : STD_LOGIC;
  signal \tmp14_reg_559[3]_i_3_n_0\ : STD_LOGIC;
  signal \tmp14_reg_559[3]_i_4_n_0\ : STD_LOGIC;
  signal \tmp14_reg_559[3]_i_5_n_0\ : STD_LOGIC;
  signal \tmp14_reg_559[7]_i_2_n_0\ : STD_LOGIC;
  signal \tmp14_reg_559[7]_i_3_n_0\ : STD_LOGIC;
  signal \tmp14_reg_559[7]_i_4_n_0\ : STD_LOGIC;
  signal \tmp14_reg_559[7]_i_5_n_0\ : STD_LOGIC;
  signal \tmp14_reg_559_reg[11]_i_1_n_0\ : STD_LOGIC;
  signal \tmp14_reg_559_reg[11]_i_1_n_1\ : STD_LOGIC;
  signal \tmp14_reg_559_reg[11]_i_1_n_2\ : STD_LOGIC;
  signal \tmp14_reg_559_reg[11]_i_1_n_3\ : STD_LOGIC;
  signal \tmp14_reg_559_reg[15]_i_1_n_0\ : STD_LOGIC;
  signal \tmp14_reg_559_reg[15]_i_1_n_1\ : STD_LOGIC;
  signal \tmp14_reg_559_reg[15]_i_1_n_2\ : STD_LOGIC;
  signal \tmp14_reg_559_reg[15]_i_1_n_3\ : STD_LOGIC;
  signal \tmp14_reg_559_reg[3]_i_1_n_0\ : STD_LOGIC;
  signal \tmp14_reg_559_reg[3]_i_1_n_1\ : STD_LOGIC;
  signal \tmp14_reg_559_reg[3]_i_1_n_2\ : STD_LOGIC;
  signal \tmp14_reg_559_reg[3]_i_1_n_3\ : STD_LOGIC;
  signal \tmp14_reg_559_reg[7]_i_1_n_0\ : STD_LOGIC;
  signal \tmp14_reg_559_reg[7]_i_1_n_1\ : STD_LOGIC;
  signal \tmp14_reg_559_reg[7]_i_1_n_2\ : STD_LOGIC;
  signal \tmp14_reg_559_reg[7]_i_1_n_3\ : STD_LOGIC;
  signal \waddr[2]_i_1_n_0\ : STD_LOGIC;
  signal \waddr[3]_i_1_n_0\ : STD_LOGIC;
  signal \waddr[4]_i_1_n_0\ : STD_LOGIC;
  signal \waddr_reg_n_0_[2]\ : STD_LOGIC;
  signal \waddr_reg_n_0_[3]\ : STD_LOGIC;
  signal \waddr_reg_n_0_[4]\ : STD_LOGIC;
  signal y : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \NLW_int_y_reg[15]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_int_y_reg[15]_i_1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_int_y_reg[1]_i_1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \NLW_int_y_reg[1]_i_2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_int_y_reg[1]_i_7_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_tmp14_reg_559_reg[16]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_tmp14_reg_559_reg[16]_i_1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_onehot_rstate[1]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \FSM_onehot_rstate[2]_i_1\ : label is "soft_lutpair2";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_onehot_rstate_reg[1]\ : label is "RDIDLE:010,RDDATA:100,iSTATE:001";
  attribute FSM_ENCODED_STATES of \FSM_onehot_rstate_reg[2]\ : label is "RDIDLE:010,RDDATA:100,iSTATE:001";
  attribute FSM_ENCODED_STATES of \FSM_onehot_wstate_reg[1]\ : label is "WRDATA:0100,WRRESP:1000,WRIDLE:0010,iSTATE:0001";
  attribute FSM_ENCODED_STATES of \FSM_onehot_wstate_reg[2]\ : label is "WRDATA:0100,WRRESP:1000,WRIDLE:0010,iSTATE:0001";
  attribute FSM_ENCODED_STATES of \FSM_onehot_wstate_reg[3]\ : label is "WRDATA:0100,WRRESP:1000,WRIDLE:0010,iSTATE:0001";
  attribute SOFT_HLUTNM of int_ap_ready_i_2 : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of int_ap_start_i_1 : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of int_auto_restart_i_1 : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \int_ier[0]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \int_ier[1]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \int_x[0]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \int_x[10]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \int_x[11]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \int_x[12]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \int_x[13]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \int_x[14]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \int_x[15]_i_2\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \int_x[1]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \int_x[2]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \int_x[3]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \int_x[4]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \int_x[5]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \int_x[6]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \int_x[7]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \int_x[8]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \int_x[9]_i_1\ : label is "soft_lutpair8";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \int_y_reg[13]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \int_y_reg[15]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \int_y_reg[1]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \int_y_reg[1]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \int_y_reg[1]_i_7\ : label is 35;
  attribute ADDER_THRESHOLD of \int_y_reg[5]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \int_y_reg[9]_i_1\ : label is 35;
  attribute SOFT_HLUTNM of \rdata[0]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \rdata[10]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \rdata[11]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \rdata[12]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \rdata[13]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \rdata[14]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \rdata[15]_i_3\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \rdata[3]_i_2\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \rdata[4]_i_1\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \rdata[5]_i_1\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \rdata[6]_i_1\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \rdata[8]_i_1\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \rdata[9]_i_2\ : label is "soft_lutpair3";
begin
  \FSM_onehot_rstate_reg[1]_0\ <= \^fsm_onehot_rstate_reg[1]_0\;
  \FSM_onehot_wstate_reg[1]_0\ <= \^fsm_onehot_wstate_reg[1]_0\;
  \FSM_onehot_wstate_reg[2]_0\ <= \^fsm_onehot_wstate_reg[2]_0\;
  SR(0) <= \^sr\(0);
  ap_enable_reg_pp0_iter0 <= \^ap_enable_reg_pp0_iter0\;
  \int_x_reg[15]_0\(15 downto 0) <= \^int_x_reg[15]_0\(15 downto 0);
  interrupt <= \^interrupt\;
  s_axi_CTRL_BVALID <= \^s_axi_ctrl_bvalid\;
  s_axi_CTRL_RVALID <= \^s_axi_ctrl_rvalid\;
\FSM_onehot_rstate[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8BFB"
    )
        port map (
      I0 => s_axi_CTRL_RREADY,
      I1 => \^s_axi_ctrl_rvalid\,
      I2 => \^fsm_onehot_rstate_reg[1]_0\,
      I3 => s_axi_CTRL_ARVALID,
      O => \FSM_onehot_rstate[1]_i_1_n_0\
    );
\FSM_onehot_rstate[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F88"
    )
        port map (
      I0 => s_axi_CTRL_ARVALID,
      I1 => \^fsm_onehot_rstate_reg[1]_0\,
      I2 => s_axi_CTRL_RREADY,
      I3 => \^s_axi_ctrl_rvalid\,
      O => \FSM_onehot_rstate[2]_i_1_n_0\
    );
\FSM_onehot_rstate_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \FSM_onehot_rstate[1]_i_1_n_0\,
      Q => \^fsm_onehot_rstate_reg[1]_0\,
      R => \^sr\(0)
    );
\FSM_onehot_rstate_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \FSM_onehot_rstate[2]_i_1_n_0\,
      Q => \^s_axi_ctrl_rvalid\,
      R => \^sr\(0)
    );
\FSM_onehot_wstate[1]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => ap_rst_n,
      O => \^sr\(0)
    );
\FSM_onehot_wstate[1]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AE0CAE3F"
    )
        port map (
      I0 => s_axi_CTRL_BREADY,
      I1 => \^fsm_onehot_wstate_reg[1]_0\,
      I2 => s_axi_CTRL_AWVALID,
      I3 => \^s_axi_ctrl_bvalid\,
      I4 => \^fsm_onehot_wstate_reg[2]_0\,
      O => \FSM_onehot_wstate[1]_i_2_n_0\
    );
\FSM_onehot_wstate[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8F88"
    )
        port map (
      I0 => s_axi_CTRL_AWVALID,
      I1 => \^fsm_onehot_wstate_reg[1]_0\,
      I2 => s_axi_CTRL_WVALID,
      I3 => \^fsm_onehot_wstate_reg[2]_0\,
      O => \FSM_onehot_wstate[2]_i_1_n_0\
    );
\FSM_onehot_wstate[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"88F8"
    )
        port map (
      I0 => s_axi_CTRL_WVALID,
      I1 => \^fsm_onehot_wstate_reg[2]_0\,
      I2 => \^s_axi_ctrl_bvalid\,
      I3 => s_axi_CTRL_BREADY,
      O => \FSM_onehot_wstate[3]_i_1_n_0\
    );
\FSM_onehot_wstate_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \FSM_onehot_wstate[1]_i_2_n_0\,
      Q => \^fsm_onehot_wstate_reg[1]_0\,
      R => \^sr\(0)
    );
\FSM_onehot_wstate_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \FSM_onehot_wstate[2]_i_1_n_0\,
      Q => \^fsm_onehot_wstate_reg[2]_0\,
      R => \^sr\(0)
    );
\FSM_onehot_wstate_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \FSM_onehot_wstate[3]_i_1_n_0\,
      Q => \^s_axi_ctrl_bvalid\,
      R => \^sr\(0)
    );
auto_restart_status_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => p_3_in(7),
      I1 => ap_idle,
      I2 => auto_restart_status_reg_n_0,
      O => auto_restart_status_i_1_n_0
    );
auto_restart_status_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => auto_restart_status_i_1_n_0,
      Q => auto_restart_status_reg_n_0,
      R => \^sr\(0)
    );
int_ap_idle_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000001"
    )
        port map (
      I0 => ap_enable_reg_pp0_iter1,
      I1 => ap_enable_reg_pp0_iter3,
      I2 => \^ap_enable_reg_pp0_iter0\,
      I3 => E(0),
      I4 => ap_enable_reg_pp0_iter5,
      I5 => ap_enable_reg_pp0_iter2,
      O => ap_idle
    );
int_ap_idle_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => ap_idle,
      Q => p_3_in(2),
      R => \^sr\(0)
    );
int_ap_ready_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BFFFBFBF00FF0000"
    )
        port map (
      I0 => s_axi_CTRL_ARADDR(3),
      I1 => int_ap_ready_i_2_n_0,
      I2 => ar_hs,
      I3 => p_3_in(7),
      I4 => \^ap_enable_reg_pp0_iter0\,
      I5 => int_ap_ready,
      O => int_ap_ready_i_1_n_0
    );
int_ap_ready_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0001"
    )
        port map (
      I0 => s_axi_CTRL_ARADDR(4),
      I1 => s_axi_CTRL_ARADDR(0),
      I2 => s_axi_CTRL_ARADDR(1),
      I3 => s_axi_CTRL_ARADDR(2),
      O => int_ap_ready_i_2_n_0
    );
int_ap_ready_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => int_ap_ready_i_1_n_0,
      Q => int_ap_ready,
      R => \^sr\(0)
    );
int_ap_start_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => p_3_in(7),
      I1 => \^ap_enable_reg_pp0_iter0\,
      I2 => int_ap_start1,
      I3 => s_axi_CTRL_WDATA(0),
      O => int_ap_start_i_1_n_0
    );
int_ap_start_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000100000000000"
    )
        port map (
      I0 => \waddr_reg_n_0_[4]\,
      I1 => \waddr_reg_n_0_[3]\,
      I2 => s_axi_CTRL_WVALID,
      I3 => \^fsm_onehot_wstate_reg[2]_0\,
      I4 => \waddr_reg_n_0_[2]\,
      I5 => s_axi_CTRL_WSTRB(0),
      O => int_ap_start1
    );
int_ap_start_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => int_ap_start_i_1_n_0,
      Q => \^ap_enable_reg_pp0_iter0\,
      R => \^sr\(0)
    );
int_auto_restart_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => s_axi_CTRL_WDATA(7),
      I1 => int_ap_start1,
      I2 => p_3_in(7),
      O => int_auto_restart_i_1_n_0
    );
int_auto_restart_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => int_auto_restart_i_1_n_0,
      Q => p_3_in(7),
      R => \^sr\(0)
    );
int_gie_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFF8000"
    )
        port map (
      I0 => s_axi_CTRL_WDATA(0),
      I1 => int_gie_i_2_n_0,
      I2 => \waddr_reg_n_0_[2]\,
      I3 => s_axi_CTRL_WSTRB(0),
      I4 => int_gie_reg_n_0,
      O => int_gie_i_1_n_0
    );
int_gie_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0008"
    )
        port map (
      I0 => \^fsm_onehot_wstate_reg[2]_0\,
      I1 => s_axi_CTRL_WVALID,
      I2 => \waddr_reg_n_0_[3]\,
      I3 => \waddr_reg_n_0_[4]\,
      O => int_gie_i_2_n_0
    );
int_gie_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => int_gie_i_1_n_0,
      Q => int_gie_reg_n_0,
      R => \^sr\(0)
    );
\int_ier[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => s_axi_CTRL_WDATA(0),
      I1 => int_ier10_out,
      I2 => \int_ier_reg_n_0_[0]\,
      O => \int_ier[0]_i_1_n_0\
    );
\int_ier[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => s_axi_CTRL_WDATA(1),
      I1 => int_ier10_out,
      I2 => \int_ier_reg_n_0_[1]\,
      O => \int_ier[1]_i_1_n_0\
    );
\int_ier[1]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0400000000000000"
    )
        port map (
      I0 => \waddr_reg_n_0_[2]\,
      I1 => s_axi_CTRL_WSTRB(0),
      I2 => \waddr_reg_n_0_[4]\,
      I3 => s_axi_CTRL_WVALID,
      I4 => \^fsm_onehot_wstate_reg[2]_0\,
      I5 => \waddr_reg_n_0_[3]\,
      O => int_ier10_out
    );
\int_ier_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \int_ier[0]_i_1_n_0\,
      Q => \int_ier_reg_n_0_[0]\,
      R => \^sr\(0)
    );
\int_ier_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \int_ier[1]_i_1_n_0\,
      Q => \int_ier_reg_n_0_[1]\,
      R => \^sr\(0)
    );
int_interrupt_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"A8"
    )
        port map (
      I0 => int_gie_reg_n_0,
      I1 => \int_isr_reg_n_0_[1]\,
      I2 => \int_isr_reg_n_0_[0]\,
      O => int_interrupt0
    );
int_interrupt_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => int_interrupt0,
      Q => \^interrupt\,
      R => \^sr\(0)
    );
\int_isr[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F777F888"
    )
        port map (
      I0 => s_axi_CTRL_WDATA(0),
      I1 => int_isr7_out,
      I2 => ap_enable_reg_pp0_iter5,
      I3 => \int_ier_reg_n_0_[0]\,
      I4 => \int_isr_reg_n_0_[0]\,
      O => \int_isr[0]_i_1_n_0\
    );
\int_isr[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4000000000000000"
    )
        port map (
      I0 => \waddr_reg_n_0_[4]\,
      I1 => s_axi_CTRL_WVALID,
      I2 => \^fsm_onehot_wstate_reg[2]_0\,
      I3 => \waddr_reg_n_0_[3]\,
      I4 => \waddr_reg_n_0_[2]\,
      I5 => s_axi_CTRL_WSTRB(0),
      O => int_isr7_out
    );
\int_isr[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F777F888"
    )
        port map (
      I0 => s_axi_CTRL_WDATA(1),
      I1 => int_isr7_out,
      I2 => \int_ier_reg_n_0_[1]\,
      I3 => \^ap_enable_reg_pp0_iter0\,
      I4 => \int_isr_reg_n_0_[1]\,
      O => \int_isr[1]_i_1_n_0\
    );
\int_isr_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \int_isr[0]_i_1_n_0\,
      Q => \int_isr_reg_n_0_[0]\,
      R => \^sr\(0)
    );
\int_isr_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \int_isr[1]_i_1_n_0\,
      Q => \int_isr_reg_n_0_[1]\,
      R => \^sr\(0)
    );
int_task_ap_done_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5FDF55D50FCF00C0"
    )
        port map (
      I0 => int_task_ap_done_i_2_n_0,
      I1 => ap_idle,
      I2 => auto_restart_status_reg_n_0,
      I3 => p_3_in(2),
      I4 => ap_enable_reg_pp0_iter5,
      I5 => int_task_ap_done,
      O => int_task_ap_done_i_1_n_0
    );
int_task_ap_done_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000002"
    )
        port map (
      I0 => ar_hs,
      I1 => s_axi_CTRL_ARADDR(4),
      I2 => s_axi_CTRL_ARADDR(0),
      I3 => s_axi_CTRL_ARADDR(1),
      I4 => s_axi_CTRL_ARADDR(2),
      I5 => s_axi_CTRL_ARADDR(3),
      O => int_task_ap_done_i_2_n_0
    );
int_task_ap_done_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => int_task_ap_done_i_1_n_0,
      Q => int_task_ap_done,
      R => \^sr\(0)
    );
\int_x[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => s_axi_CTRL_WDATA(0),
      I1 => s_axi_CTRL_WSTRB(0),
      I2 => \^int_x_reg[15]_0\(0),
      O => \int_x[0]_i_1_n_0\
    );
\int_x[10]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => s_axi_CTRL_WDATA(10),
      I1 => s_axi_CTRL_WSTRB(1),
      I2 => \^int_x_reg[15]_0\(10),
      O => \int_x[10]_i_1_n_0\
    );
\int_x[11]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => s_axi_CTRL_WDATA(11),
      I1 => s_axi_CTRL_WSTRB(1),
      I2 => \^int_x_reg[15]_0\(11),
      O => \int_x[11]_i_1_n_0\
    );
\int_x[12]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => s_axi_CTRL_WDATA(12),
      I1 => s_axi_CTRL_WSTRB(1),
      I2 => \^int_x_reg[15]_0\(12),
      O => \int_x[12]_i_1_n_0\
    );
\int_x[13]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => s_axi_CTRL_WDATA(13),
      I1 => s_axi_CTRL_WSTRB(1),
      I2 => \^int_x_reg[15]_0\(13),
      O => \int_x[13]_i_1_n_0\
    );
\int_x[14]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => s_axi_CTRL_WDATA(14),
      I1 => s_axi_CTRL_WSTRB(1),
      I2 => \^int_x_reg[15]_0\(14),
      O => \int_x[14]_i_1_n_0\
    );
\int_x[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000800"
    )
        port map (
      I0 => \^fsm_onehot_wstate_reg[2]_0\,
      I1 => s_axi_CTRL_WVALID,
      I2 => \waddr_reg_n_0_[3]\,
      I3 => \waddr_reg_n_0_[4]\,
      I4 => \waddr_reg_n_0_[2]\,
      O => \int_x[15]_i_1_n_0\
    );
\int_x[15]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => s_axi_CTRL_WDATA(15),
      I1 => s_axi_CTRL_WSTRB(1),
      I2 => \^int_x_reg[15]_0\(15),
      O => \int_x[15]_i_2_n_0\
    );
\int_x[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => s_axi_CTRL_WDATA(1),
      I1 => s_axi_CTRL_WSTRB(0),
      I2 => \^int_x_reg[15]_0\(1),
      O => \int_x[1]_i_1_n_0\
    );
\int_x[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => s_axi_CTRL_WDATA(2),
      I1 => s_axi_CTRL_WSTRB(0),
      I2 => \^int_x_reg[15]_0\(2),
      O => \int_x[2]_i_1_n_0\
    );
\int_x[3]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => s_axi_CTRL_WDATA(3),
      I1 => s_axi_CTRL_WSTRB(0),
      I2 => \^int_x_reg[15]_0\(3),
      O => \int_x[3]_i_1_n_0\
    );
\int_x[4]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => s_axi_CTRL_WDATA(4),
      I1 => s_axi_CTRL_WSTRB(0),
      I2 => \^int_x_reg[15]_0\(4),
      O => \int_x[4]_i_1_n_0\
    );
\int_x[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => s_axi_CTRL_WDATA(5),
      I1 => s_axi_CTRL_WSTRB(0),
      I2 => \^int_x_reg[15]_0\(5),
      O => \int_x[5]_i_1_n_0\
    );
\int_x[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => s_axi_CTRL_WDATA(6),
      I1 => s_axi_CTRL_WSTRB(0),
      I2 => \^int_x_reg[15]_0\(6),
      O => \int_x[6]_i_1_n_0\
    );
\int_x[7]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => s_axi_CTRL_WDATA(7),
      I1 => s_axi_CTRL_WSTRB(0),
      I2 => \^int_x_reg[15]_0\(7),
      O => \int_x[7]_i_1_n_0\
    );
\int_x[8]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => s_axi_CTRL_WDATA(8),
      I1 => s_axi_CTRL_WSTRB(1),
      I2 => \^int_x_reg[15]_0\(8),
      O => \int_x[8]_i_1_n_0\
    );
\int_x[9]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => s_axi_CTRL_WDATA(9),
      I1 => s_axi_CTRL_WSTRB(1),
      I2 => \^int_x_reg[15]_0\(9),
      O => \int_x[9]_i_1_n_0\
    );
\int_x_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \int_x[15]_i_1_n_0\,
      D => \int_x[0]_i_1_n_0\,
      Q => \^int_x_reg[15]_0\(0),
      R => \^sr\(0)
    );
\int_x_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \int_x[15]_i_1_n_0\,
      D => \int_x[10]_i_1_n_0\,
      Q => \^int_x_reg[15]_0\(10),
      R => \^sr\(0)
    );
\int_x_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \int_x[15]_i_1_n_0\,
      D => \int_x[11]_i_1_n_0\,
      Q => \^int_x_reg[15]_0\(11),
      R => \^sr\(0)
    );
\int_x_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \int_x[15]_i_1_n_0\,
      D => \int_x[12]_i_1_n_0\,
      Q => \^int_x_reg[15]_0\(12),
      R => \^sr\(0)
    );
\int_x_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \int_x[15]_i_1_n_0\,
      D => \int_x[13]_i_1_n_0\,
      Q => \^int_x_reg[15]_0\(13),
      R => \^sr\(0)
    );
\int_x_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \int_x[15]_i_1_n_0\,
      D => \int_x[14]_i_1_n_0\,
      Q => \^int_x_reg[15]_0\(14),
      R => \^sr\(0)
    );
\int_x_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \int_x[15]_i_1_n_0\,
      D => \int_x[15]_i_2_n_0\,
      Q => \^int_x_reg[15]_0\(15),
      R => \^sr\(0)
    );
\int_x_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \int_x[15]_i_1_n_0\,
      D => \int_x[1]_i_1_n_0\,
      Q => \^int_x_reg[15]_0\(1),
      R => \^sr\(0)
    );
\int_x_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \int_x[15]_i_1_n_0\,
      D => \int_x[2]_i_1_n_0\,
      Q => \^int_x_reg[15]_0\(2),
      R => \^sr\(0)
    );
\int_x_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \int_x[15]_i_1_n_0\,
      D => \int_x[3]_i_1_n_0\,
      Q => \^int_x_reg[15]_0\(3),
      R => \^sr\(0)
    );
\int_x_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \int_x[15]_i_1_n_0\,
      D => \int_x[4]_i_1_n_0\,
      Q => \^int_x_reg[15]_0\(4),
      R => \^sr\(0)
    );
\int_x_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \int_x[15]_i_1_n_0\,
      D => \int_x[5]_i_1_n_0\,
      Q => \^int_x_reg[15]_0\(5),
      R => \^sr\(0)
    );
\int_x_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \int_x[15]_i_1_n_0\,
      D => \int_x[6]_i_1_n_0\,
      Q => \^int_x_reg[15]_0\(6),
      R => \^sr\(0)
    );
\int_x_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \int_x[15]_i_1_n_0\,
      D => \int_x[7]_i_1_n_0\,
      Q => \^int_x_reg[15]_0\(7),
      R => \^sr\(0)
    );
\int_x_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \int_x[15]_i_1_n_0\,
      D => \int_x[8]_i_1_n_0\,
      Q => \^int_x_reg[15]_0\(8),
      R => \^sr\(0)
    );
\int_x_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \int_x[15]_i_1_n_0\,
      D => \int_x[9]_i_1_n_0\,
      Q => \^int_x_reg[15]_0\(9),
      R => \^sr\(0)
    );
\int_y[13]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \int_y_reg[15]_0\(23),
      I1 => Q(23),
      O => \int_y[13]_i_2_n_0\
    );
\int_y[13]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \int_y_reg[15]_0\(22),
      I1 => Q(22),
      O => \int_y[13]_i_3_n_0\
    );
\int_y[13]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \int_y_reg[15]_0\(21),
      I1 => Q(21),
      O => \int_y[13]_i_4_n_0\
    );
\int_y[13]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \int_y_reg[15]_0\(20),
      I1 => Q(20),
      O => \int_y[13]_i_5_n_0\
    );
\int_y[15]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => Q(24),
      O => \int_y[15]_i_2_n_0\
    );
\int_y[15]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => Q(24),
      I1 => Q(25),
      O => \int_y[15]_i_3_n_0\
    );
\int_y[15]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(24),
      I1 => \int_y_reg[15]_0\(24),
      O => \int_y[15]_i_4_n_0\
    );
\int_y[1]_i_10\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \int_y_reg[15]_0\(5),
      I1 => Q(5),
      O => \int_y[1]_i_10_n_0\
    );
\int_y[1]_i_11\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \int_y_reg[15]_0\(4),
      I1 => Q(4),
      O => \int_y[1]_i_11_n_0\
    );
\int_y[1]_i_12\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \int_y_reg[15]_0\(3),
      I1 => Q(3),
      O => \int_y[1]_i_12_n_0\
    );
\int_y[1]_i_13\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \int_y_reg[15]_0\(2),
      I1 => Q(2),
      O => \int_y[1]_i_13_n_0\
    );
\int_y[1]_i_14\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \int_y_reg[15]_0\(1),
      I1 => Q(1),
      O => \int_y[1]_i_14_n_0\
    );
\int_y[1]_i_15\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \int_y_reg[15]_0\(0),
      I1 => Q(0),
      O => \int_y[1]_i_15_n_0\
    );
\int_y[1]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \int_y_reg[15]_0\(11),
      I1 => Q(11),
      O => \int_y[1]_i_3_n_0\
    );
\int_y[1]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \int_y_reg[15]_0\(10),
      I1 => Q(10),
      O => \int_y[1]_i_4_n_0\
    );
\int_y[1]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \int_y_reg[15]_0\(9),
      I1 => Q(9),
      O => \int_y[1]_i_5_n_0\
    );
\int_y[1]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \int_y_reg[15]_0\(8),
      I1 => Q(8),
      O => \int_y[1]_i_6_n_0\
    );
\int_y[1]_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \int_y_reg[15]_0\(7),
      I1 => Q(7),
      O => \int_y[1]_i_8_n_0\
    );
\int_y[1]_i_9\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \int_y_reg[15]_0\(6),
      I1 => Q(6),
      O => \int_y[1]_i_9_n_0\
    );
\int_y[5]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \int_y_reg[15]_0\(15),
      I1 => Q(15),
      O => \int_y[5]_i_2_n_0\
    );
\int_y[5]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \int_y_reg[15]_0\(14),
      I1 => Q(14),
      O => \int_y[5]_i_3_n_0\
    );
\int_y[5]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \int_y_reg[15]_0\(13),
      I1 => Q(13),
      O => \int_y[5]_i_4_n_0\
    );
\int_y[5]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \int_y_reg[15]_0\(12),
      I1 => Q(12),
      O => \int_y[5]_i_5_n_0\
    );
\int_y[9]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \int_y_reg[15]_0\(19),
      I1 => Q(19),
      O => \int_y[9]_i_2_n_0\
    );
\int_y[9]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \int_y_reg[15]_0\(18),
      I1 => Q(18),
      O => \int_y[9]_i_3_n_0\
    );
\int_y[9]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \int_y_reg[15]_0\(17),
      I1 => Q(17),
      O => \int_y[9]_i_4_n_0\
    );
\int_y[9]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \int_y_reg[15]_0\(16),
      I1 => Q(16),
      O => \int_y[9]_i_5_n_0\
    );
int_y_ap_vld_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FEFFFFFFAAAAAAAA"
    )
        port map (
      I0 => ap_enable_reg_pp0_iter5,
      I1 => int_y_ap_vld_i_2_n_0,
      I2 => s_axi_CTRL_ARADDR(1),
      I3 => s_axi_CTRL_ARADDR(3),
      I4 => s_axi_CTRL_ARADDR(2),
      I5 => int_y_ap_vld,
      O => int_y_ap_vld_i_1_n_0
    );
int_y_ap_vld_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F7FF"
    )
        port map (
      I0 => s_axi_CTRL_ARVALID,
      I1 => \^fsm_onehot_rstate_reg[1]_0\,
      I2 => s_axi_CTRL_ARADDR(0),
      I3 => s_axi_CTRL_ARADDR(4),
      O => int_y_ap_vld_i_2_n_0
    );
int_y_ap_vld_reg: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => int_y_ap_vld_i_1_n_0,
      Q => int_y_ap_vld,
      R => \^sr\(0)
    );
\int_y_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter5,
      D => y(0),
      Q => int_y(0),
      R => \^sr\(0)
    );
\int_y_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter5,
      D => y(10),
      Q => int_y(10),
      R => \^sr\(0)
    );
\int_y_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter5,
      D => y(11),
      Q => int_y(11),
      R => \^sr\(0)
    );
\int_y_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter5,
      D => y(12),
      Q => int_y(12),
      R => \^sr\(0)
    );
\int_y_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter5,
      D => y(13),
      Q => int_y(13),
      R => \^sr\(0)
    );
\int_y_reg[13]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \int_y_reg[9]_i_1_n_0\,
      CO(3) => \int_y_reg[13]_i_1_n_0\,
      CO(2) => \int_y_reg[13]_i_1_n_1\,
      CO(1) => \int_y_reg[13]_i_1_n_2\,
      CO(0) => \int_y_reg[13]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \int_y_reg[15]_0\(23 downto 20),
      O(3 downto 0) => y(13 downto 10),
      S(3) => \int_y[13]_i_2_n_0\,
      S(2) => \int_y[13]_i_3_n_0\,
      S(1) => \int_y[13]_i_4_n_0\,
      S(0) => \int_y[13]_i_5_n_0\
    );
\int_y_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter5,
      D => y(14),
      Q => int_y(14),
      R => \^sr\(0)
    );
\int_y_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter5,
      D => y(15),
      Q => int_y(15),
      R => \^sr\(0)
    );
\int_y_reg[15]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \int_y_reg[13]_i_1_n_0\,
      CO(3 downto 1) => \NLW_int_y_reg[15]_i_1_CO_UNCONNECTED\(3 downto 1),
      CO(0) => \int_y_reg[15]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 1) => B"000",
      DI(0) => \int_y[15]_i_2_n_0\,
      O(3 downto 2) => \NLW_int_y_reg[15]_i_1_O_UNCONNECTED\(3 downto 2),
      O(1 downto 0) => y(15 downto 14),
      S(3 downto 2) => B"00",
      S(1) => \int_y[15]_i_3_n_0\,
      S(0) => \int_y[15]_i_4_n_0\
    );
\int_y_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter5,
      D => y(1),
      Q => int_y(1),
      R => \^sr\(0)
    );
\int_y_reg[1]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \int_y_reg[1]_i_2_n_0\,
      CO(3) => \int_y_reg[1]_i_1_n_0\,
      CO(2) => \int_y_reg[1]_i_1_n_1\,
      CO(1) => \int_y_reg[1]_i_1_n_2\,
      CO(0) => \int_y_reg[1]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \int_y_reg[15]_0\(11 downto 8),
      O(3 downto 2) => y(1 downto 0),
      O(1 downto 0) => \NLW_int_y_reg[1]_i_1_O_UNCONNECTED\(1 downto 0),
      S(3) => \int_y[1]_i_3_n_0\,
      S(2) => \int_y[1]_i_4_n_0\,
      S(1) => \int_y[1]_i_5_n_0\,
      S(0) => \int_y[1]_i_6_n_0\
    );
\int_y_reg[1]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \int_y_reg[1]_i_7_n_0\,
      CO(3) => \int_y_reg[1]_i_2_n_0\,
      CO(2) => \int_y_reg[1]_i_2_n_1\,
      CO(1) => \int_y_reg[1]_i_2_n_2\,
      CO(0) => \int_y_reg[1]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \int_y_reg[15]_0\(7 downto 4),
      O(3 downto 0) => \NLW_int_y_reg[1]_i_2_O_UNCONNECTED\(3 downto 0),
      S(3) => \int_y[1]_i_8_n_0\,
      S(2) => \int_y[1]_i_9_n_0\,
      S(1) => \int_y[1]_i_10_n_0\,
      S(0) => \int_y[1]_i_11_n_0\
    );
\int_y_reg[1]_i_7\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \int_y_reg[1]_i_7_n_0\,
      CO(2) => \int_y_reg[1]_i_7_n_1\,
      CO(1) => \int_y_reg[1]_i_7_n_2\,
      CO(0) => \int_y_reg[1]_i_7_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \int_y_reg[15]_0\(3 downto 0),
      O(3 downto 0) => \NLW_int_y_reg[1]_i_7_O_UNCONNECTED\(3 downto 0),
      S(3) => \int_y[1]_i_12_n_0\,
      S(2) => \int_y[1]_i_13_n_0\,
      S(1) => \int_y[1]_i_14_n_0\,
      S(0) => \int_y[1]_i_15_n_0\
    );
\int_y_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter5,
      D => y(2),
      Q => int_y(2),
      R => \^sr\(0)
    );
\int_y_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter5,
      D => y(3),
      Q => int_y(3),
      R => \^sr\(0)
    );
\int_y_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter5,
      D => y(4),
      Q => int_y(4),
      R => \^sr\(0)
    );
\int_y_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter5,
      D => y(5),
      Q => int_y(5),
      R => \^sr\(0)
    );
\int_y_reg[5]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \int_y_reg[1]_i_1_n_0\,
      CO(3) => \int_y_reg[5]_i_1_n_0\,
      CO(2) => \int_y_reg[5]_i_1_n_1\,
      CO(1) => \int_y_reg[5]_i_1_n_2\,
      CO(0) => \int_y_reg[5]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \int_y_reg[15]_0\(15 downto 12),
      O(3 downto 0) => y(5 downto 2),
      S(3) => \int_y[5]_i_2_n_0\,
      S(2) => \int_y[5]_i_3_n_0\,
      S(1) => \int_y[5]_i_4_n_0\,
      S(0) => \int_y[5]_i_5_n_0\
    );
\int_y_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter5,
      D => y(6),
      Q => int_y(6),
      R => \^sr\(0)
    );
\int_y_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter5,
      D => y(7),
      Q => int_y(7),
      R => \^sr\(0)
    );
\int_y_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter5,
      D => y(8),
      Q => int_y(8),
      R => \^sr\(0)
    );
\int_y_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter5,
      D => y(9),
      Q => int_y(9),
      R => \^sr\(0)
    );
\int_y_reg[9]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \int_y_reg[5]_i_1_n_0\,
      CO(3) => \int_y_reg[9]_i_1_n_0\,
      CO(2) => \int_y_reg[9]_i_1_n_1\,
      CO(1) => \int_y_reg[9]_i_1_n_2\,
      CO(0) => \int_y_reg[9]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \int_y_reg[15]_0\(19 downto 16),
      O(3 downto 0) => y(9 downto 6),
      S(3) => \int_y[9]_i_2_n_0\,
      S(2) => \int_y[9]_i_3_n_0\,
      S(1) => \int_y[9]_i_4_n_0\,
      S(0) => \int_y[9]_i_5_n_0\
    );
\rdata[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000000B8"
    )
        port map (
      I0 => \rdata[0]_i_2_n_0\,
      I1 => s_axi_CTRL_ARADDR(4),
      I2 => \rdata[0]_i_3_n_0\,
      I3 => s_axi_CTRL_ARADDR(1),
      I4 => s_axi_CTRL_ARADDR(0),
      O => rdata(0)
    );
\rdata[0]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A0A0CFC0"
    )
        port map (
      I0 => int_y_ap_vld,
      I1 => int_y(0),
      I2 => s_axi_CTRL_ARADDR(3),
      I3 => \^int_x_reg[15]_0\(0),
      I4 => s_axi_CTRL_ARADDR(2),
      O => \rdata[0]_i_2_n_0\
    );
\rdata[0]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \int_isr_reg_n_0_[0]\,
      I1 => \int_ier_reg_n_0_[0]\,
      I2 => s_axi_CTRL_ARADDR(3),
      I3 => int_gie_reg_n_0,
      I4 => s_axi_CTRL_ARADDR(2),
      I5 => \^ap_enable_reg_pp0_iter0\,
      O => \rdata[0]_i_3_n_0\
    );
\rdata[10]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => int_y(10),
      I1 => s_axi_CTRL_ARADDR(3),
      I2 => \^int_x_reg[15]_0\(10),
      O => \rdata[10]_i_1_n_0\
    );
\rdata[11]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => int_y(11),
      I1 => s_axi_CTRL_ARADDR(3),
      I2 => \^int_x_reg[15]_0\(11),
      O => \rdata[11]_i_1_n_0\
    );
\rdata[12]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => int_y(12),
      I1 => s_axi_CTRL_ARADDR(3),
      I2 => \^int_x_reg[15]_0\(12),
      O => \rdata[12]_i_1_n_0\
    );
\rdata[13]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => int_y(13),
      I1 => s_axi_CTRL_ARADDR(3),
      I2 => \^int_x_reg[15]_0\(13),
      O => \rdata[13]_i_1_n_0\
    );
\rdata[14]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => int_y(14),
      I1 => s_axi_CTRL_ARADDR(3),
      I2 => \^int_x_reg[15]_0\(14),
      O => \rdata[14]_i_1_n_0\
    );
\rdata[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFD000000000000"
    )
        port map (
      I0 => s_axi_CTRL_ARADDR(4),
      I1 => s_axi_CTRL_ARADDR(2),
      I2 => s_axi_CTRL_ARADDR(1),
      I3 => s_axi_CTRL_ARADDR(0),
      I4 => s_axi_CTRL_ARVALID,
      I5 => \^fsm_onehot_rstate_reg[1]_0\,
      O => \rdata[15]_i_1_n_0\
    );
\rdata[15]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^fsm_onehot_rstate_reg[1]_0\,
      I1 => s_axi_CTRL_ARVALID,
      O => ar_hs
    );
\rdata[15]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => int_y(15),
      I1 => s_axi_CTRL_ARADDR(3),
      I2 => \^int_x_reg[15]_0\(15),
      O => \rdata[15]_i_3_n_0\
    );
\rdata[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00040007"
    )
        port map (
      I0 => \rdata[1]_i_2_n_0\,
      I1 => s_axi_CTRL_ARADDR(4),
      I2 => s_axi_CTRL_ARADDR(0),
      I3 => s_axi_CTRL_ARADDR(1),
      I4 => \rdata[1]_i_3_n_0\,
      O => rdata(1)
    );
\rdata[1]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F4F7"
    )
        port map (
      I0 => int_y(1),
      I1 => s_axi_CTRL_ARADDR(3),
      I2 => s_axi_CTRL_ARADDR(2),
      I3 => \^int_x_reg[15]_0\(1),
      O => \rdata[1]_i_2_n_0\
    );
\rdata[1]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"53F053FF"
    )
        port map (
      I0 => \int_isr_reg_n_0_[1]\,
      I1 => \int_ier_reg_n_0_[1]\,
      I2 => s_axi_CTRL_ARADDR(2),
      I3 => s_axi_CTRL_ARADDR(3),
      I4 => int_task_ap_done,
      O => \rdata[1]_i_3_n_0\
    );
\rdata[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000000000AFC0A0C"
    )
        port map (
      I0 => int_y(2),
      I1 => \^int_x_reg[15]_0\(2),
      I2 => \rdata[3]_i_2_n_0\,
      I3 => s_axi_CTRL_ARADDR(3),
      I4 => p_3_in(2),
      I5 => \rdata[9]_i_2_n_0\,
      O => rdata(2)
    );
\rdata[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000000000AFC0A0C"
    )
        port map (
      I0 => int_y(3),
      I1 => \^int_x_reg[15]_0\(3),
      I2 => \rdata[3]_i_2_n_0\,
      I3 => s_axi_CTRL_ARADDR(3),
      I4 => int_ap_ready,
      I5 => \rdata[9]_i_2_n_0\,
      O => rdata(3)
    );
\rdata[3]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"45"
    )
        port map (
      I0 => s_axi_CTRL_ARADDR(1),
      I1 => s_axi_CTRL_ARADDR(0),
      I2 => s_axi_CTRL_ARADDR(4),
      O => \rdata[3]_i_2_n_0\
    );
\rdata[4]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => int_y(4),
      I1 => s_axi_CTRL_ARADDR(3),
      I2 => \^int_x_reg[15]_0\(4),
      O => \rdata[4]_i_1_n_0\
    );
\rdata[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => int_y(5),
      I1 => s_axi_CTRL_ARADDR(3),
      I2 => \^int_x_reg[15]_0\(5),
      O => \rdata[5]_i_1_n_0\
    );
\rdata[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => int_y(6),
      I1 => s_axi_CTRL_ARADDR(3),
      I2 => \^int_x_reg[15]_0\(6),
      O => \rdata[6]_i_1_n_0\
    );
\rdata[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000ACAC0F00"
    )
        port map (
      I0 => int_y(7),
      I1 => \^int_x_reg[15]_0\(7),
      I2 => s_axi_CTRL_ARADDR(3),
      I3 => p_3_in(7),
      I4 => s_axi_CTRL_ARADDR(4),
      I5 => \rdata[9]_i_2_n_0\,
      O => rdata(7)
    );
\rdata[8]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => int_y(8),
      I1 => s_axi_CTRL_ARADDR(3),
      I2 => \^int_x_reg[15]_0\(8),
      O => \rdata[8]_i_1_n_0\
    );
\rdata[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0A000A000F0C000C"
    )
        port map (
      I0 => int_y(9),
      I1 => \^interrupt\,
      I2 => \rdata[9]_i_2_n_0\,
      I3 => s_axi_CTRL_ARADDR(4),
      I4 => \^int_x_reg[15]_0\(9),
      I5 => s_axi_CTRL_ARADDR(3),
      O => rdata(9)
    );
\rdata[9]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => s_axi_CTRL_ARADDR(2),
      I1 => s_axi_CTRL_ARADDR(1),
      I2 => s_axi_CTRL_ARADDR(0),
      O => \rdata[9]_i_2_n_0\
    );
\rdata_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ar_hs,
      D => rdata(0),
      Q => s_axi_CTRL_RDATA(0),
      R => '0'
    );
\rdata_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ar_hs,
      D => \rdata[10]_i_1_n_0\,
      Q => s_axi_CTRL_RDATA(10),
      R => \rdata[15]_i_1_n_0\
    );
\rdata_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ar_hs,
      D => \rdata[11]_i_1_n_0\,
      Q => s_axi_CTRL_RDATA(11),
      R => \rdata[15]_i_1_n_0\
    );
\rdata_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ar_hs,
      D => \rdata[12]_i_1_n_0\,
      Q => s_axi_CTRL_RDATA(12),
      R => \rdata[15]_i_1_n_0\
    );
\rdata_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ar_hs,
      D => \rdata[13]_i_1_n_0\,
      Q => s_axi_CTRL_RDATA(13),
      R => \rdata[15]_i_1_n_0\
    );
\rdata_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ar_hs,
      D => \rdata[14]_i_1_n_0\,
      Q => s_axi_CTRL_RDATA(14),
      R => \rdata[15]_i_1_n_0\
    );
\rdata_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ar_hs,
      D => \rdata[15]_i_3_n_0\,
      Q => s_axi_CTRL_RDATA(15),
      R => \rdata[15]_i_1_n_0\
    );
\rdata_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ar_hs,
      D => rdata(1),
      Q => s_axi_CTRL_RDATA(1),
      R => '0'
    );
\rdata_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ar_hs,
      D => rdata(2),
      Q => s_axi_CTRL_RDATA(2),
      R => '0'
    );
\rdata_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ar_hs,
      D => rdata(3),
      Q => s_axi_CTRL_RDATA(3),
      R => '0'
    );
\rdata_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ar_hs,
      D => \rdata[4]_i_1_n_0\,
      Q => s_axi_CTRL_RDATA(4),
      R => \rdata[15]_i_1_n_0\
    );
\rdata_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ar_hs,
      D => \rdata[5]_i_1_n_0\,
      Q => s_axi_CTRL_RDATA(5),
      R => \rdata[15]_i_1_n_0\
    );
\rdata_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ar_hs,
      D => \rdata[6]_i_1_n_0\,
      Q => s_axi_CTRL_RDATA(6),
      R => \rdata[15]_i_1_n_0\
    );
\rdata_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ar_hs,
      D => rdata(7),
      Q => s_axi_CTRL_RDATA(7),
      R => '0'
    );
\rdata_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ar_hs,
      D => \rdata[8]_i_1_n_0\,
      Q => s_axi_CTRL_RDATA(8),
      R => \rdata[15]_i_1_n_0\
    );
\rdata_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ar_hs,
      D => rdata(9),
      Q => s_axi_CTRL_RDATA(9),
      R => '0'
    );
\tmp14_reg_559[11]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \tmp14_reg_559_reg[15]\(11),
      I1 => \^int_x_reg[15]_0\(11),
      O => \tmp14_reg_559[11]_i_2_n_0\
    );
\tmp14_reg_559[11]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \tmp14_reg_559_reg[15]\(10),
      I1 => \^int_x_reg[15]_0\(10),
      O => \tmp14_reg_559[11]_i_3_n_0\
    );
\tmp14_reg_559[11]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \tmp14_reg_559_reg[15]\(9),
      I1 => \^int_x_reg[15]_0\(9),
      O => \tmp14_reg_559[11]_i_4_n_0\
    );
\tmp14_reg_559[11]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \tmp14_reg_559_reg[15]\(8),
      I1 => \^int_x_reg[15]_0\(8),
      O => \tmp14_reg_559[11]_i_5_n_0\
    );
\tmp14_reg_559[15]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \tmp14_reg_559_reg[15]\(15),
      O => \tmp14_reg_559[15]_i_2_n_0\
    );
\tmp14_reg_559[15]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \tmp14_reg_559_reg[15]\(15),
      I1 => \^int_x_reg[15]_0\(15),
      O => \tmp14_reg_559[15]_i_3_n_0\
    );
\tmp14_reg_559[15]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \tmp14_reg_559_reg[15]\(14),
      I1 => \^int_x_reg[15]_0\(14),
      O => \tmp14_reg_559[15]_i_4_n_0\
    );
\tmp14_reg_559[15]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \tmp14_reg_559_reg[15]\(13),
      I1 => \^int_x_reg[15]_0\(13),
      O => \tmp14_reg_559[15]_i_5_n_0\
    );
\tmp14_reg_559[15]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \tmp14_reg_559_reg[15]\(12),
      I1 => \^int_x_reg[15]_0\(12),
      O => \tmp14_reg_559[15]_i_6_n_0\
    );
\tmp14_reg_559[3]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \tmp14_reg_559_reg[15]\(3),
      I1 => \^int_x_reg[15]_0\(3),
      O => \tmp14_reg_559[3]_i_2_n_0\
    );
\tmp14_reg_559[3]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \tmp14_reg_559_reg[15]\(2),
      I1 => \^int_x_reg[15]_0\(2),
      O => \tmp14_reg_559[3]_i_3_n_0\
    );
\tmp14_reg_559[3]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \tmp14_reg_559_reg[15]\(1),
      I1 => \^int_x_reg[15]_0\(1),
      O => \tmp14_reg_559[3]_i_4_n_0\
    );
\tmp14_reg_559[3]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \tmp14_reg_559_reg[15]\(0),
      I1 => \^int_x_reg[15]_0\(0),
      O => \tmp14_reg_559[3]_i_5_n_0\
    );
\tmp14_reg_559[7]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \tmp14_reg_559_reg[15]\(7),
      I1 => \^int_x_reg[15]_0\(7),
      O => \tmp14_reg_559[7]_i_2_n_0\
    );
\tmp14_reg_559[7]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \tmp14_reg_559_reg[15]\(6),
      I1 => \^int_x_reg[15]_0\(6),
      O => \tmp14_reg_559[7]_i_3_n_0\
    );
\tmp14_reg_559[7]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \tmp14_reg_559_reg[15]\(5),
      I1 => \^int_x_reg[15]_0\(5),
      O => \tmp14_reg_559[7]_i_4_n_0\
    );
\tmp14_reg_559[7]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \tmp14_reg_559_reg[15]\(4),
      I1 => \^int_x_reg[15]_0\(4),
      O => \tmp14_reg_559[7]_i_5_n_0\
    );
\tmp14_reg_559_reg[11]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \tmp14_reg_559_reg[7]_i_1_n_0\,
      CO(3) => \tmp14_reg_559_reg[11]_i_1_n_0\,
      CO(2) => \tmp14_reg_559_reg[11]_i_1_n_1\,
      CO(1) => \tmp14_reg_559_reg[11]_i_1_n_2\,
      CO(0) => \tmp14_reg_559_reg[11]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \tmp14_reg_559_reg[15]\(11 downto 8),
      O(3 downto 0) => O13(11 downto 8),
      S(3) => \tmp14_reg_559[11]_i_2_n_0\,
      S(2) => \tmp14_reg_559[11]_i_3_n_0\,
      S(1) => \tmp14_reg_559[11]_i_4_n_0\,
      S(0) => \tmp14_reg_559[11]_i_5_n_0\
    );
\tmp14_reg_559_reg[15]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \tmp14_reg_559_reg[11]_i_1_n_0\,
      CO(3) => \tmp14_reg_559_reg[15]_i_1_n_0\,
      CO(2) => \tmp14_reg_559_reg[15]_i_1_n_1\,
      CO(1) => \tmp14_reg_559_reg[15]_i_1_n_2\,
      CO(0) => \tmp14_reg_559_reg[15]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => \tmp14_reg_559[15]_i_2_n_0\,
      DI(2 downto 0) => \tmp14_reg_559_reg[15]\(14 downto 12),
      O(3 downto 0) => O13(15 downto 12),
      S(3) => \tmp14_reg_559[15]_i_3_n_0\,
      S(2) => \tmp14_reg_559[15]_i_4_n_0\,
      S(1) => \tmp14_reg_559[15]_i_5_n_0\,
      S(0) => \tmp14_reg_559[15]_i_6_n_0\
    );
\tmp14_reg_559_reg[16]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \tmp14_reg_559_reg[15]_i_1_n_0\,
      CO(3 downto 0) => \NLW_tmp14_reg_559_reg[16]_i_1_CO_UNCONNECTED\(3 downto 0),
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 1) => \NLW_tmp14_reg_559_reg[16]_i_1_O_UNCONNECTED\(3 downto 1),
      O(0) => O13(16),
      S(3 downto 0) => B"0001"
    );
\tmp14_reg_559_reg[3]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \tmp14_reg_559_reg[3]_i_1_n_0\,
      CO(2) => \tmp14_reg_559_reg[3]_i_1_n_1\,
      CO(1) => \tmp14_reg_559_reg[3]_i_1_n_2\,
      CO(0) => \tmp14_reg_559_reg[3]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \tmp14_reg_559_reg[15]\(3 downto 0),
      O(3 downto 0) => O13(3 downto 0),
      S(3) => \tmp14_reg_559[3]_i_2_n_0\,
      S(2) => \tmp14_reg_559[3]_i_3_n_0\,
      S(1) => \tmp14_reg_559[3]_i_4_n_0\,
      S(0) => \tmp14_reg_559[3]_i_5_n_0\
    );
\tmp14_reg_559_reg[7]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \tmp14_reg_559_reg[3]_i_1_n_0\,
      CO(3) => \tmp14_reg_559_reg[7]_i_1_n_0\,
      CO(2) => \tmp14_reg_559_reg[7]_i_1_n_1\,
      CO(1) => \tmp14_reg_559_reg[7]_i_1_n_2\,
      CO(0) => \tmp14_reg_559_reg[7]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \tmp14_reg_559_reg[15]\(7 downto 4),
      O(3 downto 0) => O13(7 downto 4),
      S(3) => \tmp14_reg_559[7]_i_2_n_0\,
      S(2) => \tmp14_reg_559[7]_i_3_n_0\,
      S(1) => \tmp14_reg_559[7]_i_4_n_0\,
      S(0) => \tmp14_reg_559[7]_i_5_n_0\
    );
\waddr[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"BF80"
    )
        port map (
      I0 => s_axi_CTRL_AWADDR(0),
      I1 => \^fsm_onehot_wstate_reg[1]_0\,
      I2 => s_axi_CTRL_AWVALID,
      I3 => \waddr_reg_n_0_[2]\,
      O => \waddr[2]_i_1_n_0\
    );
\waddr[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"BF80"
    )
        port map (
      I0 => s_axi_CTRL_AWADDR(1),
      I1 => \^fsm_onehot_wstate_reg[1]_0\,
      I2 => s_axi_CTRL_AWVALID,
      I3 => \waddr_reg_n_0_[3]\,
      O => \waddr[3]_i_1_n_0\
    );
\waddr[4]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"BF80"
    )
        port map (
      I0 => s_axi_CTRL_AWADDR(2),
      I1 => \^fsm_onehot_wstate_reg[1]_0\,
      I2 => s_axi_CTRL_AWVALID,
      I3 => \waddr_reg_n_0_[4]\,
      O => \waddr[4]_i_1_n_0\
    );
\waddr_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => \waddr[2]_i_1_n_0\,
      Q => \waddr_reg_n_0_[2]\,
      R => '0'
    );
\waddr_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => \waddr[3]_i_1_n_0\,
      Q => \waddr_reg_n_0_[3]\,
      R => '0'
    );
\waddr_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => \waddr[4]_i_1_n_0\,
      Q => \waddr_reg_n_0_[4]\,
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_fir_filter_0_1_fir_filter_am_addmul_16s_16s_7ns_25_4_1_DSP48_0 is
  port (
    PCOUT : out STD_LOGIC_VECTOR ( 47 downto 0 );
    ap_enable_reg_pp0_iter0 : in STD_LOGIC;
    ap_clk : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 15 downto 0 );
    p_reg_reg_0 : in STD_LOGIC_VECTOR ( 15 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_fir_filter_0_1_fir_filter_am_addmul_16s_16s_7ns_25_4_1_DSP48_0 : entity is "fir_filter_am_addmul_16s_16s_7ns_25_4_1_DSP48_0";
end design_1_fir_filter_0_1_fir_filter_am_addmul_16s_16s_7ns_25_4_1_DSP48_0;

architecture STRUCTURE of design_1_fir_filter_0_1_fir_filter_am_addmul_16s_16s_7ns_25_4_1_DSP48_0 is
  signal NLW_p_reg_reg_CARRYCASCOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_p_reg_reg_MULTSIGNOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_p_reg_reg_OVERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_p_reg_reg_PATTERNBDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_p_reg_reg_PATTERNDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_p_reg_reg_UNDERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_p_reg_reg_ACOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal NLW_p_reg_reg_BCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal NLW_p_reg_reg_CARRYOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_p_reg_reg_P_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 0 );
begin
p_reg_reg: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 2,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 2,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 1,
      BREG => 1,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => true,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29) => p_reg_reg_0(15),
      A(28) => p_reg_reg_0(15),
      A(27) => p_reg_reg_0(15),
      A(26) => p_reg_reg_0(15),
      A(25) => p_reg_reg_0(15),
      A(24) => p_reg_reg_0(15),
      A(23) => p_reg_reg_0(15),
      A(22) => p_reg_reg_0(15),
      A(21) => p_reg_reg_0(15),
      A(20) => p_reg_reg_0(15),
      A(19) => p_reg_reg_0(15),
      A(18) => p_reg_reg_0(15),
      A(17) => p_reg_reg_0(15),
      A(16) => p_reg_reg_0(15),
      A(15 downto 0) => p_reg_reg_0(15 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => NLW_p_reg_reg_ACOUT_UNCONNECTED(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17 downto 0) => B"000000000001100110",
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => NLW_p_reg_reg_BCOUT_UNCONNECTED(17 downto 0),
      C(47 downto 0) => B"111111111111111111111111111111111111111111111111",
      CARRYCASCIN => '0',
      CARRYCASCOUT => NLW_p_reg_reg_CARRYCASCOUT_UNCONNECTED,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => NLW_p_reg_reg_CARRYOUT_UNCONNECTED(3 downto 0),
      CEA1 => ap_enable_reg_pp0_iter0,
      CEA2 => ap_enable_reg_pp0_iter0,
      CEAD => '1',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '1',
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => ap_enable_reg_pp0_iter0,
      CEINMODE => '0',
      CEM => '1',
      CEP => '1',
      CLK => ap_clk,
      D(24) => Q(15),
      D(23) => Q(15),
      D(22) => Q(15),
      D(21) => Q(15),
      D(20) => Q(15),
      D(19) => Q(15),
      D(18) => Q(15),
      D(17) => Q(15),
      D(16) => Q(15),
      D(15 downto 0) => Q(15 downto 0),
      INMODE(4 downto 0) => B"00100",
      MULTSIGNIN => '0',
      MULTSIGNOUT => NLW_p_reg_reg_MULTSIGNOUT_UNCONNECTED,
      OPMODE(6 downto 0) => B"0000101",
      OVERFLOW => NLW_p_reg_reg_OVERFLOW_UNCONNECTED,
      P(47 downto 0) => NLW_p_reg_reg_P_UNCONNECTED(47 downto 0),
      PATTERNBDETECT => NLW_p_reg_reg_PATTERNBDETECT_UNCONNECTED,
      PATTERNDETECT => NLW_p_reg_reg_PATTERNDETECT_UNCONNECTED,
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47 downto 0) => PCOUT(47 downto 0),
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => '0',
      RSTP => '0',
      UNDERFLOW => NLW_p_reg_reg_UNDERFLOW_UNCONNECTED
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_21s_25_4_1_DSP48_0 is
  port (
    P : out STD_LOGIC_VECTOR ( 24 downto 0 );
    ap_enable_reg_pp0_iter0 : in STD_LOGIC;
    ap_clk : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 15 downto 0 );
    ACOUT : in STD_LOGIC_VECTOR ( 29 downto 0 );
    p_shl_fu_432_p1 : in STD_LOGIC_VECTOR ( 16 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_21s_25_4_1_DSP48_0 : entity is "fir_filter_ama_addmuladd_16s_16s_7ns_21s_25_4_1_DSP48_0";
end design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_21s_25_4_1_DSP48_0;

architecture STRUCTURE of design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_21s_25_4_1_DSP48_0 is
  signal C : STD_LOGIC_VECTOR ( 20 downto 2 );
  signal p_reg_reg_i_10_n_0 : STD_LOGIC;
  signal p_reg_reg_i_11_n_0 : STD_LOGIC;
  signal p_reg_reg_i_12_n_0 : STD_LOGIC;
  signal p_reg_reg_i_13_n_0 : STD_LOGIC;
  signal p_reg_reg_i_14_n_0 : STD_LOGIC;
  signal p_reg_reg_i_15_n_0 : STD_LOGIC;
  signal p_reg_reg_i_16_n_0 : STD_LOGIC;
  signal p_reg_reg_i_17_n_0 : STD_LOGIC;
  signal p_reg_reg_i_18_n_0 : STD_LOGIC;
  signal p_reg_reg_i_19_n_0 : STD_LOGIC;
  signal p_reg_reg_i_1_n_2 : STD_LOGIC;
  signal p_reg_reg_i_1_n_3 : STD_LOGIC;
  signal p_reg_reg_i_20_n_0 : STD_LOGIC;
  signal p_reg_reg_i_21_n_0 : STD_LOGIC;
  signal p_reg_reg_i_22_n_0 : STD_LOGIC;
  signal p_reg_reg_i_23_n_0 : STD_LOGIC;
  signal p_reg_reg_i_2_n_0 : STD_LOGIC;
  signal p_reg_reg_i_2_n_1 : STD_LOGIC;
  signal p_reg_reg_i_2_n_2 : STD_LOGIC;
  signal p_reg_reg_i_2_n_3 : STD_LOGIC;
  signal p_reg_reg_i_3_n_0 : STD_LOGIC;
  signal p_reg_reg_i_3_n_1 : STD_LOGIC;
  signal p_reg_reg_i_3_n_2 : STD_LOGIC;
  signal p_reg_reg_i_3_n_3 : STD_LOGIC;
  signal p_reg_reg_i_4_n_0 : STD_LOGIC;
  signal p_reg_reg_i_4_n_1 : STD_LOGIC;
  signal p_reg_reg_i_4_n_2 : STD_LOGIC;
  signal p_reg_reg_i_4_n_3 : STD_LOGIC;
  signal p_reg_reg_i_5_n_0 : STD_LOGIC;
  signal p_reg_reg_i_5_n_1 : STD_LOGIC;
  signal p_reg_reg_i_5_n_2 : STD_LOGIC;
  signal p_reg_reg_i_5_n_3 : STD_LOGIC;
  signal p_reg_reg_i_6_n_0 : STD_LOGIC;
  signal \p_reg_reg_i_7__0_n_0\ : STD_LOGIC;
  signal \p_reg_reg_i_8__0_n_0\ : STD_LOGIC;
  signal p_reg_reg_i_9_n_0 : STD_LOGIC;
  signal NLW_p_reg_reg_CARRYCASCOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_p_reg_reg_MULTSIGNOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_p_reg_reg_OVERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_p_reg_reg_PATTERNBDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_p_reg_reg_PATTERNDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_p_reg_reg_UNDERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_p_reg_reg_ACOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal NLW_p_reg_reg_BCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal NLW_p_reg_reg_CARRYOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_p_reg_reg_P_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 25 );
  signal NLW_p_reg_reg_PCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal NLW_p_reg_reg_i_1_CO_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal NLW_p_reg_reg_i_1_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 to 3 );
begin
p_reg_reg: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 2,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 2,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "CASCADE",
      BCASCREG => 1,
      BREG => 1,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 0,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => true,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29 downto 0) => B"111111111111111111111111111111",
      ACIN(29 downto 0) => ACOUT(29 downto 0),
      ACOUT(29 downto 0) => NLW_p_reg_reg_ACOUT_UNCONNECTED(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17 downto 0) => B"000000000001111010",
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => NLW_p_reg_reg_BCOUT_UNCONNECTED(17 downto 0),
      C(47) => C(20),
      C(46) => C(20),
      C(45) => C(20),
      C(44) => C(20),
      C(43) => C(20),
      C(42) => C(20),
      C(41) => C(20),
      C(40) => C(20),
      C(39) => C(20),
      C(38) => C(20),
      C(37) => C(20),
      C(36) => C(20),
      C(35) => C(20),
      C(34) => C(20),
      C(33) => C(20),
      C(32) => C(20),
      C(31) => C(20),
      C(30) => C(20),
      C(29) => C(20),
      C(28) => C(20),
      C(27) => C(20),
      C(26) => C(20),
      C(25) => C(20),
      C(24) => C(20),
      C(23) => C(20),
      C(22) => C(20),
      C(21) => C(20),
      C(20 downto 2) => C(20 downto 2),
      C(1) => p_shl_fu_432_p1(0),
      C(0) => '0',
      CARRYCASCIN => '0',
      CARRYCASCOUT => NLW_p_reg_reg_CARRYCASCOUT_UNCONNECTED,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => NLW_p_reg_reg_CARRYOUT_UNCONNECTED(3 downto 0),
      CEA1 => ap_enable_reg_pp0_iter0,
      CEA2 => ap_enable_reg_pp0_iter0,
      CEAD => '1',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '1',
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => ap_enable_reg_pp0_iter0,
      CEINMODE => '0',
      CEM => '1',
      CEP => '1',
      CLK => ap_clk,
      D(24) => Q(15),
      D(23) => Q(15),
      D(22) => Q(15),
      D(21) => Q(15),
      D(20) => Q(15),
      D(19) => Q(15),
      D(18) => Q(15),
      D(17) => Q(15),
      D(16) => Q(15),
      D(15 downto 0) => Q(15 downto 0),
      INMODE(4 downto 0) => B"00100",
      MULTSIGNIN => '0',
      MULTSIGNOUT => NLW_p_reg_reg_MULTSIGNOUT_UNCONNECTED,
      OPMODE(6 downto 0) => B"0110101",
      OVERFLOW => NLW_p_reg_reg_OVERFLOW_UNCONNECTED,
      P(47 downto 25) => NLW_p_reg_reg_P_UNCONNECTED(47 downto 25),
      P(24 downto 0) => P(24 downto 0),
      PATTERNBDETECT => NLW_p_reg_reg_PATTERNBDETECT_UNCONNECTED,
      PATTERNDETECT => NLW_p_reg_reg_PATTERNDETECT_UNCONNECTED,
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47 downto 0) => NLW_p_reg_reg_PCOUT_UNCONNECTED(47 downto 0),
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => '0',
      RSTP => '0',
      UNDERFLOW => NLW_p_reg_reg_UNDERFLOW_UNCONNECTED
    );
p_reg_reg_i_1: unisim.vcomponents.CARRY4
     port map (
      CI => p_reg_reg_i_2_n_0,
      CO(3 downto 2) => NLW_p_reg_reg_i_1_CO_UNCONNECTED(3 downto 2),
      CO(1) => p_reg_reg_i_1_n_2,
      CO(0) => p_reg_reg_i_1_n_3,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1) => p_shl_fu_432_p1(15),
      DI(0) => p_reg_reg_i_6_n_0,
      O(3) => NLW_p_reg_reg_i_1_O_UNCONNECTED(3),
      O(2 downto 0) => C(20 downto 18),
      S(3 downto 2) => B"01",
      S(1) => \p_reg_reg_i_7__0_n_0\,
      S(0) => \p_reg_reg_i_8__0_n_0\
    );
p_reg_reg_i_10: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => p_shl_fu_432_p1(13),
      I1 => p_shl_fu_432_p1(15),
      O => p_reg_reg_i_10_n_0
    );
p_reg_reg_i_11: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => p_shl_fu_432_p1(12),
      I1 => p_shl_fu_432_p1(14),
      O => p_reg_reg_i_11_n_0
    );
p_reg_reg_i_12: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => p_shl_fu_432_p1(11),
      I1 => p_shl_fu_432_p1(13),
      O => p_reg_reg_i_12_n_0
    );
p_reg_reg_i_13: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => p_shl_fu_432_p1(10),
      I1 => p_shl_fu_432_p1(12),
      O => p_reg_reg_i_13_n_0
    );
p_reg_reg_i_14: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => p_shl_fu_432_p1(9),
      I1 => p_shl_fu_432_p1(11),
      O => p_reg_reg_i_14_n_0
    );
p_reg_reg_i_15: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => p_shl_fu_432_p1(8),
      I1 => p_shl_fu_432_p1(10),
      O => p_reg_reg_i_15_n_0
    );
p_reg_reg_i_16: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => p_shl_fu_432_p1(7),
      I1 => p_shl_fu_432_p1(9),
      O => p_reg_reg_i_16_n_0
    );
p_reg_reg_i_17: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => p_shl_fu_432_p1(6),
      I1 => p_shl_fu_432_p1(8),
      O => p_reg_reg_i_17_n_0
    );
p_reg_reg_i_18: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => p_shl_fu_432_p1(5),
      I1 => p_shl_fu_432_p1(7),
      O => p_reg_reg_i_18_n_0
    );
p_reg_reg_i_19: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => p_shl_fu_432_p1(4),
      I1 => p_shl_fu_432_p1(6),
      O => p_reg_reg_i_19_n_0
    );
p_reg_reg_i_2: unisim.vcomponents.CARRY4
     port map (
      CI => p_reg_reg_i_3_n_0,
      CO(3) => p_reg_reg_i_2_n_0,
      CO(2) => p_reg_reg_i_2_n_1,
      CO(1) => p_reg_reg_i_2_n_2,
      CO(0) => p_reg_reg_i_2_n_3,
      CYINIT => '0',
      DI(3) => p_shl_fu_432_p1(16),
      DI(2 downto 0) => p_shl_fu_432_p1(13 downto 11),
      O(3 downto 0) => C(17 downto 14),
      S(3) => p_reg_reg_i_9_n_0,
      S(2) => p_reg_reg_i_10_n_0,
      S(1) => p_reg_reg_i_11_n_0,
      S(0) => p_reg_reg_i_12_n_0
    );
p_reg_reg_i_20: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => p_shl_fu_432_p1(3),
      I1 => p_shl_fu_432_p1(5),
      O => p_reg_reg_i_20_n_0
    );
p_reg_reg_i_21: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => p_shl_fu_432_p1(2),
      I1 => p_shl_fu_432_p1(4),
      O => p_reg_reg_i_21_n_0
    );
p_reg_reg_i_22: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => p_shl_fu_432_p1(1),
      I1 => p_shl_fu_432_p1(3),
      O => p_reg_reg_i_22_n_0
    );
p_reg_reg_i_23: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => p_shl_fu_432_p1(0),
      I1 => p_shl_fu_432_p1(2),
      O => p_reg_reg_i_23_n_0
    );
p_reg_reg_i_3: unisim.vcomponents.CARRY4
     port map (
      CI => p_reg_reg_i_4_n_0,
      CO(3) => p_reg_reg_i_3_n_0,
      CO(2) => p_reg_reg_i_3_n_1,
      CO(1) => p_reg_reg_i_3_n_2,
      CO(0) => p_reg_reg_i_3_n_3,
      CYINIT => '0',
      DI(3 downto 0) => p_shl_fu_432_p1(10 downto 7),
      O(3 downto 0) => C(13 downto 10),
      S(3) => p_reg_reg_i_13_n_0,
      S(2) => p_reg_reg_i_14_n_0,
      S(1) => p_reg_reg_i_15_n_0,
      S(0) => p_reg_reg_i_16_n_0
    );
p_reg_reg_i_4: unisim.vcomponents.CARRY4
     port map (
      CI => p_reg_reg_i_5_n_0,
      CO(3) => p_reg_reg_i_4_n_0,
      CO(2) => p_reg_reg_i_4_n_1,
      CO(1) => p_reg_reg_i_4_n_2,
      CO(0) => p_reg_reg_i_4_n_3,
      CYINIT => '0',
      DI(3 downto 0) => p_shl_fu_432_p1(6 downto 3),
      O(3 downto 0) => C(9 downto 6),
      S(3) => p_reg_reg_i_17_n_0,
      S(2) => p_reg_reg_i_18_n_0,
      S(1) => p_reg_reg_i_19_n_0,
      S(0) => p_reg_reg_i_20_n_0
    );
p_reg_reg_i_5: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => p_reg_reg_i_5_n_0,
      CO(2) => p_reg_reg_i_5_n_1,
      CO(1) => p_reg_reg_i_5_n_2,
      CO(0) => p_reg_reg_i_5_n_3,
      CYINIT => '0',
      DI(3 downto 1) => p_shl_fu_432_p1(2 downto 0),
      DI(0) => '0',
      O(3 downto 0) => C(5 downto 2),
      S(3) => p_reg_reg_i_21_n_0,
      S(2) => p_reg_reg_i_22_n_0,
      S(1) => p_reg_reg_i_23_n_0,
      S(0) => p_shl_fu_432_p1(1)
    );
p_reg_reg_i_6: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => p_shl_fu_432_p1(16),
      O => p_reg_reg_i_6_n_0
    );
\p_reg_reg_i_7__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => p_shl_fu_432_p1(15),
      I1 => p_shl_fu_432_p1(16),
      O => \p_reg_reg_i_7__0_n_0\
    );
\p_reg_reg_i_8__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => p_shl_fu_432_p1(16),
      I1 => p_shl_fu_432_p1(15),
      O => \p_reg_reg_i_8__0_n_0\
    );
p_reg_reg_i_9: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => p_shl_fu_432_p1(16),
      I1 => p_shl_fu_432_p1(14),
      O => p_reg_reg_i_9_n_0
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_25s_25_4_1_DSP48_0 is
  port (
    ACOUT : out STD_LOGIC_VECTOR ( 29 downto 0 );
    D : out STD_LOGIC_VECTOR ( 24 downto 0 );
    ap_enable_reg_pp0_iter0 : in STD_LOGIC;
    ap_clk : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 15 downto 0 );
    p_reg_reg_0 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    PCOUT : in STD_LOGIC_VECTOR ( 47 downto 0 );
    \add_ln34_4_reg_590_reg[24]\ : in STD_LOGIC_VECTOR ( 20 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_25s_25_4_1_DSP48_0 : entity is "fir_filter_ama_addmuladd_16s_16s_7ns_25s_25_4_1_DSP48_0";
end design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_25s_25_4_1_DSP48_0;

architecture STRUCTURE of design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_25s_25_4_1_DSP48_0 is
  signal \add_ln34_4_reg_590[13]_i_2_n_0\ : STD_LOGIC;
  signal \add_ln34_4_reg_590[13]_i_3_n_0\ : STD_LOGIC;
  signal \add_ln34_4_reg_590[13]_i_4_n_0\ : STD_LOGIC;
  signal \add_ln34_4_reg_590[13]_i_5_n_0\ : STD_LOGIC;
  signal \add_ln34_4_reg_590[17]_i_2_n_0\ : STD_LOGIC;
  signal \add_ln34_4_reg_590[17]_i_3_n_0\ : STD_LOGIC;
  signal \add_ln34_4_reg_590[17]_i_4_n_0\ : STD_LOGIC;
  signal \add_ln34_4_reg_590[17]_i_5_n_0\ : STD_LOGIC;
  signal \add_ln34_4_reg_590[21]_i_2_n_0\ : STD_LOGIC;
  signal \add_ln34_4_reg_590[21]_i_3_n_0\ : STD_LOGIC;
  signal \add_ln34_4_reg_590[21]_i_4_n_0\ : STD_LOGIC;
  signal \add_ln34_4_reg_590[21]_i_5_n_0\ : STD_LOGIC;
  signal \add_ln34_4_reg_590[24]_i_2_n_0\ : STD_LOGIC;
  signal \add_ln34_4_reg_590[24]_i_3_n_0\ : STD_LOGIC;
  signal \add_ln34_4_reg_590[24]_i_4_n_0\ : STD_LOGIC;
  signal \add_ln34_4_reg_590[24]_i_5_n_0\ : STD_LOGIC;
  signal \add_ln34_4_reg_590[5]_i_2_n_0\ : STD_LOGIC;
  signal \add_ln34_4_reg_590[5]_i_3_n_0\ : STD_LOGIC;
  signal \add_ln34_4_reg_590[5]_i_4_n_0\ : STD_LOGIC;
  signal \add_ln34_4_reg_590[5]_i_5_n_0\ : STD_LOGIC;
  signal \add_ln34_4_reg_590[9]_i_2_n_0\ : STD_LOGIC;
  signal \add_ln34_4_reg_590[9]_i_3_n_0\ : STD_LOGIC;
  signal \add_ln34_4_reg_590[9]_i_4_n_0\ : STD_LOGIC;
  signal \add_ln34_4_reg_590[9]_i_5_n_0\ : STD_LOGIC;
  signal \add_ln34_4_reg_590_reg[13]_i_1_n_0\ : STD_LOGIC;
  signal \add_ln34_4_reg_590_reg[13]_i_1_n_1\ : STD_LOGIC;
  signal \add_ln34_4_reg_590_reg[13]_i_1_n_2\ : STD_LOGIC;
  signal \add_ln34_4_reg_590_reg[13]_i_1_n_3\ : STD_LOGIC;
  signal \add_ln34_4_reg_590_reg[17]_i_1_n_0\ : STD_LOGIC;
  signal \add_ln34_4_reg_590_reg[17]_i_1_n_1\ : STD_LOGIC;
  signal \add_ln34_4_reg_590_reg[17]_i_1_n_2\ : STD_LOGIC;
  signal \add_ln34_4_reg_590_reg[17]_i_1_n_3\ : STD_LOGIC;
  signal \add_ln34_4_reg_590_reg[21]_i_1_n_0\ : STD_LOGIC;
  signal \add_ln34_4_reg_590_reg[21]_i_1_n_1\ : STD_LOGIC;
  signal \add_ln34_4_reg_590_reg[21]_i_1_n_2\ : STD_LOGIC;
  signal \add_ln34_4_reg_590_reg[21]_i_1_n_3\ : STD_LOGIC;
  signal \add_ln34_4_reg_590_reg[24]_i_1_n_2\ : STD_LOGIC;
  signal \add_ln34_4_reg_590_reg[24]_i_1_n_3\ : STD_LOGIC;
  signal \add_ln34_4_reg_590_reg[5]_i_1_n_0\ : STD_LOGIC;
  signal \add_ln34_4_reg_590_reg[5]_i_1_n_1\ : STD_LOGIC;
  signal \add_ln34_4_reg_590_reg[5]_i_1_n_2\ : STD_LOGIC;
  signal \add_ln34_4_reg_590_reg[5]_i_1_n_3\ : STD_LOGIC;
  signal \add_ln34_4_reg_590_reg[9]_i_1_n_0\ : STD_LOGIC;
  signal \add_ln34_4_reg_590_reg[9]_i_1_n_1\ : STD_LOGIC;
  signal \add_ln34_4_reg_590_reg[9]_i_1_n_2\ : STD_LOGIC;
  signal \add_ln34_4_reg_590_reg[9]_i_1_n_3\ : STD_LOGIC;
  signal p_reg_reg_n_100 : STD_LOGIC;
  signal p_reg_reg_n_101 : STD_LOGIC;
  signal p_reg_reg_n_102 : STD_LOGIC;
  signal p_reg_reg_n_103 : STD_LOGIC;
  signal p_reg_reg_n_81 : STD_LOGIC;
  signal p_reg_reg_n_82 : STD_LOGIC;
  signal p_reg_reg_n_83 : STD_LOGIC;
  signal p_reg_reg_n_84 : STD_LOGIC;
  signal p_reg_reg_n_85 : STD_LOGIC;
  signal p_reg_reg_n_86 : STD_LOGIC;
  signal p_reg_reg_n_87 : STD_LOGIC;
  signal p_reg_reg_n_88 : STD_LOGIC;
  signal p_reg_reg_n_89 : STD_LOGIC;
  signal p_reg_reg_n_90 : STD_LOGIC;
  signal p_reg_reg_n_91 : STD_LOGIC;
  signal p_reg_reg_n_92 : STD_LOGIC;
  signal p_reg_reg_n_93 : STD_LOGIC;
  signal p_reg_reg_n_94 : STD_LOGIC;
  signal p_reg_reg_n_95 : STD_LOGIC;
  signal p_reg_reg_n_96 : STD_LOGIC;
  signal p_reg_reg_n_97 : STD_LOGIC;
  signal p_reg_reg_n_98 : STD_LOGIC;
  signal p_reg_reg_n_99 : STD_LOGIC;
  signal \NLW_add_ln34_4_reg_590_reg[24]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_add_ln34_4_reg_590_reg[24]_i_1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal NLW_p_reg_reg_CARRYCASCOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_p_reg_reg_MULTSIGNOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_p_reg_reg_OVERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_p_reg_reg_PATTERNBDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_p_reg_reg_PATTERNDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_p_reg_reg_UNDERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_p_reg_reg_BCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal NLW_p_reg_reg_CARRYOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_p_reg_reg_P_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 25 );
  signal NLW_p_reg_reg_PCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 0 );
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \add_ln34_4_reg_590_reg[13]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \add_ln34_4_reg_590_reg[17]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \add_ln34_4_reg_590_reg[21]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \add_ln34_4_reg_590_reg[24]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \add_ln34_4_reg_590_reg[5]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \add_ln34_4_reg_590_reg[9]_i_1\ : label is 35;
begin
\add_ln34_4_reg_590[13]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \add_ln34_4_reg_590_reg[24]\(11),
      I1 => p_reg_reg_n_92,
      O => \add_ln34_4_reg_590[13]_i_2_n_0\
    );
\add_ln34_4_reg_590[13]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \add_ln34_4_reg_590_reg[24]\(10),
      I1 => p_reg_reg_n_93,
      O => \add_ln34_4_reg_590[13]_i_3_n_0\
    );
\add_ln34_4_reg_590[13]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \add_ln34_4_reg_590_reg[24]\(9),
      I1 => p_reg_reg_n_94,
      O => \add_ln34_4_reg_590[13]_i_4_n_0\
    );
\add_ln34_4_reg_590[13]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \add_ln34_4_reg_590_reg[24]\(8),
      I1 => p_reg_reg_n_95,
      O => \add_ln34_4_reg_590[13]_i_5_n_0\
    );
\add_ln34_4_reg_590[17]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \add_ln34_4_reg_590_reg[24]\(15),
      I1 => p_reg_reg_n_88,
      O => \add_ln34_4_reg_590[17]_i_2_n_0\
    );
\add_ln34_4_reg_590[17]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \add_ln34_4_reg_590_reg[24]\(14),
      I1 => p_reg_reg_n_89,
      O => \add_ln34_4_reg_590[17]_i_3_n_0\
    );
\add_ln34_4_reg_590[17]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \add_ln34_4_reg_590_reg[24]\(13),
      I1 => p_reg_reg_n_90,
      O => \add_ln34_4_reg_590[17]_i_4_n_0\
    );
\add_ln34_4_reg_590[17]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \add_ln34_4_reg_590_reg[24]\(12),
      I1 => p_reg_reg_n_91,
      O => \add_ln34_4_reg_590[17]_i_5_n_0\
    );
\add_ln34_4_reg_590[21]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \add_ln34_4_reg_590_reg[24]\(19),
      I1 => p_reg_reg_n_84,
      O => \add_ln34_4_reg_590[21]_i_2_n_0\
    );
\add_ln34_4_reg_590[21]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \add_ln34_4_reg_590_reg[24]\(18),
      I1 => p_reg_reg_n_85,
      O => \add_ln34_4_reg_590[21]_i_3_n_0\
    );
\add_ln34_4_reg_590[21]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \add_ln34_4_reg_590_reg[24]\(17),
      I1 => p_reg_reg_n_86,
      O => \add_ln34_4_reg_590[21]_i_4_n_0\
    );
\add_ln34_4_reg_590[21]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \add_ln34_4_reg_590_reg[24]\(16),
      I1 => p_reg_reg_n_87,
      O => \add_ln34_4_reg_590[21]_i_5_n_0\
    );
\add_ln34_4_reg_590[24]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => p_reg_reg_n_83,
      O => \add_ln34_4_reg_590[24]_i_2_n_0\
    );
\add_ln34_4_reg_590[24]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => p_reg_reg_n_82,
      I1 => p_reg_reg_n_81,
      O => \add_ln34_4_reg_590[24]_i_3_n_0\
    );
\add_ln34_4_reg_590[24]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => p_reg_reg_n_83,
      I1 => p_reg_reg_n_82,
      O => \add_ln34_4_reg_590[24]_i_4_n_0\
    );
\add_ln34_4_reg_590[24]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => p_reg_reg_n_83,
      I1 => \add_ln34_4_reg_590_reg[24]\(20),
      O => \add_ln34_4_reg_590[24]_i_5_n_0\
    );
\add_ln34_4_reg_590[5]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \add_ln34_4_reg_590_reg[24]\(3),
      I1 => p_reg_reg_n_100,
      O => \add_ln34_4_reg_590[5]_i_2_n_0\
    );
\add_ln34_4_reg_590[5]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \add_ln34_4_reg_590_reg[24]\(2),
      I1 => p_reg_reg_n_101,
      O => \add_ln34_4_reg_590[5]_i_3_n_0\
    );
\add_ln34_4_reg_590[5]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \add_ln34_4_reg_590_reg[24]\(1),
      I1 => p_reg_reg_n_102,
      O => \add_ln34_4_reg_590[5]_i_4_n_0\
    );
\add_ln34_4_reg_590[5]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \add_ln34_4_reg_590_reg[24]\(0),
      I1 => p_reg_reg_n_103,
      O => \add_ln34_4_reg_590[5]_i_5_n_0\
    );
\add_ln34_4_reg_590[9]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \add_ln34_4_reg_590_reg[24]\(7),
      I1 => p_reg_reg_n_96,
      O => \add_ln34_4_reg_590[9]_i_2_n_0\
    );
\add_ln34_4_reg_590[9]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \add_ln34_4_reg_590_reg[24]\(6),
      I1 => p_reg_reg_n_97,
      O => \add_ln34_4_reg_590[9]_i_3_n_0\
    );
\add_ln34_4_reg_590[9]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \add_ln34_4_reg_590_reg[24]\(5),
      I1 => p_reg_reg_n_98,
      O => \add_ln34_4_reg_590[9]_i_4_n_0\
    );
\add_ln34_4_reg_590[9]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \add_ln34_4_reg_590_reg[24]\(4),
      I1 => p_reg_reg_n_99,
      O => \add_ln34_4_reg_590[9]_i_5_n_0\
    );
\add_ln34_4_reg_590_reg[13]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \add_ln34_4_reg_590_reg[9]_i_1_n_0\,
      CO(3) => \add_ln34_4_reg_590_reg[13]_i_1_n_0\,
      CO(2) => \add_ln34_4_reg_590_reg[13]_i_1_n_1\,
      CO(1) => \add_ln34_4_reg_590_reg[13]_i_1_n_2\,
      CO(0) => \add_ln34_4_reg_590_reg[13]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \add_ln34_4_reg_590_reg[24]\(11 downto 8),
      O(3 downto 0) => D(13 downto 10),
      S(3) => \add_ln34_4_reg_590[13]_i_2_n_0\,
      S(2) => \add_ln34_4_reg_590[13]_i_3_n_0\,
      S(1) => \add_ln34_4_reg_590[13]_i_4_n_0\,
      S(0) => \add_ln34_4_reg_590[13]_i_5_n_0\
    );
\add_ln34_4_reg_590_reg[17]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \add_ln34_4_reg_590_reg[13]_i_1_n_0\,
      CO(3) => \add_ln34_4_reg_590_reg[17]_i_1_n_0\,
      CO(2) => \add_ln34_4_reg_590_reg[17]_i_1_n_1\,
      CO(1) => \add_ln34_4_reg_590_reg[17]_i_1_n_2\,
      CO(0) => \add_ln34_4_reg_590_reg[17]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \add_ln34_4_reg_590_reg[24]\(15 downto 12),
      O(3 downto 0) => D(17 downto 14),
      S(3) => \add_ln34_4_reg_590[17]_i_2_n_0\,
      S(2) => \add_ln34_4_reg_590[17]_i_3_n_0\,
      S(1) => \add_ln34_4_reg_590[17]_i_4_n_0\,
      S(0) => \add_ln34_4_reg_590[17]_i_5_n_0\
    );
\add_ln34_4_reg_590_reg[21]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \add_ln34_4_reg_590_reg[17]_i_1_n_0\,
      CO(3) => \add_ln34_4_reg_590_reg[21]_i_1_n_0\,
      CO(2) => \add_ln34_4_reg_590_reg[21]_i_1_n_1\,
      CO(1) => \add_ln34_4_reg_590_reg[21]_i_1_n_2\,
      CO(0) => \add_ln34_4_reg_590_reg[21]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \add_ln34_4_reg_590_reg[24]\(19 downto 16),
      O(3 downto 0) => D(21 downto 18),
      S(3) => \add_ln34_4_reg_590[21]_i_2_n_0\,
      S(2) => \add_ln34_4_reg_590[21]_i_3_n_0\,
      S(1) => \add_ln34_4_reg_590[21]_i_4_n_0\,
      S(0) => \add_ln34_4_reg_590[21]_i_5_n_0\
    );
\add_ln34_4_reg_590_reg[24]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \add_ln34_4_reg_590_reg[21]_i_1_n_0\,
      CO(3 downto 2) => \NLW_add_ln34_4_reg_590_reg[24]_i_1_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \add_ln34_4_reg_590_reg[24]_i_1_n_2\,
      CO(0) => \add_ln34_4_reg_590_reg[24]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1) => p_reg_reg_n_83,
      DI(0) => \add_ln34_4_reg_590[24]_i_2_n_0\,
      O(3) => \NLW_add_ln34_4_reg_590_reg[24]_i_1_O_UNCONNECTED\(3),
      O(2 downto 0) => D(24 downto 22),
      S(3) => '0',
      S(2) => \add_ln34_4_reg_590[24]_i_3_n_0\,
      S(1) => \add_ln34_4_reg_590[24]_i_4_n_0\,
      S(0) => \add_ln34_4_reg_590[24]_i_5_n_0\
    );
\add_ln34_4_reg_590_reg[5]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \add_ln34_4_reg_590_reg[5]_i_1_n_0\,
      CO(2) => \add_ln34_4_reg_590_reg[5]_i_1_n_1\,
      CO(1) => \add_ln34_4_reg_590_reg[5]_i_1_n_2\,
      CO(0) => \add_ln34_4_reg_590_reg[5]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \add_ln34_4_reg_590_reg[24]\(3 downto 0),
      O(3 downto 0) => D(5 downto 2),
      S(3) => \add_ln34_4_reg_590[5]_i_2_n_0\,
      S(2) => \add_ln34_4_reg_590[5]_i_3_n_0\,
      S(1) => \add_ln34_4_reg_590[5]_i_4_n_0\,
      S(0) => \add_ln34_4_reg_590[5]_i_5_n_0\
    );
\add_ln34_4_reg_590_reg[9]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \add_ln34_4_reg_590_reg[5]_i_1_n_0\,
      CO(3) => \add_ln34_4_reg_590_reg[9]_i_1_n_0\,
      CO(2) => \add_ln34_4_reg_590_reg[9]_i_1_n_1\,
      CO(1) => \add_ln34_4_reg_590_reg[9]_i_1_n_2\,
      CO(0) => \add_ln34_4_reg_590_reg[9]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \add_ln34_4_reg_590_reg[24]\(7 downto 4),
      O(3 downto 0) => D(9 downto 6),
      S(3) => \add_ln34_4_reg_590[9]_i_2_n_0\,
      S(2) => \add_ln34_4_reg_590[9]_i_3_n_0\,
      S(1) => \add_ln34_4_reg_590[9]_i_4_n_0\,
      S(0) => \add_ln34_4_reg_590[9]_i_5_n_0\
    );
p_reg_reg: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 1,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 2,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 1,
      BREG => 1,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => true,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29) => p_reg_reg_0(15),
      A(28) => p_reg_reg_0(15),
      A(27) => p_reg_reg_0(15),
      A(26) => p_reg_reg_0(15),
      A(25) => p_reg_reg_0(15),
      A(24) => p_reg_reg_0(15),
      A(23) => p_reg_reg_0(15),
      A(22) => p_reg_reg_0(15),
      A(21) => p_reg_reg_0(15),
      A(20) => p_reg_reg_0(15),
      A(19) => p_reg_reg_0(15),
      A(18) => p_reg_reg_0(15),
      A(17) => p_reg_reg_0(15),
      A(16) => p_reg_reg_0(15),
      A(15 downto 0) => p_reg_reg_0(15 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => ACOUT(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17 downto 0) => B"000000000001010001",
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => NLW_p_reg_reg_BCOUT_UNCONNECTED(17 downto 0),
      C(47 downto 0) => B"111111111111111111111111111111111111111111111111",
      CARRYCASCIN => '0',
      CARRYCASCOUT => NLW_p_reg_reg_CARRYCASCOUT_UNCONNECTED,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => NLW_p_reg_reg_CARRYOUT_UNCONNECTED(3 downto 0),
      CEA1 => ap_enable_reg_pp0_iter0,
      CEA2 => '1',
      CEAD => '1',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '1',
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '1',
      CEINMODE => '0',
      CEM => '1',
      CEP => '1',
      CLK => ap_clk,
      D(24) => Q(15),
      D(23) => Q(15),
      D(22) => Q(15),
      D(21) => Q(15),
      D(20) => Q(15),
      D(19) => Q(15),
      D(18) => Q(15),
      D(17) => Q(15),
      D(16) => Q(15),
      D(15 downto 0) => Q(15 downto 0),
      INMODE(4 downto 0) => B"00100",
      MULTSIGNIN => '0',
      MULTSIGNOUT => NLW_p_reg_reg_MULTSIGNOUT_UNCONNECTED,
      OPMODE(6 downto 0) => B"0010101",
      OVERFLOW => NLW_p_reg_reg_OVERFLOW_UNCONNECTED,
      P(47 downto 25) => NLW_p_reg_reg_P_UNCONNECTED(47 downto 25),
      P(24) => p_reg_reg_n_81,
      P(23) => p_reg_reg_n_82,
      P(22) => p_reg_reg_n_83,
      P(21) => p_reg_reg_n_84,
      P(20) => p_reg_reg_n_85,
      P(19) => p_reg_reg_n_86,
      P(18) => p_reg_reg_n_87,
      P(17) => p_reg_reg_n_88,
      P(16) => p_reg_reg_n_89,
      P(15) => p_reg_reg_n_90,
      P(14) => p_reg_reg_n_91,
      P(13) => p_reg_reg_n_92,
      P(12) => p_reg_reg_n_93,
      P(11) => p_reg_reg_n_94,
      P(10) => p_reg_reg_n_95,
      P(9) => p_reg_reg_n_96,
      P(8) => p_reg_reg_n_97,
      P(7) => p_reg_reg_n_98,
      P(6) => p_reg_reg_n_99,
      P(5) => p_reg_reg_n_100,
      P(4) => p_reg_reg_n_101,
      P(3) => p_reg_reg_n_102,
      P(2) => p_reg_reg_n_103,
      P(1 downto 0) => D(1 downto 0),
      PATTERNBDETECT => NLW_p_reg_reg_PATTERNBDETECT_UNCONNECTED,
      PATTERNDETECT => NLW_p_reg_reg_PATTERNDETECT_UNCONNECTED,
      PCIN(47 downto 0) => PCOUT(47 downto 0),
      PCOUT(47 downto 0) => NLW_p_reg_reg_PCOUT_UNCONNECTED(47 downto 0),
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => '0',
      RSTP => '0',
      UNDERFLOW => NLW_p_reg_reg_UNDERFLOW_UNCONNECTED
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_fir_filter_0_1_fir_filter_ama_addmuladd_17s_17s_8ns_25s_26_4_1_DSP48_0 is
  port (
    D : out STD_LOGIC_VECTOR ( 25 downto 0 );
    ap_clk : in STD_LOGIC;
    P : in STD_LOGIC_VECTOR ( 24 downto 0 );
    Q : in STD_LOGIC_VECTOR ( 15 downto 0 );
    p_reg_reg_0 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    p_reg_reg_1 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    p_reg_reg_2 : in STD_LOGIC_VECTOR ( 15 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_fir_filter_0_1_fir_filter_ama_addmuladd_17s_17s_8ns_25s_26_4_1_DSP48_0 : entity is "fir_filter_ama_addmuladd_17s_17s_8ns_25s_26_4_1_DSP48_0";
end design_1_fir_filter_0_1_fir_filter_ama_addmuladd_17s_17s_8ns_25s_26_4_1_DSP48_0;

architecture STRUCTURE of design_1_fir_filter_0_1_fir_filter_ama_addmuladd_17s_17s_8ns_25s_26_4_1_DSP48_0 is
  signal \p_reg_reg_i_10__0_n_0\ : STD_LOGIC;
  signal \p_reg_reg_i_10__0_n_1\ : STD_LOGIC;
  signal \p_reg_reg_i_10__0_n_2\ : STD_LOGIC;
  signal \p_reg_reg_i_10__0_n_3\ : STD_LOGIC;
  signal \p_reg_reg_i_11__0_n_0\ : STD_LOGIC;
  signal \p_reg_reg_i_12__0_n_0\ : STD_LOGIC;
  signal \p_reg_reg_i_13__0_n_0\ : STD_LOGIC;
  signal \p_reg_reg_i_14__0_n_0\ : STD_LOGIC;
  signal \p_reg_reg_i_15__0_n_0\ : STD_LOGIC;
  signal \p_reg_reg_i_16__0_n_0\ : STD_LOGIC;
  signal \p_reg_reg_i_17__0_n_0\ : STD_LOGIC;
  signal \p_reg_reg_i_18__0_n_0\ : STD_LOGIC;
  signal \p_reg_reg_i_19__0_n_0\ : STD_LOGIC;
  signal \p_reg_reg_i_20__0_n_0\ : STD_LOGIC;
  signal \p_reg_reg_i_21__0_n_0\ : STD_LOGIC;
  signal \p_reg_reg_i_22__0_n_0\ : STD_LOGIC;
  signal \p_reg_reg_i_23__0_n_0\ : STD_LOGIC;
  signal p_reg_reg_i_24_n_0 : STD_LOGIC;
  signal p_reg_reg_i_25_n_0 : STD_LOGIC;
  signal p_reg_reg_i_26_n_0 : STD_LOGIC;
  signal p_reg_reg_i_27_n_0 : STD_LOGIC;
  signal p_reg_reg_i_28_n_0 : STD_LOGIC;
  signal p_reg_reg_i_29_n_0 : STD_LOGIC;
  signal \p_reg_reg_i_2__0_n_0\ : STD_LOGIC;
  signal \p_reg_reg_i_2__0_n_1\ : STD_LOGIC;
  signal \p_reg_reg_i_2__0_n_2\ : STD_LOGIC;
  signal \p_reg_reg_i_2__0_n_3\ : STD_LOGIC;
  signal p_reg_reg_i_30_n_0 : STD_LOGIC;
  signal p_reg_reg_i_31_n_0 : STD_LOGIC;
  signal p_reg_reg_i_32_n_0 : STD_LOGIC;
  signal p_reg_reg_i_33_n_0 : STD_LOGIC;
  signal p_reg_reg_i_34_n_0 : STD_LOGIC;
  signal p_reg_reg_i_35_n_0 : STD_LOGIC;
  signal p_reg_reg_i_36_n_0 : STD_LOGIC;
  signal p_reg_reg_i_37_n_0 : STD_LOGIC;
  signal p_reg_reg_i_38_n_0 : STD_LOGIC;
  signal p_reg_reg_i_39_n_0 : STD_LOGIC;
  signal \p_reg_reg_i_3__0_n_0\ : STD_LOGIC;
  signal \p_reg_reg_i_3__0_n_1\ : STD_LOGIC;
  signal \p_reg_reg_i_3__0_n_2\ : STD_LOGIC;
  signal \p_reg_reg_i_3__0_n_3\ : STD_LOGIC;
  signal p_reg_reg_i_40_n_0 : STD_LOGIC;
  signal p_reg_reg_i_41_n_0 : STD_LOGIC;
  signal p_reg_reg_i_42_n_0 : STD_LOGIC;
  signal p_reg_reg_i_43_n_0 : STD_LOGIC;
  signal p_reg_reg_i_44_n_0 : STD_LOGIC;
  signal \p_reg_reg_i_4__0_n_0\ : STD_LOGIC;
  signal \p_reg_reg_i_4__0_n_1\ : STD_LOGIC;
  signal \p_reg_reg_i_4__0_n_2\ : STD_LOGIC;
  signal \p_reg_reg_i_4__0_n_3\ : STD_LOGIC;
  signal \p_reg_reg_i_5__0_n_0\ : STD_LOGIC;
  signal \p_reg_reg_i_5__0_n_1\ : STD_LOGIC;
  signal \p_reg_reg_i_5__0_n_2\ : STD_LOGIC;
  signal \p_reg_reg_i_5__0_n_3\ : STD_LOGIC;
  signal p_reg_reg_i_7_n_0 : STD_LOGIC;
  signal p_reg_reg_i_7_n_1 : STD_LOGIC;
  signal p_reg_reg_i_7_n_2 : STD_LOGIC;
  signal p_reg_reg_i_7_n_3 : STD_LOGIC;
  signal p_reg_reg_i_8_n_0 : STD_LOGIC;
  signal p_reg_reg_i_8_n_1 : STD_LOGIC;
  signal p_reg_reg_i_8_n_2 : STD_LOGIC;
  signal p_reg_reg_i_8_n_3 : STD_LOGIC;
  signal \p_reg_reg_i_9__0_n_0\ : STD_LOGIC;
  signal \p_reg_reg_i_9__0_n_1\ : STD_LOGIC;
  signal \p_reg_reg_i_9__0_n_2\ : STD_LOGIC;
  signal \p_reg_reg_i_9__0_n_3\ : STD_LOGIC;
  signal tmp16_fu_321_p2 : STD_LOGIC_VECTOR ( 16 downto 0 );
  signal tmp17_fu_327_p2 : STD_LOGIC_VECTOR ( 16 downto 0 );
  signal NLW_p_reg_reg_CARRYCASCOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_p_reg_reg_MULTSIGNOUT_UNCONNECTED : STD_LOGIC;
  signal NLW_p_reg_reg_OVERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_p_reg_reg_PATTERNBDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_p_reg_reg_PATTERNDETECT_UNCONNECTED : STD_LOGIC;
  signal NLW_p_reg_reg_UNDERFLOW_UNCONNECTED : STD_LOGIC;
  signal NLW_p_reg_reg_ACOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal NLW_p_reg_reg_BCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal NLW_p_reg_reg_CARRYOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_p_reg_reg_P_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 26 );
  signal NLW_p_reg_reg_PCOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal \NLW_p_reg_reg_i_1__0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_p_reg_reg_i_1__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_p_reg_reg_i_6__0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_p_reg_reg_i_6__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
begin
p_reg_reg: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 1,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 1,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 1,
      BREG => 1,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 0,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => true,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29) => tmp16_fu_321_p2(16),
      A(28) => tmp16_fu_321_p2(16),
      A(27) => tmp16_fu_321_p2(16),
      A(26) => tmp16_fu_321_p2(16),
      A(25) => tmp16_fu_321_p2(16),
      A(24) => tmp16_fu_321_p2(16),
      A(23) => tmp16_fu_321_p2(16),
      A(22) => tmp16_fu_321_p2(16),
      A(21) => tmp16_fu_321_p2(16),
      A(20) => tmp16_fu_321_p2(16),
      A(19) => tmp16_fu_321_p2(16),
      A(18) => tmp16_fu_321_p2(16),
      A(17) => tmp16_fu_321_p2(16),
      A(16 downto 0) => tmp16_fu_321_p2(16 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => NLW_p_reg_reg_ACOUT_UNCONNECTED(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17 downto 0) => B"000000000010000101",
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => NLW_p_reg_reg_BCOUT_UNCONNECTED(17 downto 0),
      C(47) => P(24),
      C(46) => P(24),
      C(45) => P(24),
      C(44) => P(24),
      C(43) => P(24),
      C(42) => P(24),
      C(41) => P(24),
      C(40) => P(24),
      C(39) => P(24),
      C(38) => P(24),
      C(37) => P(24),
      C(36) => P(24),
      C(35) => P(24),
      C(34) => P(24),
      C(33) => P(24),
      C(32) => P(24),
      C(31) => P(24),
      C(30) => P(24),
      C(29) => P(24),
      C(28) => P(24),
      C(27) => P(24),
      C(26) => P(24),
      C(25) => P(24),
      C(24 downto 0) => P(24 downto 0),
      CARRYCASCIN => '0',
      CARRYCASCOUT => NLW_p_reg_reg_CARRYCASCOUT_UNCONNECTED,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => NLW_p_reg_reg_CARRYOUT_UNCONNECTED(3 downto 0),
      CEA1 => '0',
      CEA2 => '1',
      CEAD => '1',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '1',
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '1',
      CEINMODE => '0',
      CEM => '1',
      CEP => '1',
      CLK => ap_clk,
      D(24) => tmp17_fu_327_p2(16),
      D(23) => tmp17_fu_327_p2(16),
      D(22) => tmp17_fu_327_p2(16),
      D(21) => tmp17_fu_327_p2(16),
      D(20) => tmp17_fu_327_p2(16),
      D(19) => tmp17_fu_327_p2(16),
      D(18) => tmp17_fu_327_p2(16),
      D(17) => tmp17_fu_327_p2(16),
      D(16 downto 0) => tmp17_fu_327_p2(16 downto 0),
      INMODE(4 downto 0) => B"00100",
      MULTSIGNIN => '0',
      MULTSIGNOUT => NLW_p_reg_reg_MULTSIGNOUT_UNCONNECTED,
      OPMODE(6 downto 0) => B"0110101",
      OVERFLOW => NLW_p_reg_reg_OVERFLOW_UNCONNECTED,
      P(47 downto 26) => NLW_p_reg_reg_P_UNCONNECTED(47 downto 26),
      P(25 downto 0) => D(25 downto 0),
      PATTERNBDETECT => NLW_p_reg_reg_PATTERNBDETECT_UNCONNECTED,
      PATTERNDETECT => NLW_p_reg_reg_PATTERNDETECT_UNCONNECTED,
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47 downto 0) => NLW_p_reg_reg_PCOUT_UNCONNECTED(47 downto 0),
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => '0',
      RSTP => '0',
      UNDERFLOW => NLW_p_reg_reg_UNDERFLOW_UNCONNECTED
    );
\p_reg_reg_i_10__0\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \p_reg_reg_i_10__0_n_0\,
      CO(2) => \p_reg_reg_i_10__0_n_1\,
      CO(1) => \p_reg_reg_i_10__0_n_2\,
      CO(0) => \p_reg_reg_i_10__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => p_reg_reg_1(3 downto 0),
      O(3 downto 0) => tmp16_fu_321_p2(3 downto 0),
      S(3) => p_reg_reg_i_41_n_0,
      S(2) => p_reg_reg_i_42_n_0,
      S(1) => p_reg_reg_i_43_n_0,
      S(0) => p_reg_reg_i_44_n_0
    );
\p_reg_reg_i_11__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => Q(15),
      O => \p_reg_reg_i_11__0_n_0\
    );
\p_reg_reg_i_12__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(15),
      I1 => p_reg_reg_0(15),
      O => \p_reg_reg_i_12__0_n_0\
    );
\p_reg_reg_i_13__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(14),
      I1 => p_reg_reg_0(14),
      O => \p_reg_reg_i_13__0_n_0\
    );
\p_reg_reg_i_14__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(13),
      I1 => p_reg_reg_0(13),
      O => \p_reg_reg_i_14__0_n_0\
    );
\p_reg_reg_i_15__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(12),
      I1 => p_reg_reg_0(12),
      O => \p_reg_reg_i_15__0_n_0\
    );
\p_reg_reg_i_16__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(11),
      I1 => p_reg_reg_0(11),
      O => \p_reg_reg_i_16__0_n_0\
    );
\p_reg_reg_i_17__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(10),
      I1 => p_reg_reg_0(10),
      O => \p_reg_reg_i_17__0_n_0\
    );
\p_reg_reg_i_18__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(9),
      I1 => p_reg_reg_0(9),
      O => \p_reg_reg_i_18__0_n_0\
    );
\p_reg_reg_i_19__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(8),
      I1 => p_reg_reg_0(8),
      O => \p_reg_reg_i_19__0_n_0\
    );
\p_reg_reg_i_1__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_reg_reg_i_2__0_n_0\,
      CO(3 downto 0) => \NLW_p_reg_reg_i_1__0_CO_UNCONNECTED\(3 downto 0),
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 1) => \NLW_p_reg_reg_i_1__0_O_UNCONNECTED\(3 downto 1),
      O(0) => tmp17_fu_327_p2(16),
      S(3 downto 0) => B"0001"
    );
\p_reg_reg_i_20__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(7),
      I1 => p_reg_reg_0(7),
      O => \p_reg_reg_i_20__0_n_0\
    );
\p_reg_reg_i_21__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(6),
      I1 => p_reg_reg_0(6),
      O => \p_reg_reg_i_21__0_n_0\
    );
\p_reg_reg_i_22__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(5),
      I1 => p_reg_reg_0(5),
      O => \p_reg_reg_i_22__0_n_0\
    );
\p_reg_reg_i_23__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(4),
      I1 => p_reg_reg_0(4),
      O => \p_reg_reg_i_23__0_n_0\
    );
p_reg_reg_i_24: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(3),
      I1 => p_reg_reg_0(3),
      O => p_reg_reg_i_24_n_0
    );
p_reg_reg_i_25: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(2),
      I1 => p_reg_reg_0(2),
      O => p_reg_reg_i_25_n_0
    );
p_reg_reg_i_26: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(1),
      I1 => p_reg_reg_0(1),
      O => p_reg_reg_i_26_n_0
    );
p_reg_reg_i_27: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(0),
      I1 => p_reg_reg_0(0),
      O => p_reg_reg_i_27_n_0
    );
p_reg_reg_i_28: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => p_reg_reg_1(15),
      O => p_reg_reg_i_28_n_0
    );
p_reg_reg_i_29: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => p_reg_reg_1(15),
      I1 => p_reg_reg_2(15),
      O => p_reg_reg_i_29_n_0
    );
\p_reg_reg_i_2__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_reg_reg_i_3__0_n_0\,
      CO(3) => \p_reg_reg_i_2__0_n_0\,
      CO(2) => \p_reg_reg_i_2__0_n_1\,
      CO(1) => \p_reg_reg_i_2__0_n_2\,
      CO(0) => \p_reg_reg_i_2__0_n_3\,
      CYINIT => '0',
      DI(3) => \p_reg_reg_i_11__0_n_0\,
      DI(2 downto 0) => Q(14 downto 12),
      O(3 downto 0) => tmp17_fu_327_p2(15 downto 12),
      S(3) => \p_reg_reg_i_12__0_n_0\,
      S(2) => \p_reg_reg_i_13__0_n_0\,
      S(1) => \p_reg_reg_i_14__0_n_0\,
      S(0) => \p_reg_reg_i_15__0_n_0\
    );
p_reg_reg_i_30: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => p_reg_reg_1(14),
      I1 => p_reg_reg_2(14),
      O => p_reg_reg_i_30_n_0
    );
p_reg_reg_i_31: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => p_reg_reg_1(13),
      I1 => p_reg_reg_2(13),
      O => p_reg_reg_i_31_n_0
    );
p_reg_reg_i_32: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => p_reg_reg_1(12),
      I1 => p_reg_reg_2(12),
      O => p_reg_reg_i_32_n_0
    );
p_reg_reg_i_33: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => p_reg_reg_1(11),
      I1 => p_reg_reg_2(11),
      O => p_reg_reg_i_33_n_0
    );
p_reg_reg_i_34: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => p_reg_reg_1(10),
      I1 => p_reg_reg_2(10),
      O => p_reg_reg_i_34_n_0
    );
p_reg_reg_i_35: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => p_reg_reg_1(9),
      I1 => p_reg_reg_2(9),
      O => p_reg_reg_i_35_n_0
    );
p_reg_reg_i_36: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => p_reg_reg_1(8),
      I1 => p_reg_reg_2(8),
      O => p_reg_reg_i_36_n_0
    );
p_reg_reg_i_37: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => p_reg_reg_1(7),
      I1 => p_reg_reg_2(7),
      O => p_reg_reg_i_37_n_0
    );
p_reg_reg_i_38: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => p_reg_reg_1(6),
      I1 => p_reg_reg_2(6),
      O => p_reg_reg_i_38_n_0
    );
p_reg_reg_i_39: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => p_reg_reg_1(5),
      I1 => p_reg_reg_2(5),
      O => p_reg_reg_i_39_n_0
    );
\p_reg_reg_i_3__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_reg_reg_i_4__0_n_0\,
      CO(3) => \p_reg_reg_i_3__0_n_0\,
      CO(2) => \p_reg_reg_i_3__0_n_1\,
      CO(1) => \p_reg_reg_i_3__0_n_2\,
      CO(0) => \p_reg_reg_i_3__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => Q(11 downto 8),
      O(3 downto 0) => tmp17_fu_327_p2(11 downto 8),
      S(3) => \p_reg_reg_i_16__0_n_0\,
      S(2) => \p_reg_reg_i_17__0_n_0\,
      S(1) => \p_reg_reg_i_18__0_n_0\,
      S(0) => \p_reg_reg_i_19__0_n_0\
    );
p_reg_reg_i_40: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => p_reg_reg_1(4),
      I1 => p_reg_reg_2(4),
      O => p_reg_reg_i_40_n_0
    );
p_reg_reg_i_41: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => p_reg_reg_1(3),
      I1 => p_reg_reg_2(3),
      O => p_reg_reg_i_41_n_0
    );
p_reg_reg_i_42: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => p_reg_reg_1(2),
      I1 => p_reg_reg_2(2),
      O => p_reg_reg_i_42_n_0
    );
p_reg_reg_i_43: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => p_reg_reg_1(1),
      I1 => p_reg_reg_2(1),
      O => p_reg_reg_i_43_n_0
    );
p_reg_reg_i_44: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => p_reg_reg_1(0),
      I1 => p_reg_reg_2(0),
      O => p_reg_reg_i_44_n_0
    );
\p_reg_reg_i_4__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_reg_reg_i_5__0_n_0\,
      CO(3) => \p_reg_reg_i_4__0_n_0\,
      CO(2) => \p_reg_reg_i_4__0_n_1\,
      CO(1) => \p_reg_reg_i_4__0_n_2\,
      CO(0) => \p_reg_reg_i_4__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => Q(7 downto 4),
      O(3 downto 0) => tmp17_fu_327_p2(7 downto 4),
      S(3) => \p_reg_reg_i_20__0_n_0\,
      S(2) => \p_reg_reg_i_21__0_n_0\,
      S(1) => \p_reg_reg_i_22__0_n_0\,
      S(0) => \p_reg_reg_i_23__0_n_0\
    );
\p_reg_reg_i_5__0\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \p_reg_reg_i_5__0_n_0\,
      CO(2) => \p_reg_reg_i_5__0_n_1\,
      CO(1) => \p_reg_reg_i_5__0_n_2\,
      CO(0) => \p_reg_reg_i_5__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => Q(3 downto 0),
      O(3 downto 0) => tmp17_fu_327_p2(3 downto 0),
      S(3) => p_reg_reg_i_24_n_0,
      S(2) => p_reg_reg_i_25_n_0,
      S(1) => p_reg_reg_i_26_n_0,
      S(0) => p_reg_reg_i_27_n_0
    );
\p_reg_reg_i_6__0\: unisim.vcomponents.CARRY4
     port map (
      CI => p_reg_reg_i_7_n_0,
      CO(3 downto 0) => \NLW_p_reg_reg_i_6__0_CO_UNCONNECTED\(3 downto 0),
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 1) => \NLW_p_reg_reg_i_6__0_O_UNCONNECTED\(3 downto 1),
      O(0) => tmp16_fu_321_p2(16),
      S(3 downto 0) => B"0001"
    );
p_reg_reg_i_7: unisim.vcomponents.CARRY4
     port map (
      CI => p_reg_reg_i_8_n_0,
      CO(3) => p_reg_reg_i_7_n_0,
      CO(2) => p_reg_reg_i_7_n_1,
      CO(1) => p_reg_reg_i_7_n_2,
      CO(0) => p_reg_reg_i_7_n_3,
      CYINIT => '0',
      DI(3) => p_reg_reg_i_28_n_0,
      DI(2 downto 0) => p_reg_reg_1(14 downto 12),
      O(3 downto 0) => tmp16_fu_321_p2(15 downto 12),
      S(3) => p_reg_reg_i_29_n_0,
      S(2) => p_reg_reg_i_30_n_0,
      S(1) => p_reg_reg_i_31_n_0,
      S(0) => p_reg_reg_i_32_n_0
    );
p_reg_reg_i_8: unisim.vcomponents.CARRY4
     port map (
      CI => \p_reg_reg_i_9__0_n_0\,
      CO(3) => p_reg_reg_i_8_n_0,
      CO(2) => p_reg_reg_i_8_n_1,
      CO(1) => p_reg_reg_i_8_n_2,
      CO(0) => p_reg_reg_i_8_n_3,
      CYINIT => '0',
      DI(3 downto 0) => p_reg_reg_1(11 downto 8),
      O(3 downto 0) => tmp16_fu_321_p2(11 downto 8),
      S(3) => p_reg_reg_i_33_n_0,
      S(2) => p_reg_reg_i_34_n_0,
      S(1) => p_reg_reg_i_35_n_0,
      S(0) => p_reg_reg_i_36_n_0
    );
\p_reg_reg_i_9__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_reg_reg_i_10__0_n_0\,
      CO(3) => \p_reg_reg_i_9__0_n_0\,
      CO(2) => \p_reg_reg_i_9__0_n_1\,
      CO(1) => \p_reg_reg_i_9__0_n_2\,
      CO(0) => \p_reg_reg_i_9__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => p_reg_reg_1(7 downto 4),
      O(3 downto 0) => tmp16_fu_321_p2(7 downto 4),
      S(3) => p_reg_reg_i_37_n_0,
      S(2) => p_reg_reg_i_38_n_0,
      S(1) => p_reg_reg_i_39_n_0,
      S(0) => p_reg_reg_i_40_n_0
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_fir_filter_0_1_fir_filter_am_addmul_16s_16s_7ns_25_4_1 is
  port (
    PCOUT : out STD_LOGIC_VECTOR ( 47 downto 0 );
    ap_enable_reg_pp0_iter0 : in STD_LOGIC;
    ap_clk : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 15 downto 0 );
    p_reg_reg : in STD_LOGIC_VECTOR ( 15 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_fir_filter_0_1_fir_filter_am_addmul_16s_16s_7ns_25_4_1 : entity is "fir_filter_am_addmul_16s_16s_7ns_25_4_1";
end design_1_fir_filter_0_1_fir_filter_am_addmul_16s_16s_7ns_25_4_1;

architecture STRUCTURE of design_1_fir_filter_0_1_fir_filter_am_addmul_16s_16s_7ns_25_4_1 is
begin
fir_filter_am_addmul_16s_16s_7ns_25_4_1_DSP48_0_U: entity work.design_1_fir_filter_0_1_fir_filter_am_addmul_16s_16s_7ns_25_4_1_DSP48_0
     port map (
      PCOUT(47 downto 0) => PCOUT(47 downto 0),
      Q(15 downto 0) => Q(15 downto 0),
      ap_clk => ap_clk,
      ap_enable_reg_pp0_iter0 => ap_enable_reg_pp0_iter0,
      p_reg_reg_0(15 downto 0) => p_reg_reg(15 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_21s_25_4_1 is
  port (
    P : out STD_LOGIC_VECTOR ( 24 downto 0 );
    ap_enable_reg_pp0_iter0 : in STD_LOGIC;
    ap_clk : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 15 downto 0 );
    ACOUT : in STD_LOGIC_VECTOR ( 29 downto 0 );
    p_shl_fu_432_p1 : in STD_LOGIC_VECTOR ( 16 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_21s_25_4_1 : entity is "fir_filter_ama_addmuladd_16s_16s_7ns_21s_25_4_1";
end design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_21s_25_4_1;

architecture STRUCTURE of design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_21s_25_4_1 is
begin
fir_filter_ama_addmuladd_16s_16s_7ns_21s_25_4_1_DSP48_0_U: entity work.design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_21s_25_4_1_DSP48_0
     port map (
      ACOUT(29 downto 0) => ACOUT(29 downto 0),
      P(24 downto 0) => P(24 downto 0),
      Q(15 downto 0) => Q(15 downto 0),
      ap_clk => ap_clk,
      ap_enable_reg_pp0_iter0 => ap_enable_reg_pp0_iter0,
      p_shl_fu_432_p1(16 downto 0) => p_shl_fu_432_p1(16 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_25s_25_4_1 is
  port (
    ACOUT : out STD_LOGIC_VECTOR ( 29 downto 0 );
    D : out STD_LOGIC_VECTOR ( 24 downto 0 );
    ap_enable_reg_pp0_iter0 : in STD_LOGIC;
    ap_clk : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 15 downto 0 );
    p_reg_reg : in STD_LOGIC_VECTOR ( 15 downto 0 );
    PCOUT : in STD_LOGIC_VECTOR ( 47 downto 0 );
    \add_ln34_4_reg_590_reg[24]\ : in STD_LOGIC_VECTOR ( 20 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_25s_25_4_1 : entity is "fir_filter_ama_addmuladd_16s_16s_7ns_25s_25_4_1";
end design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_25s_25_4_1;

architecture STRUCTURE of design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_25s_25_4_1 is
begin
fir_filter_ama_addmuladd_16s_16s_7ns_25s_25_4_1_DSP48_0_U: entity work.design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_25s_25_4_1_DSP48_0
     port map (
      ACOUT(29 downto 0) => ACOUT(29 downto 0),
      D(24 downto 0) => D(24 downto 0),
      PCOUT(47 downto 0) => PCOUT(47 downto 0),
      Q(15 downto 0) => Q(15 downto 0),
      \add_ln34_4_reg_590_reg[24]\(20 downto 0) => \add_ln34_4_reg_590_reg[24]\(20 downto 0),
      ap_clk => ap_clk,
      ap_enable_reg_pp0_iter0 => ap_enable_reg_pp0_iter0,
      p_reg_reg_0(15 downto 0) => p_reg_reg(15 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_fir_filter_0_1_fir_filter_ama_addmuladd_17s_17s_8ns_25s_26_4_1 is
  port (
    D : out STD_LOGIC_VECTOR ( 25 downto 0 );
    ap_clk : in STD_LOGIC;
    P : in STD_LOGIC_VECTOR ( 24 downto 0 );
    Q : in STD_LOGIC_VECTOR ( 15 downto 0 );
    p_reg_reg : in STD_LOGIC_VECTOR ( 15 downto 0 );
    p_reg_reg_0 : in STD_LOGIC_VECTOR ( 15 downto 0 );
    p_reg_reg_1 : in STD_LOGIC_VECTOR ( 15 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_fir_filter_0_1_fir_filter_ama_addmuladd_17s_17s_8ns_25s_26_4_1 : entity is "fir_filter_ama_addmuladd_17s_17s_8ns_25s_26_4_1";
end design_1_fir_filter_0_1_fir_filter_ama_addmuladd_17s_17s_8ns_25s_26_4_1;

architecture STRUCTURE of design_1_fir_filter_0_1_fir_filter_ama_addmuladd_17s_17s_8ns_25s_26_4_1 is
begin
fir_filter_ama_addmuladd_17s_17s_8ns_25s_26_4_1_DSP48_0_U: entity work.design_1_fir_filter_0_1_fir_filter_ama_addmuladd_17s_17s_8ns_25s_26_4_1_DSP48_0
     port map (
      D(25 downto 0) => D(25 downto 0),
      P(24 downto 0) => P(24 downto 0),
      Q(15 downto 0) => Q(15 downto 0),
      ap_clk => ap_clk,
      p_reg_reg_0(15 downto 0) => p_reg_reg(15 downto 0),
      p_reg_reg_1(15 downto 0) => p_reg_reg_0(15 downto 0),
      p_reg_reg_2(15 downto 0) => p_reg_reg_1(15 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_fir_filter_0_1_fir_filter is
  port (
    ap_clk : in STD_LOGIC;
    ap_rst_n : in STD_LOGIC;
    s_axi_CTRL_AWVALID : in STD_LOGIC;
    s_axi_CTRL_AWREADY : out STD_LOGIC;
    s_axi_CTRL_AWADDR : in STD_LOGIC_VECTOR ( 4 downto 0 );
    s_axi_CTRL_WVALID : in STD_LOGIC;
    s_axi_CTRL_WREADY : out STD_LOGIC;
    s_axi_CTRL_WDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_CTRL_WSTRB : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_CTRL_ARVALID : in STD_LOGIC;
    s_axi_CTRL_ARREADY : out STD_LOGIC;
    s_axi_CTRL_ARADDR : in STD_LOGIC_VECTOR ( 4 downto 0 );
    s_axi_CTRL_RVALID : out STD_LOGIC;
    s_axi_CTRL_RREADY : in STD_LOGIC;
    s_axi_CTRL_RDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_CTRL_RRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_CTRL_BVALID : out STD_LOGIC;
    s_axi_CTRL_BREADY : in STD_LOGIC;
    s_axi_CTRL_BRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    interrupt : out STD_LOGIC
  );
  attribute C_S_AXI_CTRL_ADDR_WIDTH : integer;
  attribute C_S_AXI_CTRL_ADDR_WIDTH of design_1_fir_filter_0_1_fir_filter : entity is 5;
  attribute C_S_AXI_CTRL_DATA_WIDTH : integer;
  attribute C_S_AXI_CTRL_DATA_WIDTH of design_1_fir_filter_0_1_fir_filter : entity is 32;
  attribute C_S_AXI_CTRL_WSTRB_WIDTH : integer;
  attribute C_S_AXI_CTRL_WSTRB_WIDTH of design_1_fir_filter_0_1_fir_filter : entity is 4;
  attribute C_S_AXI_DATA_WIDTH : integer;
  attribute C_S_AXI_DATA_WIDTH of design_1_fir_filter_0_1_fir_filter : entity is 32;
  attribute C_S_AXI_WSTRB_WIDTH : integer;
  attribute C_S_AXI_WSTRB_WIDTH of design_1_fir_filter_0_1_fir_filter : entity is 4;
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_fir_filter_0_1_fir_filter : entity is "fir_filter";
  attribute ap_ST_fsm_pp0_stage0 : string;
  attribute ap_ST_fsm_pp0_stage0 of design_1_fir_filter_0_1_fir_filter : entity is "1'b1";
  attribute hls_module : string;
  attribute hls_module of design_1_fir_filter_0_1_fir_filter : entity is "yes";
end design_1_fir_filter_0_1_fir_filter;

architecture STRUCTURE of design_1_fir_filter_0_1_fir_filter is
  signal \<const0>\ : STD_LOGIC;
  signal add_ln34_1_reg_585 : STD_LOGIC_VECTOR ( 25 downto 0 );
  signal \add_ln34_3_reg_565[13]_i_10_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[13]_i_11_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[13]_i_12_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[13]_i_13_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[13]_i_2_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[13]_i_3_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[13]_i_4_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[13]_i_5_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[13]_i_6_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[13]_i_7_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[13]_i_8_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[13]_i_9_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[17]_i_10_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[17]_i_11_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[17]_i_12_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[17]_i_13_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[17]_i_2_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[17]_i_3_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[17]_i_4_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[17]_i_5_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[17]_i_6_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[17]_i_7_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[17]_i_8_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[17]_i_9_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[21]_i_10_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[21]_i_11_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[21]_i_12_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[21]_i_13_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[21]_i_14_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[21]_i_15_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[21]_i_2_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[21]_i_3_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[21]_i_4_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[21]_i_5_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[21]_i_6_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[21]_i_7_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[21]_i_8_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[21]_i_9_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[5]_i_2_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[5]_i_3_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[5]_i_4_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[5]_i_5_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[9]_i_10_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[9]_i_11_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[9]_i_2_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[9]_i_3_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[9]_i_4_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[9]_i_5_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[9]_i_6_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[9]_i_7_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[9]_i_8_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565[9]_i_9_n_0\ : STD_LOGIC;
  signal add_ln34_3_reg_565_pp0_iter2_reg_reg : STD_LOGIC_VECTOR ( 20 downto 0 );
  signal add_ln34_3_reg_565_pp0_iter3_reg_reg : STD_LOGIC_VECTOR ( 20 downto 0 );
  signal \add_ln34_3_reg_565_reg[13]_i_1_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565_reg[13]_i_1_n_1\ : STD_LOGIC;
  signal \add_ln34_3_reg_565_reg[13]_i_1_n_2\ : STD_LOGIC;
  signal \add_ln34_3_reg_565_reg[13]_i_1_n_3\ : STD_LOGIC;
  signal \add_ln34_3_reg_565_reg[17]_i_1_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565_reg[17]_i_1_n_1\ : STD_LOGIC;
  signal \add_ln34_3_reg_565_reg[17]_i_1_n_2\ : STD_LOGIC;
  signal \add_ln34_3_reg_565_reg[17]_i_1_n_3\ : STD_LOGIC;
  signal \add_ln34_3_reg_565_reg[21]_i_1_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565_reg[21]_i_1_n_1\ : STD_LOGIC;
  signal \add_ln34_3_reg_565_reg[21]_i_1_n_2\ : STD_LOGIC;
  signal \add_ln34_3_reg_565_reg[21]_i_1_n_3\ : STD_LOGIC;
  signal \add_ln34_3_reg_565_reg[5]_i_1_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565_reg[5]_i_1_n_1\ : STD_LOGIC;
  signal \add_ln34_3_reg_565_reg[5]_i_1_n_2\ : STD_LOGIC;
  signal \add_ln34_3_reg_565_reg[5]_i_1_n_3\ : STD_LOGIC;
  signal \add_ln34_3_reg_565_reg[9]_i_1_n_0\ : STD_LOGIC;
  signal \add_ln34_3_reg_565_reg[9]_i_1_n_1\ : STD_LOGIC;
  signal \add_ln34_3_reg_565_reg[9]_i_1_n_2\ : STD_LOGIC;
  signal \add_ln34_3_reg_565_reg[9]_i_1_n_3\ : STD_LOGIC;
  signal \add_ln34_3_reg_565_reg_n_0_[10]\ : STD_LOGIC;
  signal \add_ln34_3_reg_565_reg_n_0_[11]\ : STD_LOGIC;
  signal \add_ln34_3_reg_565_reg_n_0_[12]\ : STD_LOGIC;
  signal \add_ln34_3_reg_565_reg_n_0_[13]\ : STD_LOGIC;
  signal \add_ln34_3_reg_565_reg_n_0_[14]\ : STD_LOGIC;
  signal \add_ln34_3_reg_565_reg_n_0_[15]\ : STD_LOGIC;
  signal \add_ln34_3_reg_565_reg_n_0_[16]\ : STD_LOGIC;
  signal \add_ln34_3_reg_565_reg_n_0_[17]\ : STD_LOGIC;
  signal \add_ln34_3_reg_565_reg_n_0_[18]\ : STD_LOGIC;
  signal \add_ln34_3_reg_565_reg_n_0_[19]\ : STD_LOGIC;
  signal \add_ln34_3_reg_565_reg_n_0_[20]\ : STD_LOGIC;
  signal \add_ln34_3_reg_565_reg_n_0_[21]\ : STD_LOGIC;
  signal \add_ln34_3_reg_565_reg_n_0_[22]\ : STD_LOGIC;
  signal \add_ln34_3_reg_565_reg_n_0_[2]\ : STD_LOGIC;
  signal \add_ln34_3_reg_565_reg_n_0_[3]\ : STD_LOGIC;
  signal \add_ln34_3_reg_565_reg_n_0_[4]\ : STD_LOGIC;
  signal \add_ln34_3_reg_565_reg_n_0_[5]\ : STD_LOGIC;
  signal \add_ln34_3_reg_565_reg_n_0_[6]\ : STD_LOGIC;
  signal \add_ln34_3_reg_565_reg_n_0_[7]\ : STD_LOGIC;
  signal \add_ln34_3_reg_565_reg_n_0_[8]\ : STD_LOGIC;
  signal \add_ln34_3_reg_565_reg_n_0_[9]\ : STD_LOGIC;
  signal add_ln34_4_fu_463_p2 : STD_LOGIC_VECTOR ( 24 downto 2 );
  signal add_ln34_4_reg_590 : STD_LOGIC_VECTOR ( 24 downto 0 );
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_0 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_1 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_10 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_11 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_12 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_13 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_14 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_15 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_16 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_17 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_18 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_19 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_2 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_20 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_21 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_22 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_23 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_24 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_25 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_26 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_27 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_28 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_29 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_3 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_30 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_31 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_32 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_33 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_34 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_35 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_36 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_37 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_38 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_39 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_4 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_40 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_41 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_42 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_43 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_44 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_45 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_46 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_47 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_5 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_6 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_7 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_8 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U2_n_9 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_0 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_1 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_10 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_11 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_12 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_13 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_14 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_15 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_16 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_17 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_18 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_19 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_2 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_20 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_21 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_22 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_23 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_24 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_3 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_4 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_5 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_6 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_7 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_8 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_9 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_0 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_1 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_10 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_11 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_12 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_13 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_14 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_15 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_16 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_17 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_18 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_19 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_2 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_20 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_21 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_22 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_23 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_24 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_25 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_26 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_27 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_28 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_29 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_3 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_4 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_5 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_53 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_54 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_6 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_7 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_8 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_9 : STD_LOGIC;
  signal ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_0 : STD_LOGIC;
  signal ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_1 : STD_LOGIC;
  signal ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_10 : STD_LOGIC;
  signal ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_11 : STD_LOGIC;
  signal ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_12 : STD_LOGIC;
  signal ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_13 : STD_LOGIC;
  signal ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_14 : STD_LOGIC;
  signal ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_15 : STD_LOGIC;
  signal ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_16 : STD_LOGIC;
  signal ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_17 : STD_LOGIC;
  signal ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_18 : STD_LOGIC;
  signal ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_19 : STD_LOGIC;
  signal ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_2 : STD_LOGIC;
  signal ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_20 : STD_LOGIC;
  signal ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_21 : STD_LOGIC;
  signal ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_22 : STD_LOGIC;
  signal ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_23 : STD_LOGIC;
  signal ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_24 : STD_LOGIC;
  signal ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_25 : STD_LOGIC;
  signal ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_3 : STD_LOGIC;
  signal ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_4 : STD_LOGIC;
  signal ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_5 : STD_LOGIC;
  signal ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_6 : STD_LOGIC;
  signal ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_7 : STD_LOGIC;
  signal ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_8 : STD_LOGIC;
  signal ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_9 : STD_LOGIC;
  signal ap_enable_reg_pp0_iter0 : STD_LOGIC;
  signal ap_enable_reg_pp0_iter1 : STD_LOGIC;
  signal ap_enable_reg_pp0_iter2 : STD_LOGIC;
  signal ap_enable_reg_pp0_iter3 : STD_LOGIC;
  signal ap_enable_reg_pp0_iter4 : STD_LOGIC;
  signal ap_enable_reg_pp0_iter5 : STD_LOGIC;
  signal ap_rst_n_inv : STD_LOGIC;
  signal fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0 : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1 : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10 : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11 : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12 : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13 : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3 : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4 : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5 : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7 : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[0]_srl3_n_0\ : STD_LOGIC;
  signal \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[10]_srl3_n_0\ : STD_LOGIC;
  signal \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[11]_srl3_n_0\ : STD_LOGIC;
  signal \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[12]_srl3_n_0\ : STD_LOGIC;
  signal \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[13]_srl3_n_0\ : STD_LOGIC;
  signal \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[14]_srl3_n_0\ : STD_LOGIC;
  signal \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[15]_srl3_n_0\ : STD_LOGIC;
  signal \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[1]_srl3_n_0\ : STD_LOGIC;
  signal \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[2]_srl3_n_0\ : STD_LOGIC;
  signal \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[3]_srl3_n_0\ : STD_LOGIC;
  signal \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[4]_srl3_n_0\ : STD_LOGIC;
  signal \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[5]_srl3_n_0\ : STD_LOGIC;
  signal \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[6]_srl3_n_0\ : STD_LOGIC;
  signal \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[7]_srl3_n_0\ : STD_LOGIC;
  signal \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[8]_srl3_n_0\ : STD_LOGIC;
  signal \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[9]_srl3_n_0\ : STD_LOGIC;
  signal fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9 : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal p_0_in : STD_LOGIC_VECTOR ( 20 downto 0 );
  signal p_shl23_fu_398_p10 : STD_LOGIC;
  signal p_shl26_fu_381_p10 : STD_LOGIC;
  signal p_shl_fu_432_p1 : STD_LOGIC_VECTOR ( 19 downto 3 );
  signal \^s_axi_ctrl_rdata\ : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal tmp10_fu_333_p2 : STD_LOGIC_VECTOR ( 16 downto 0 );
  signal \tmp10_reg_547[11]_i_2_n_0\ : STD_LOGIC;
  signal \tmp10_reg_547[11]_i_3_n_0\ : STD_LOGIC;
  signal \tmp10_reg_547[11]_i_4_n_0\ : STD_LOGIC;
  signal \tmp10_reg_547[11]_i_5_n_0\ : STD_LOGIC;
  signal \tmp10_reg_547[15]_i_2_n_0\ : STD_LOGIC;
  signal \tmp10_reg_547[15]_i_3_n_0\ : STD_LOGIC;
  signal \tmp10_reg_547[15]_i_4_n_0\ : STD_LOGIC;
  signal \tmp10_reg_547[15]_i_5_n_0\ : STD_LOGIC;
  signal \tmp10_reg_547[15]_i_6_n_0\ : STD_LOGIC;
  signal \tmp10_reg_547[3]_i_2_n_0\ : STD_LOGIC;
  signal \tmp10_reg_547[3]_i_3_n_0\ : STD_LOGIC;
  signal \tmp10_reg_547[3]_i_4_n_0\ : STD_LOGIC;
  signal \tmp10_reg_547[3]_i_5_n_0\ : STD_LOGIC;
  signal \tmp10_reg_547[7]_i_2_n_0\ : STD_LOGIC;
  signal \tmp10_reg_547[7]_i_3_n_0\ : STD_LOGIC;
  signal \tmp10_reg_547[7]_i_4_n_0\ : STD_LOGIC;
  signal \tmp10_reg_547[7]_i_5_n_0\ : STD_LOGIC;
  signal \tmp10_reg_547_reg[11]_i_1_n_0\ : STD_LOGIC;
  signal \tmp10_reg_547_reg[11]_i_1_n_1\ : STD_LOGIC;
  signal \tmp10_reg_547_reg[11]_i_1_n_2\ : STD_LOGIC;
  signal \tmp10_reg_547_reg[11]_i_1_n_3\ : STD_LOGIC;
  signal \tmp10_reg_547_reg[15]_i_1_n_0\ : STD_LOGIC;
  signal \tmp10_reg_547_reg[15]_i_1_n_1\ : STD_LOGIC;
  signal \tmp10_reg_547_reg[15]_i_1_n_2\ : STD_LOGIC;
  signal \tmp10_reg_547_reg[15]_i_1_n_3\ : STD_LOGIC;
  signal \tmp10_reg_547_reg[3]_i_1_n_0\ : STD_LOGIC;
  signal \tmp10_reg_547_reg[3]_i_1_n_1\ : STD_LOGIC;
  signal \tmp10_reg_547_reg[3]_i_1_n_2\ : STD_LOGIC;
  signal \tmp10_reg_547_reg[3]_i_1_n_3\ : STD_LOGIC;
  signal \tmp10_reg_547_reg[7]_i_1_n_0\ : STD_LOGIC;
  signal \tmp10_reg_547_reg[7]_i_1_n_1\ : STD_LOGIC;
  signal \tmp10_reg_547_reg[7]_i_1_n_2\ : STD_LOGIC;
  signal \tmp10_reg_547_reg[7]_i_1_n_3\ : STD_LOGIC;
  signal \tmp10_reg_547_reg_n_0_[0]\ : STD_LOGIC;
  signal \tmp10_reg_547_reg_n_0_[10]\ : STD_LOGIC;
  signal \tmp10_reg_547_reg_n_0_[11]\ : STD_LOGIC;
  signal \tmp10_reg_547_reg_n_0_[12]\ : STD_LOGIC;
  signal \tmp10_reg_547_reg_n_0_[13]\ : STD_LOGIC;
  signal \tmp10_reg_547_reg_n_0_[14]\ : STD_LOGIC;
  signal \tmp10_reg_547_reg_n_0_[15]\ : STD_LOGIC;
  signal \tmp10_reg_547_reg_n_0_[1]\ : STD_LOGIC;
  signal \tmp10_reg_547_reg_n_0_[2]\ : STD_LOGIC;
  signal \tmp10_reg_547_reg_n_0_[3]\ : STD_LOGIC;
  signal \tmp10_reg_547_reg_n_0_[4]\ : STD_LOGIC;
  signal \tmp10_reg_547_reg_n_0_[5]\ : STD_LOGIC;
  signal \tmp10_reg_547_reg_n_0_[6]\ : STD_LOGIC;
  signal \tmp10_reg_547_reg_n_0_[7]\ : STD_LOGIC;
  signal \tmp10_reg_547_reg_n_0_[8]\ : STD_LOGIC;
  signal \tmp10_reg_547_reg_n_0_[9]\ : STD_LOGIC;
  signal tmp12_fu_339_p2 : STD_LOGIC_VECTOR ( 16 downto 0 );
  signal \tmp12_reg_553[11]_i_2_n_0\ : STD_LOGIC;
  signal \tmp12_reg_553[11]_i_3_n_0\ : STD_LOGIC;
  signal \tmp12_reg_553[11]_i_4_n_0\ : STD_LOGIC;
  signal \tmp12_reg_553[11]_i_5_n_0\ : STD_LOGIC;
  signal \tmp12_reg_553[15]_i_2_n_0\ : STD_LOGIC;
  signal \tmp12_reg_553[15]_i_3_n_0\ : STD_LOGIC;
  signal \tmp12_reg_553[15]_i_4_n_0\ : STD_LOGIC;
  signal \tmp12_reg_553[15]_i_5_n_0\ : STD_LOGIC;
  signal \tmp12_reg_553[15]_i_6_n_0\ : STD_LOGIC;
  signal \tmp12_reg_553[3]_i_2_n_0\ : STD_LOGIC;
  signal \tmp12_reg_553[3]_i_3_n_0\ : STD_LOGIC;
  signal \tmp12_reg_553[3]_i_4_n_0\ : STD_LOGIC;
  signal \tmp12_reg_553[3]_i_5_n_0\ : STD_LOGIC;
  signal \tmp12_reg_553[7]_i_2_n_0\ : STD_LOGIC;
  signal \tmp12_reg_553[7]_i_3_n_0\ : STD_LOGIC;
  signal \tmp12_reg_553[7]_i_4_n_0\ : STD_LOGIC;
  signal \tmp12_reg_553[7]_i_5_n_0\ : STD_LOGIC;
  signal \tmp12_reg_553_reg[11]_i_1_n_0\ : STD_LOGIC;
  signal \tmp12_reg_553_reg[11]_i_1_n_1\ : STD_LOGIC;
  signal \tmp12_reg_553_reg[11]_i_1_n_2\ : STD_LOGIC;
  signal \tmp12_reg_553_reg[11]_i_1_n_3\ : STD_LOGIC;
  signal \tmp12_reg_553_reg[15]_i_1_n_0\ : STD_LOGIC;
  signal \tmp12_reg_553_reg[15]_i_1_n_1\ : STD_LOGIC;
  signal \tmp12_reg_553_reg[15]_i_1_n_2\ : STD_LOGIC;
  signal \tmp12_reg_553_reg[15]_i_1_n_3\ : STD_LOGIC;
  signal \tmp12_reg_553_reg[3]_i_1_n_0\ : STD_LOGIC;
  signal \tmp12_reg_553_reg[3]_i_1_n_1\ : STD_LOGIC;
  signal \tmp12_reg_553_reg[3]_i_1_n_2\ : STD_LOGIC;
  signal \tmp12_reg_553_reg[3]_i_1_n_3\ : STD_LOGIC;
  signal \tmp12_reg_553_reg[7]_i_1_n_0\ : STD_LOGIC;
  signal \tmp12_reg_553_reg[7]_i_1_n_1\ : STD_LOGIC;
  signal \tmp12_reg_553_reg[7]_i_1_n_2\ : STD_LOGIC;
  signal \tmp12_reg_553_reg[7]_i_1_n_3\ : STD_LOGIC;
  signal \tmp12_reg_553_reg_n_0_[0]\ : STD_LOGIC;
  signal \tmp12_reg_553_reg_n_0_[10]\ : STD_LOGIC;
  signal \tmp12_reg_553_reg_n_0_[11]\ : STD_LOGIC;
  signal \tmp12_reg_553_reg_n_0_[12]\ : STD_LOGIC;
  signal \tmp12_reg_553_reg_n_0_[13]\ : STD_LOGIC;
  signal \tmp12_reg_553_reg_n_0_[14]\ : STD_LOGIC;
  signal \tmp12_reg_553_reg_n_0_[15]\ : STD_LOGIC;
  signal \tmp12_reg_553_reg_n_0_[1]\ : STD_LOGIC;
  signal \tmp12_reg_553_reg_n_0_[2]\ : STD_LOGIC;
  signal \tmp12_reg_553_reg_n_0_[3]\ : STD_LOGIC;
  signal \tmp12_reg_553_reg_n_0_[4]\ : STD_LOGIC;
  signal \tmp12_reg_553_reg_n_0_[5]\ : STD_LOGIC;
  signal \tmp12_reg_553_reg_n_0_[6]\ : STD_LOGIC;
  signal \tmp12_reg_553_reg_n_0_[7]\ : STD_LOGIC;
  signal \tmp12_reg_553_reg_n_0_[8]\ : STD_LOGIC;
  signal \tmp12_reg_553_reg_n_0_[9]\ : STD_LOGIC;
  signal tmp14_fu_345_p2 : STD_LOGIC_VECTOR ( 16 downto 0 );
  signal tmp14_reg_559 : STD_LOGIC_VECTOR ( 16 downto 0 );
  signal x : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \NLW_add_ln34_3_reg_565_reg[22]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_add_ln34_3_reg_565_reg[22]_i_1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_tmp10_reg_547_reg[16]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_tmp10_reg_547_reg[16]_i_1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_tmp12_reg_553_reg[16]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_tmp12_reg_553_reg[16]_i_1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \add_ln34_3_reg_565[13]_i_10\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \add_ln34_3_reg_565[13]_i_11\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \add_ln34_3_reg_565[13]_i_12\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \add_ln34_3_reg_565[13]_i_13\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \add_ln34_3_reg_565[17]_i_11\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \add_ln34_3_reg_565[17]_i_12\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \add_ln34_3_reg_565[17]_i_13\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \add_ln34_3_reg_565[21]_i_11\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \add_ln34_3_reg_565[21]_i_12\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \add_ln34_3_reg_565[21]_i_15\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \add_ln34_3_reg_565[9]_i_10\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \add_ln34_3_reg_565[9]_i_11\ : label is "soft_lutpair19";
  attribute srl_bus_name : string;
  attribute srl_bus_name of \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[0]_srl3\ : label is "inst/\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg ";
  attribute srl_name : string;
  attribute srl_name of \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[0]_srl3\ : label is "inst/\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[0]_srl3 ";
  attribute srl_bus_name of \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[10]_srl3\ : label is "inst/\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg ";
  attribute srl_name of \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[10]_srl3\ : label is "inst/\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[10]_srl3 ";
  attribute srl_bus_name of \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[11]_srl3\ : label is "inst/\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg ";
  attribute srl_name of \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[11]_srl3\ : label is "inst/\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[11]_srl3 ";
  attribute srl_bus_name of \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[12]_srl3\ : label is "inst/\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg ";
  attribute srl_name of \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[12]_srl3\ : label is "inst/\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[12]_srl3 ";
  attribute srl_bus_name of \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[13]_srl3\ : label is "inst/\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg ";
  attribute srl_name of \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[13]_srl3\ : label is "inst/\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[13]_srl3 ";
  attribute srl_bus_name of \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[14]_srl3\ : label is "inst/\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg ";
  attribute srl_name of \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[14]_srl3\ : label is "inst/\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[14]_srl3 ";
  attribute srl_bus_name of \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[15]_srl3\ : label is "inst/\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg ";
  attribute srl_name of \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[15]_srl3\ : label is "inst/\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[15]_srl3 ";
  attribute srl_bus_name of \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[1]_srl3\ : label is "inst/\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg ";
  attribute srl_name of \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[1]_srl3\ : label is "inst/\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[1]_srl3 ";
  attribute srl_bus_name of \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[2]_srl3\ : label is "inst/\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg ";
  attribute srl_name of \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[2]_srl3\ : label is "inst/\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[2]_srl3 ";
  attribute srl_bus_name of \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[3]_srl3\ : label is "inst/\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg ";
  attribute srl_name of \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[3]_srl3\ : label is "inst/\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[3]_srl3 ";
  attribute srl_bus_name of \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[4]_srl3\ : label is "inst/\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg ";
  attribute srl_name of \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[4]_srl3\ : label is "inst/\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[4]_srl3 ";
  attribute srl_bus_name of \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[5]_srl3\ : label is "inst/\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg ";
  attribute srl_name of \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[5]_srl3\ : label is "inst/\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[5]_srl3 ";
  attribute srl_bus_name of \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[6]_srl3\ : label is "inst/\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg ";
  attribute srl_name of \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[6]_srl3\ : label is "inst/\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[6]_srl3 ";
  attribute srl_bus_name of \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[7]_srl3\ : label is "inst/\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg ";
  attribute srl_name of \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[7]_srl3\ : label is "inst/\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[7]_srl3 ";
  attribute srl_bus_name of \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[8]_srl3\ : label is "inst/\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg ";
  attribute srl_name of \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[8]_srl3\ : label is "inst/\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[8]_srl3 ";
  attribute srl_bus_name of \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[9]_srl3\ : label is "inst/\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg ";
  attribute srl_name of \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[9]_srl3\ : label is "inst/\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[9]_srl3 ";
begin
  s_axi_CTRL_BRESP(1) <= \<const0>\;
  s_axi_CTRL_BRESP(0) <= \<const0>\;
  s_axi_CTRL_RDATA(31) <= \<const0>\;
  s_axi_CTRL_RDATA(30) <= \<const0>\;
  s_axi_CTRL_RDATA(29) <= \<const0>\;
  s_axi_CTRL_RDATA(28) <= \<const0>\;
  s_axi_CTRL_RDATA(27) <= \<const0>\;
  s_axi_CTRL_RDATA(26) <= \<const0>\;
  s_axi_CTRL_RDATA(25) <= \<const0>\;
  s_axi_CTRL_RDATA(24) <= \<const0>\;
  s_axi_CTRL_RDATA(23) <= \<const0>\;
  s_axi_CTRL_RDATA(22) <= \<const0>\;
  s_axi_CTRL_RDATA(21) <= \<const0>\;
  s_axi_CTRL_RDATA(20) <= \<const0>\;
  s_axi_CTRL_RDATA(19) <= \<const0>\;
  s_axi_CTRL_RDATA(18) <= \<const0>\;
  s_axi_CTRL_RDATA(17) <= \<const0>\;
  s_axi_CTRL_RDATA(16) <= \<const0>\;
  s_axi_CTRL_RDATA(15 downto 0) <= \^s_axi_ctrl_rdata\(15 downto 0);
  s_axi_CTRL_RRESP(1) <= \<const0>\;
  s_axi_CTRL_RRESP(0) <= \<const0>\;
CTRL_s_axi_U: entity work.design_1_fir_filter_0_1_fir_filter_CTRL_s_axi
     port map (
      E(0) => ap_enable_reg_pp0_iter4,
      \FSM_onehot_rstate_reg[1]_0\ => s_axi_CTRL_ARREADY,
      \FSM_onehot_wstate_reg[1]_0\ => s_axi_CTRL_AWREADY,
      \FSM_onehot_wstate_reg[2]_0\ => s_axi_CTRL_WREADY,
      O13(16 downto 0) => tmp14_fu_345_p2(16 downto 0),
      Q(25 downto 0) => add_ln34_1_reg_585(25 downto 0),
      SR(0) => ap_rst_n_inv,
      ap_clk => ap_clk,
      ap_enable_reg_pp0_iter0 => ap_enable_reg_pp0_iter0,
      ap_enable_reg_pp0_iter1 => ap_enable_reg_pp0_iter1,
      ap_enable_reg_pp0_iter2 => ap_enable_reg_pp0_iter2,
      ap_enable_reg_pp0_iter3 => ap_enable_reg_pp0_iter3,
      ap_enable_reg_pp0_iter5 => ap_enable_reg_pp0_iter5,
      ap_rst_n => ap_rst_n,
      \int_x_reg[15]_0\(15 downto 0) => x(15 downto 0),
      \int_y_reg[15]_0\(24 downto 0) => add_ln34_4_reg_590(24 downto 0),
      interrupt => interrupt,
      s_axi_CTRL_ARADDR(4 downto 0) => s_axi_CTRL_ARADDR(4 downto 0),
      s_axi_CTRL_ARVALID => s_axi_CTRL_ARVALID,
      s_axi_CTRL_AWADDR(2 downto 0) => s_axi_CTRL_AWADDR(4 downto 2),
      s_axi_CTRL_AWVALID => s_axi_CTRL_AWVALID,
      s_axi_CTRL_BREADY => s_axi_CTRL_BREADY,
      s_axi_CTRL_BVALID => s_axi_CTRL_BVALID,
      s_axi_CTRL_RDATA(15 downto 0) => \^s_axi_ctrl_rdata\(15 downto 0),
      s_axi_CTRL_RREADY => s_axi_CTRL_RREADY,
      s_axi_CTRL_RVALID => s_axi_CTRL_RVALID,
      s_axi_CTRL_WDATA(15 downto 0) => s_axi_CTRL_WDATA(15 downto 0),
      s_axi_CTRL_WSTRB(1 downto 0) => s_axi_CTRL_WSTRB(1 downto 0),
      s_axi_CTRL_WVALID => s_axi_CTRL_WVALID,
      \tmp14_reg_559_reg[15]\(15 downto 0) => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5(15 downto 0)
    );
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
\add_ln34_1_reg_585_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter4,
      D => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_25,
      Q => add_ln34_1_reg_585(0),
      R => '0'
    );
\add_ln34_1_reg_585_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter4,
      D => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_15,
      Q => add_ln34_1_reg_585(10),
      R => '0'
    );
\add_ln34_1_reg_585_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter4,
      D => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_14,
      Q => add_ln34_1_reg_585(11),
      R => '0'
    );
\add_ln34_1_reg_585_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter4,
      D => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_13,
      Q => add_ln34_1_reg_585(12),
      R => '0'
    );
\add_ln34_1_reg_585_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter4,
      D => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_12,
      Q => add_ln34_1_reg_585(13),
      R => '0'
    );
\add_ln34_1_reg_585_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter4,
      D => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_11,
      Q => add_ln34_1_reg_585(14),
      R => '0'
    );
\add_ln34_1_reg_585_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter4,
      D => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_10,
      Q => add_ln34_1_reg_585(15),
      R => '0'
    );
\add_ln34_1_reg_585_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter4,
      D => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_9,
      Q => add_ln34_1_reg_585(16),
      R => '0'
    );
\add_ln34_1_reg_585_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter4,
      D => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_8,
      Q => add_ln34_1_reg_585(17),
      R => '0'
    );
\add_ln34_1_reg_585_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter4,
      D => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_7,
      Q => add_ln34_1_reg_585(18),
      R => '0'
    );
\add_ln34_1_reg_585_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter4,
      D => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_6,
      Q => add_ln34_1_reg_585(19),
      R => '0'
    );
\add_ln34_1_reg_585_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter4,
      D => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_24,
      Q => add_ln34_1_reg_585(1),
      R => '0'
    );
\add_ln34_1_reg_585_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter4,
      D => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_5,
      Q => add_ln34_1_reg_585(20),
      R => '0'
    );
\add_ln34_1_reg_585_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter4,
      D => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_4,
      Q => add_ln34_1_reg_585(21),
      R => '0'
    );
\add_ln34_1_reg_585_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter4,
      D => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_3,
      Q => add_ln34_1_reg_585(22),
      R => '0'
    );
\add_ln34_1_reg_585_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter4,
      D => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_2,
      Q => add_ln34_1_reg_585(23),
      R => '0'
    );
\add_ln34_1_reg_585_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter4,
      D => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_1,
      Q => add_ln34_1_reg_585(24),
      R => '0'
    );
\add_ln34_1_reg_585_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter4,
      D => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_0,
      Q => add_ln34_1_reg_585(25),
      R => '0'
    );
\add_ln34_1_reg_585_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter4,
      D => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_23,
      Q => add_ln34_1_reg_585(2),
      R => '0'
    );
\add_ln34_1_reg_585_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter4,
      D => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_22,
      Q => add_ln34_1_reg_585(3),
      R => '0'
    );
\add_ln34_1_reg_585_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter4,
      D => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_21,
      Q => add_ln34_1_reg_585(4),
      R => '0'
    );
\add_ln34_1_reg_585_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter4,
      D => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_20,
      Q => add_ln34_1_reg_585(5),
      R => '0'
    );
\add_ln34_1_reg_585_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter4,
      D => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_19,
      Q => add_ln34_1_reg_585(6),
      R => '0'
    );
\add_ln34_1_reg_585_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter4,
      D => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_18,
      Q => add_ln34_1_reg_585(7),
      R => '0'
    );
\add_ln34_1_reg_585_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter4,
      D => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_17,
      Q => add_ln34_1_reg_585(8),
      R => '0'
    );
\add_ln34_1_reg_585_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter4,
      D => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_16,
      Q => add_ln34_1_reg_585(9),
      R => '0'
    );
\add_ln34_3_reg_565[13]_i_10\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \tmp12_reg_553_reg_n_0_[8]\,
      I1 => \tmp12_reg_553_reg_n_0_[10]\,
      I2 => \tmp10_reg_547_reg_n_0_[9]\,
      O => \add_ln34_3_reg_565[13]_i_10_n_0\
    );
\add_ln34_3_reg_565[13]_i_11\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \tmp12_reg_553_reg_n_0_[7]\,
      I1 => \tmp12_reg_553_reg_n_0_[9]\,
      I2 => \tmp10_reg_547_reg_n_0_[8]\,
      O => \add_ln34_3_reg_565[13]_i_11_n_0\
    );
\add_ln34_3_reg_565[13]_i_12\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \tmp12_reg_553_reg_n_0_[6]\,
      I1 => \tmp12_reg_553_reg_n_0_[8]\,
      I2 => \tmp10_reg_547_reg_n_0_[7]\,
      O => \add_ln34_3_reg_565[13]_i_12_n_0\
    );
\add_ln34_3_reg_565[13]_i_13\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \tmp12_reg_553_reg_n_0_[5]\,
      I1 => \tmp12_reg_553_reg_n_0_[7]\,
      I2 => \tmp10_reg_547_reg_n_0_[6]\,
      O => \add_ln34_3_reg_565[13]_i_13_n_0\
    );
\add_ln34_3_reg_565[13]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFE8E800"
    )
        port map (
      I0 => \tmp10_reg_547_reg_n_0_[8]\,
      I1 => \tmp12_reg_553_reg_n_0_[9]\,
      I2 => \tmp12_reg_553_reg_n_0_[7]\,
      I3 => \tmp10_reg_547_reg_n_0_[7]\,
      I4 => \add_ln34_3_reg_565[13]_i_10_n_0\,
      O => \add_ln34_3_reg_565[13]_i_2_n_0\
    );
\add_ln34_3_reg_565[13]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFE8E800"
    )
        port map (
      I0 => \tmp10_reg_547_reg_n_0_[7]\,
      I1 => \tmp12_reg_553_reg_n_0_[8]\,
      I2 => \tmp12_reg_553_reg_n_0_[6]\,
      I3 => \tmp10_reg_547_reg_n_0_[6]\,
      I4 => \add_ln34_3_reg_565[13]_i_11_n_0\,
      O => \add_ln34_3_reg_565[13]_i_3_n_0\
    );
\add_ln34_3_reg_565[13]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFE8E800"
    )
        port map (
      I0 => \tmp10_reg_547_reg_n_0_[6]\,
      I1 => \tmp12_reg_553_reg_n_0_[7]\,
      I2 => \tmp12_reg_553_reg_n_0_[5]\,
      I3 => \tmp10_reg_547_reg_n_0_[5]\,
      I4 => \add_ln34_3_reg_565[13]_i_12_n_0\,
      O => \add_ln34_3_reg_565[13]_i_4_n_0\
    );
\add_ln34_3_reg_565[13]_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFE8E800"
    )
        port map (
      I0 => \tmp10_reg_547_reg_n_0_[5]\,
      I1 => \tmp12_reg_553_reg_n_0_[6]\,
      I2 => \tmp12_reg_553_reg_n_0_[4]\,
      I3 => \tmp10_reg_547_reg_n_0_[4]\,
      I4 => \add_ln34_3_reg_565[13]_i_13_n_0\,
      O => \add_ln34_3_reg_565[13]_i_5_n_0\
    );
\add_ln34_3_reg_565[13]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \add_ln34_3_reg_565[13]_i_2_n_0\,
      I1 => \add_ln34_3_reg_565[17]_i_12_n_0\,
      I2 => \tmp10_reg_547_reg_n_0_[8]\,
      I3 => \tmp12_reg_553_reg_n_0_[8]\,
      I4 => \tmp12_reg_553_reg_n_0_[10]\,
      I5 => \tmp10_reg_547_reg_n_0_[9]\,
      O => \add_ln34_3_reg_565[13]_i_6_n_0\
    );
\add_ln34_3_reg_565[13]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \add_ln34_3_reg_565[13]_i_3_n_0\,
      I1 => \add_ln34_3_reg_565[13]_i_10_n_0\,
      I2 => \tmp10_reg_547_reg_n_0_[7]\,
      I3 => \tmp12_reg_553_reg_n_0_[7]\,
      I4 => \tmp12_reg_553_reg_n_0_[9]\,
      I5 => \tmp10_reg_547_reg_n_0_[8]\,
      O => \add_ln34_3_reg_565[13]_i_7_n_0\
    );
\add_ln34_3_reg_565[13]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \add_ln34_3_reg_565[13]_i_4_n_0\,
      I1 => \add_ln34_3_reg_565[13]_i_11_n_0\,
      I2 => \tmp10_reg_547_reg_n_0_[6]\,
      I3 => \tmp12_reg_553_reg_n_0_[6]\,
      I4 => \tmp12_reg_553_reg_n_0_[8]\,
      I5 => \tmp10_reg_547_reg_n_0_[7]\,
      O => \add_ln34_3_reg_565[13]_i_8_n_0\
    );
\add_ln34_3_reg_565[13]_i_9\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \add_ln34_3_reg_565[13]_i_5_n_0\,
      I1 => \add_ln34_3_reg_565[13]_i_12_n_0\,
      I2 => \tmp10_reg_547_reg_n_0_[5]\,
      I3 => \tmp12_reg_553_reg_n_0_[5]\,
      I4 => \tmp12_reg_553_reg_n_0_[7]\,
      I5 => \tmp10_reg_547_reg_n_0_[6]\,
      O => \add_ln34_3_reg_565[13]_i_9_n_0\
    );
\add_ln34_3_reg_565[17]_i_10\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \tmp12_reg_553_reg_n_0_[11]\,
      I1 => \tmp12_reg_553_reg_n_0_[13]\,
      I2 => \tmp10_reg_547_reg_n_0_[12]\,
      O => \add_ln34_3_reg_565[17]_i_10_n_0\
    );
\add_ln34_3_reg_565[17]_i_11\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \tmp12_reg_553_reg_n_0_[10]\,
      I1 => \tmp12_reg_553_reg_n_0_[12]\,
      I2 => \tmp10_reg_547_reg_n_0_[11]\,
      O => \add_ln34_3_reg_565[17]_i_11_n_0\
    );
\add_ln34_3_reg_565[17]_i_12\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \tmp12_reg_553_reg_n_0_[9]\,
      I1 => \tmp12_reg_553_reg_n_0_[11]\,
      I2 => \tmp10_reg_547_reg_n_0_[10]\,
      O => \add_ln34_3_reg_565[17]_i_12_n_0\
    );
\add_ln34_3_reg_565[17]_i_13\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \tmp12_reg_553_reg_n_0_[12]\,
      I1 => \tmp12_reg_553_reg_n_0_[14]\,
      I2 => \tmp10_reg_547_reg_n_0_[13]\,
      O => \add_ln34_3_reg_565[17]_i_13_n_0\
    );
\add_ln34_3_reg_565[17]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E800FFE8FFE8E800"
    )
        port map (
      I0 => \tmp10_reg_547_reg_n_0_[12]\,
      I1 => \tmp12_reg_553_reg_n_0_[13]\,
      I2 => \tmp12_reg_553_reg_n_0_[11]\,
      I3 => \tmp10_reg_547_reg_n_0_[11]\,
      I4 => \tmp12_reg_553_reg_n_0_[12]\,
      I5 => \add_ln34_3_reg_565[21]_i_11_n_0\,
      O => \add_ln34_3_reg_565[17]_i_2_n_0\
    );
\add_ln34_3_reg_565[17]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFE8E800"
    )
        port map (
      I0 => \tmp10_reg_547_reg_n_0_[11]\,
      I1 => \tmp12_reg_553_reg_n_0_[12]\,
      I2 => \tmp12_reg_553_reg_n_0_[10]\,
      I3 => \tmp10_reg_547_reg_n_0_[10]\,
      I4 => \add_ln34_3_reg_565[17]_i_10_n_0\,
      O => \add_ln34_3_reg_565[17]_i_3_n_0\
    );
\add_ln34_3_reg_565[17]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFE8E800"
    )
        port map (
      I0 => \tmp10_reg_547_reg_n_0_[10]\,
      I1 => \tmp12_reg_553_reg_n_0_[11]\,
      I2 => \tmp12_reg_553_reg_n_0_[9]\,
      I3 => \tmp10_reg_547_reg_n_0_[9]\,
      I4 => \add_ln34_3_reg_565[17]_i_11_n_0\,
      O => \add_ln34_3_reg_565[17]_i_4_n_0\
    );
\add_ln34_3_reg_565[17]_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFE8E800"
    )
        port map (
      I0 => \tmp10_reg_547_reg_n_0_[9]\,
      I1 => \tmp12_reg_553_reg_n_0_[10]\,
      I2 => \tmp12_reg_553_reg_n_0_[8]\,
      I3 => \tmp10_reg_547_reg_n_0_[8]\,
      I4 => \add_ln34_3_reg_565[17]_i_12_n_0\,
      O => \add_ln34_3_reg_565[17]_i_5_n_0\
    );
\add_ln34_3_reg_565[17]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \add_ln34_3_reg_565[17]_i_2_n_0\,
      I1 => \add_ln34_3_reg_565[21]_i_12_n_0\,
      I2 => \tmp10_reg_547_reg_n_0_[12]\,
      I3 => \tmp10_reg_547_reg_n_0_[13]\,
      I4 => \tmp12_reg_553_reg_n_0_[12]\,
      I5 => \tmp12_reg_553_reg_n_0_[14]\,
      O => \add_ln34_3_reg_565[17]_i_6_n_0\
    );
\add_ln34_3_reg_565[17]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \add_ln34_3_reg_565[17]_i_3_n_0\,
      I1 => \add_ln34_3_reg_565[17]_i_13_n_0\,
      I2 => \tmp10_reg_547_reg_n_0_[11]\,
      I3 => \tmp12_reg_553_reg_n_0_[11]\,
      I4 => \tmp12_reg_553_reg_n_0_[13]\,
      I5 => \tmp10_reg_547_reg_n_0_[12]\,
      O => \add_ln34_3_reg_565[17]_i_7_n_0\
    );
\add_ln34_3_reg_565[17]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \add_ln34_3_reg_565[17]_i_4_n_0\,
      I1 => \add_ln34_3_reg_565[17]_i_10_n_0\,
      I2 => \tmp10_reg_547_reg_n_0_[10]\,
      I3 => \tmp12_reg_553_reg_n_0_[10]\,
      I4 => \tmp12_reg_553_reg_n_0_[12]\,
      I5 => \tmp10_reg_547_reg_n_0_[11]\,
      O => \add_ln34_3_reg_565[17]_i_8_n_0\
    );
\add_ln34_3_reg_565[17]_i_9\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \add_ln34_3_reg_565[17]_i_5_n_0\,
      I1 => \add_ln34_3_reg_565[17]_i_11_n_0\,
      I2 => \tmp10_reg_547_reg_n_0_[9]\,
      I3 => \tmp12_reg_553_reg_n_0_[9]\,
      I4 => \tmp12_reg_553_reg_n_0_[11]\,
      I5 => \tmp10_reg_547_reg_n_0_[10]\,
      O => \add_ln34_3_reg_565[17]_i_9_n_0\
    );
\add_ln34_3_reg_565[21]_i_10\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => \tmp10_reg_547_reg_n_0_[15]\,
      I1 => p_shl23_fu_398_p10,
      O => \add_ln34_3_reg_565[21]_i_10_n_0\
    );
\add_ln34_3_reg_565[21]_i_11\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \tmp10_reg_547_reg_n_0_[13]\,
      I1 => \tmp12_reg_553_reg_n_0_[14]\,
      O => \add_ln34_3_reg_565[21]_i_11_n_0\
    );
\add_ln34_3_reg_565[21]_i_12\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \tmp12_reg_553_reg_n_0_[13]\,
      I1 => \tmp12_reg_553_reg_n_0_[15]\,
      I2 => \tmp10_reg_547_reg_n_0_[14]\,
      O => \add_ln34_3_reg_565[21]_i_12_n_0\
    );
\add_ln34_3_reg_565[21]_i_13\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \tmp12_reg_553_reg_n_0_[14]\,
      I1 => \tmp10_reg_547_reg_n_0_[13]\,
      O => \add_ln34_3_reg_565[21]_i_13_n_0\
    );
\add_ln34_3_reg_565[21]_i_14\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"69"
    )
        port map (
      I0 => \tmp10_reg_547_reg_n_0_[14]\,
      I1 => p_shl26_fu_381_p10,
      I2 => \tmp12_reg_553_reg_n_0_[15]\,
      O => \add_ln34_3_reg_565[21]_i_14_n_0\
    );
\add_ln34_3_reg_565[21]_i_15\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \tmp12_reg_553_reg_n_0_[13]\,
      I1 => \tmp12_reg_553_reg_n_0_[15]\,
      I2 => \tmp10_reg_547_reg_n_0_[14]\,
      O => \add_ln34_3_reg_565[21]_i_15_n_0\
    );
\add_ln34_3_reg_565[21]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"D400FFD4"
    )
        port map (
      I0 => p_shl26_fu_381_p10,
      I1 => \tmp10_reg_547_reg_n_0_[14]\,
      I2 => \tmp12_reg_553_reg_n_0_[15]\,
      I3 => \tmp10_reg_547_reg_n_0_[15]\,
      I4 => p_shl23_fu_398_p10,
      O => \add_ln34_3_reg_565[21]_i_2_n_0\
    );
\add_ln34_3_reg_565[21]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"80EAEA80EA8080EA"
    )
        port map (
      I0 => \add_ln34_3_reg_565[21]_i_10_n_0\,
      I1 => \tmp12_reg_553_reg_n_0_[14]\,
      I2 => \tmp10_reg_547_reg_n_0_[13]\,
      I3 => \tmp10_reg_547_reg_n_0_[14]\,
      I4 => p_shl26_fu_381_p10,
      I5 => \tmp12_reg_553_reg_n_0_[15]\,
      O => \add_ln34_3_reg_565[21]_i_3_n_0\
    );
\add_ln34_3_reg_565[21]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E800FFE8FFE8E800"
    )
        port map (
      I0 => \tmp10_reg_547_reg_n_0_[14]\,
      I1 => \tmp12_reg_553_reg_n_0_[15]\,
      I2 => \tmp12_reg_553_reg_n_0_[13]\,
      I3 => \add_ln34_3_reg_565[21]_i_11_n_0\,
      I4 => p_shl23_fu_398_p10,
      I5 => \tmp10_reg_547_reg_n_0_[15]\,
      O => \add_ln34_3_reg_565[21]_i_4_n_0\
    );
\add_ln34_3_reg_565[21]_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFE8E800"
    )
        port map (
      I0 => \tmp12_reg_553_reg_n_0_[14]\,
      I1 => \tmp12_reg_553_reg_n_0_[12]\,
      I2 => \tmp10_reg_547_reg_n_0_[13]\,
      I3 => \tmp10_reg_547_reg_n_0_[12]\,
      I4 => \add_ln34_3_reg_565[21]_i_12_n_0\,
      O => \add_ln34_3_reg_565[21]_i_5_n_0\
    );
\add_ln34_3_reg_565[21]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"D444222B"
    )
        port map (
      I0 => p_shl23_fu_398_p10,
      I1 => \tmp10_reg_547_reg_n_0_[15]\,
      I2 => \tmp12_reg_553_reg_n_0_[15]\,
      I3 => \tmp10_reg_547_reg_n_0_[14]\,
      I4 => p_shl26_fu_381_p10,
      O => \add_ln34_3_reg_565[21]_i_6_n_0\
    );
\add_ln34_3_reg_565[21]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9EC7389E389E6138"
    )
        port map (
      I0 => \add_ln34_3_reg_565[21]_i_13_n_0\,
      I1 => p_shl23_fu_398_p10,
      I2 => \tmp10_reg_547_reg_n_0_[15]\,
      I3 => p_shl26_fu_381_p10,
      I4 => \tmp10_reg_547_reg_n_0_[14]\,
      I5 => \tmp12_reg_553_reg_n_0_[15]\,
      O => \add_ln34_3_reg_565[21]_i_7_n_0\
    );
\add_ln34_3_reg_565[21]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6999966669996999"
    )
        port map (
      I0 => \add_ln34_3_reg_565[21]_i_4_n_0\,
      I1 => \add_ln34_3_reg_565[21]_i_14_n_0\,
      I2 => \tmp10_reg_547_reg_n_0_[13]\,
      I3 => \tmp12_reg_553_reg_n_0_[14]\,
      I4 => \tmp10_reg_547_reg_n_0_[15]\,
      I5 => p_shl23_fu_398_p10,
      O => \add_ln34_3_reg_565[21]_i_8_n_0\
    );
\add_ln34_3_reg_565[21]_i_9\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6996966996696996"
    )
        port map (
      I0 => \add_ln34_3_reg_565[21]_i_5_n_0\,
      I1 => \tmp10_reg_547_reg_n_0_[15]\,
      I2 => p_shl23_fu_398_p10,
      I3 => \tmp12_reg_553_reg_n_0_[14]\,
      I4 => \tmp10_reg_547_reg_n_0_[13]\,
      I5 => \add_ln34_3_reg_565[21]_i_15_n_0\,
      O => \add_ln34_3_reg_565[21]_i_9_n_0\
    );
\add_ln34_3_reg_565[5]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \tmp12_reg_553_reg_n_0_[1]\,
      I1 => \tmp12_reg_553_reg_n_0_[3]\,
      I2 => \tmp10_reg_547_reg_n_0_[2]\,
      O => \add_ln34_3_reg_565[5]_i_2_n_0\
    );
\add_ln34_3_reg_565[5]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9669699669966996"
    )
        port map (
      I0 => \tmp10_reg_547_reg_n_0_[2]\,
      I1 => \tmp12_reg_553_reg_n_0_[3]\,
      I2 => \tmp12_reg_553_reg_n_0_[1]\,
      I3 => \tmp10_reg_547_reg_n_0_[0]\,
      I4 => \tmp12_reg_553_reg_n_0_[2]\,
      I5 => \tmp10_reg_547_reg_n_0_[1]\,
      O => \add_ln34_3_reg_565[5]_i_3_n_0\
    );
\add_ln34_3_reg_565[5]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \tmp12_reg_553_reg_n_0_[2]\,
      I1 => \tmp10_reg_547_reg_n_0_[1]\,
      I2 => \tmp12_reg_553_reg_n_0_[0]\,
      O => \add_ln34_3_reg_565[5]_i_4_n_0\
    );
\add_ln34_3_reg_565[5]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \tmp10_reg_547_reg_n_0_[0]\,
      I1 => \tmp12_reg_553_reg_n_0_[1]\,
      O => \add_ln34_3_reg_565[5]_i_5_n_0\
    );
\add_ln34_3_reg_565[9]_i_10\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \tmp12_reg_553_reg_n_0_[4]\,
      I1 => \tmp12_reg_553_reg_n_0_[6]\,
      I2 => \tmp10_reg_547_reg_n_0_[5]\,
      O => \add_ln34_3_reg_565[9]_i_10_n_0\
    );
\add_ln34_3_reg_565[9]_i_11\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \tmp12_reg_553_reg_n_0_[3]\,
      I1 => \tmp12_reg_553_reg_n_0_[5]\,
      I2 => \tmp10_reg_547_reg_n_0_[4]\,
      O => \add_ln34_3_reg_565[9]_i_11_n_0\
    );
\add_ln34_3_reg_565[9]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFE8E800"
    )
        port map (
      I0 => \tmp10_reg_547_reg_n_0_[4]\,
      I1 => \tmp12_reg_553_reg_n_0_[5]\,
      I2 => \tmp12_reg_553_reg_n_0_[3]\,
      I3 => \tmp10_reg_547_reg_n_0_[3]\,
      I4 => \add_ln34_3_reg_565[9]_i_10_n_0\,
      O => \add_ln34_3_reg_565[9]_i_2_n_0\
    );
\add_ln34_3_reg_565[9]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFE8E800"
    )
        port map (
      I0 => \tmp10_reg_547_reg_n_0_[3]\,
      I1 => \tmp12_reg_553_reg_n_0_[4]\,
      I2 => \tmp12_reg_553_reg_n_0_[2]\,
      I3 => \tmp10_reg_547_reg_n_0_[2]\,
      I4 => \add_ln34_3_reg_565[9]_i_11_n_0\,
      O => \add_ln34_3_reg_565[9]_i_3_n_0\
    );
\add_ln34_3_reg_565[9]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"C08C8CC0"
    )
        port map (
      I0 => \tmp10_reg_547_reg_n_0_[0]\,
      I1 => \tmp10_reg_547_reg_n_0_[1]\,
      I2 => \tmp12_reg_553_reg_n_0_[2]\,
      I3 => \tmp12_reg_553_reg_n_0_[4]\,
      I4 => \tmp10_reg_547_reg_n_0_[3]\,
      O => \add_ln34_3_reg_565[9]_i_4_n_0\
    );
\add_ln34_3_reg_565[9]_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BC4343BC"
    )
        port map (
      I0 => \tmp10_reg_547_reg_n_0_[0]\,
      I1 => \tmp10_reg_547_reg_n_0_[1]\,
      I2 => \tmp12_reg_553_reg_n_0_[2]\,
      I3 => \tmp12_reg_553_reg_n_0_[4]\,
      I4 => \tmp10_reg_547_reg_n_0_[3]\,
      O => \add_ln34_3_reg_565[9]_i_5_n_0\
    );
\add_ln34_3_reg_565[9]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \add_ln34_3_reg_565[9]_i_2_n_0\,
      I1 => \add_ln34_3_reg_565[13]_i_13_n_0\,
      I2 => \tmp10_reg_547_reg_n_0_[4]\,
      I3 => \tmp12_reg_553_reg_n_0_[4]\,
      I4 => \tmp12_reg_553_reg_n_0_[6]\,
      I5 => \tmp10_reg_547_reg_n_0_[5]\,
      O => \add_ln34_3_reg_565[9]_i_6_n_0\
    );
\add_ln34_3_reg_565[9]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \add_ln34_3_reg_565[9]_i_3_n_0\,
      I1 => \add_ln34_3_reg_565[9]_i_10_n_0\,
      I2 => \tmp10_reg_547_reg_n_0_[3]\,
      I3 => \tmp12_reg_553_reg_n_0_[3]\,
      I4 => \tmp12_reg_553_reg_n_0_[5]\,
      I5 => \tmp10_reg_547_reg_n_0_[4]\,
      O => \add_ln34_3_reg_565[9]_i_7_n_0\
    );
\add_ln34_3_reg_565[9]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \add_ln34_3_reg_565[9]_i_4_n_0\,
      I1 => \add_ln34_3_reg_565[9]_i_11_n_0\,
      I2 => \tmp10_reg_547_reg_n_0_[2]\,
      I3 => \tmp12_reg_553_reg_n_0_[2]\,
      I4 => \tmp12_reg_553_reg_n_0_[4]\,
      I5 => \tmp10_reg_547_reg_n_0_[3]\,
      O => \add_ln34_3_reg_565[9]_i_8_n_0\
    );
\add_ln34_3_reg_565[9]_i_9\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"566A"
    )
        port map (
      I0 => \add_ln34_3_reg_565[9]_i_5_n_0\,
      I1 => \tmp10_reg_547_reg_n_0_[2]\,
      I2 => \tmp12_reg_553_reg_n_0_[3]\,
      I3 => \tmp12_reg_553_reg_n_0_[1]\,
      O => \add_ln34_3_reg_565[9]_i_9_n_0\
    );
\add_ln34_3_reg_565_pp0_iter2_reg_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => \add_ln34_3_reg_565_reg_n_0_[10]\,
      Q => add_ln34_3_reg_565_pp0_iter2_reg_reg(8),
      R => '0'
    );
\add_ln34_3_reg_565_pp0_iter2_reg_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => \add_ln34_3_reg_565_reg_n_0_[11]\,
      Q => add_ln34_3_reg_565_pp0_iter2_reg_reg(9),
      R => '0'
    );
\add_ln34_3_reg_565_pp0_iter2_reg_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => \add_ln34_3_reg_565_reg_n_0_[12]\,
      Q => add_ln34_3_reg_565_pp0_iter2_reg_reg(10),
      R => '0'
    );
\add_ln34_3_reg_565_pp0_iter2_reg_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => \add_ln34_3_reg_565_reg_n_0_[13]\,
      Q => add_ln34_3_reg_565_pp0_iter2_reg_reg(11),
      R => '0'
    );
\add_ln34_3_reg_565_pp0_iter2_reg_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => \add_ln34_3_reg_565_reg_n_0_[14]\,
      Q => add_ln34_3_reg_565_pp0_iter2_reg_reg(12),
      R => '0'
    );
\add_ln34_3_reg_565_pp0_iter2_reg_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => \add_ln34_3_reg_565_reg_n_0_[15]\,
      Q => add_ln34_3_reg_565_pp0_iter2_reg_reg(13),
      R => '0'
    );
\add_ln34_3_reg_565_pp0_iter2_reg_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => \add_ln34_3_reg_565_reg_n_0_[16]\,
      Q => add_ln34_3_reg_565_pp0_iter2_reg_reg(14),
      R => '0'
    );
\add_ln34_3_reg_565_pp0_iter2_reg_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => \add_ln34_3_reg_565_reg_n_0_[17]\,
      Q => add_ln34_3_reg_565_pp0_iter2_reg_reg(15),
      R => '0'
    );
\add_ln34_3_reg_565_pp0_iter2_reg_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => \add_ln34_3_reg_565_reg_n_0_[18]\,
      Q => add_ln34_3_reg_565_pp0_iter2_reg_reg(16),
      R => '0'
    );
\add_ln34_3_reg_565_pp0_iter2_reg_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => \add_ln34_3_reg_565_reg_n_0_[19]\,
      Q => add_ln34_3_reg_565_pp0_iter2_reg_reg(17),
      R => '0'
    );
\add_ln34_3_reg_565_pp0_iter2_reg_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => \add_ln34_3_reg_565_reg_n_0_[20]\,
      Q => add_ln34_3_reg_565_pp0_iter2_reg_reg(18),
      R => '0'
    );
\add_ln34_3_reg_565_pp0_iter2_reg_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => \add_ln34_3_reg_565_reg_n_0_[21]\,
      Q => add_ln34_3_reg_565_pp0_iter2_reg_reg(19),
      R => '0'
    );
\add_ln34_3_reg_565_pp0_iter2_reg_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => \add_ln34_3_reg_565_reg_n_0_[22]\,
      Q => add_ln34_3_reg_565_pp0_iter2_reg_reg(20),
      R => '0'
    );
\add_ln34_3_reg_565_pp0_iter2_reg_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => \add_ln34_3_reg_565_reg_n_0_[2]\,
      Q => add_ln34_3_reg_565_pp0_iter2_reg_reg(0),
      R => '0'
    );
\add_ln34_3_reg_565_pp0_iter2_reg_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => \add_ln34_3_reg_565_reg_n_0_[3]\,
      Q => add_ln34_3_reg_565_pp0_iter2_reg_reg(1),
      R => '0'
    );
\add_ln34_3_reg_565_pp0_iter2_reg_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => \add_ln34_3_reg_565_reg_n_0_[4]\,
      Q => add_ln34_3_reg_565_pp0_iter2_reg_reg(2),
      R => '0'
    );
\add_ln34_3_reg_565_pp0_iter2_reg_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => \add_ln34_3_reg_565_reg_n_0_[5]\,
      Q => add_ln34_3_reg_565_pp0_iter2_reg_reg(3),
      R => '0'
    );
\add_ln34_3_reg_565_pp0_iter2_reg_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => \add_ln34_3_reg_565_reg_n_0_[6]\,
      Q => add_ln34_3_reg_565_pp0_iter2_reg_reg(4),
      R => '0'
    );
\add_ln34_3_reg_565_pp0_iter2_reg_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => \add_ln34_3_reg_565_reg_n_0_[7]\,
      Q => add_ln34_3_reg_565_pp0_iter2_reg_reg(5),
      R => '0'
    );
\add_ln34_3_reg_565_pp0_iter2_reg_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => \add_ln34_3_reg_565_reg_n_0_[8]\,
      Q => add_ln34_3_reg_565_pp0_iter2_reg_reg(6),
      R => '0'
    );
\add_ln34_3_reg_565_pp0_iter2_reg_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => \add_ln34_3_reg_565_reg_n_0_[9]\,
      Q => add_ln34_3_reg_565_pp0_iter2_reg_reg(7),
      R => '0'
    );
\add_ln34_3_reg_565_pp0_iter3_reg_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_3_reg_565_pp0_iter2_reg_reg(8),
      Q => add_ln34_3_reg_565_pp0_iter3_reg_reg(8),
      R => '0'
    );
\add_ln34_3_reg_565_pp0_iter3_reg_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_3_reg_565_pp0_iter2_reg_reg(9),
      Q => add_ln34_3_reg_565_pp0_iter3_reg_reg(9),
      R => '0'
    );
\add_ln34_3_reg_565_pp0_iter3_reg_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_3_reg_565_pp0_iter2_reg_reg(10),
      Q => add_ln34_3_reg_565_pp0_iter3_reg_reg(10),
      R => '0'
    );
\add_ln34_3_reg_565_pp0_iter3_reg_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_3_reg_565_pp0_iter2_reg_reg(11),
      Q => add_ln34_3_reg_565_pp0_iter3_reg_reg(11),
      R => '0'
    );
\add_ln34_3_reg_565_pp0_iter3_reg_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_3_reg_565_pp0_iter2_reg_reg(12),
      Q => add_ln34_3_reg_565_pp0_iter3_reg_reg(12),
      R => '0'
    );
\add_ln34_3_reg_565_pp0_iter3_reg_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_3_reg_565_pp0_iter2_reg_reg(13),
      Q => add_ln34_3_reg_565_pp0_iter3_reg_reg(13),
      R => '0'
    );
\add_ln34_3_reg_565_pp0_iter3_reg_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_3_reg_565_pp0_iter2_reg_reg(14),
      Q => add_ln34_3_reg_565_pp0_iter3_reg_reg(14),
      R => '0'
    );
\add_ln34_3_reg_565_pp0_iter3_reg_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_3_reg_565_pp0_iter2_reg_reg(15),
      Q => add_ln34_3_reg_565_pp0_iter3_reg_reg(15),
      R => '0'
    );
\add_ln34_3_reg_565_pp0_iter3_reg_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_3_reg_565_pp0_iter2_reg_reg(16),
      Q => add_ln34_3_reg_565_pp0_iter3_reg_reg(16),
      R => '0'
    );
\add_ln34_3_reg_565_pp0_iter3_reg_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_3_reg_565_pp0_iter2_reg_reg(17),
      Q => add_ln34_3_reg_565_pp0_iter3_reg_reg(17),
      R => '0'
    );
\add_ln34_3_reg_565_pp0_iter3_reg_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_3_reg_565_pp0_iter2_reg_reg(18),
      Q => add_ln34_3_reg_565_pp0_iter3_reg_reg(18),
      R => '0'
    );
\add_ln34_3_reg_565_pp0_iter3_reg_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_3_reg_565_pp0_iter2_reg_reg(19),
      Q => add_ln34_3_reg_565_pp0_iter3_reg_reg(19),
      R => '0'
    );
\add_ln34_3_reg_565_pp0_iter3_reg_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_3_reg_565_pp0_iter2_reg_reg(20),
      Q => add_ln34_3_reg_565_pp0_iter3_reg_reg(20),
      R => '0'
    );
\add_ln34_3_reg_565_pp0_iter3_reg_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_3_reg_565_pp0_iter2_reg_reg(0),
      Q => add_ln34_3_reg_565_pp0_iter3_reg_reg(0),
      R => '0'
    );
\add_ln34_3_reg_565_pp0_iter3_reg_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_3_reg_565_pp0_iter2_reg_reg(1),
      Q => add_ln34_3_reg_565_pp0_iter3_reg_reg(1),
      R => '0'
    );
\add_ln34_3_reg_565_pp0_iter3_reg_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_3_reg_565_pp0_iter2_reg_reg(2),
      Q => add_ln34_3_reg_565_pp0_iter3_reg_reg(2),
      R => '0'
    );
\add_ln34_3_reg_565_pp0_iter3_reg_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_3_reg_565_pp0_iter2_reg_reg(3),
      Q => add_ln34_3_reg_565_pp0_iter3_reg_reg(3),
      R => '0'
    );
\add_ln34_3_reg_565_pp0_iter3_reg_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_3_reg_565_pp0_iter2_reg_reg(4),
      Q => add_ln34_3_reg_565_pp0_iter3_reg_reg(4),
      R => '0'
    );
\add_ln34_3_reg_565_pp0_iter3_reg_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_3_reg_565_pp0_iter2_reg_reg(5),
      Q => add_ln34_3_reg_565_pp0_iter3_reg_reg(5),
      R => '0'
    );
\add_ln34_3_reg_565_pp0_iter3_reg_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_3_reg_565_pp0_iter2_reg_reg(6),
      Q => add_ln34_3_reg_565_pp0_iter3_reg_reg(6),
      R => '0'
    );
\add_ln34_3_reg_565_pp0_iter3_reg_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_3_reg_565_pp0_iter2_reg_reg(7),
      Q => add_ln34_3_reg_565_pp0_iter3_reg_reg(7),
      R => '0'
    );
\add_ln34_3_reg_565_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => p_0_in(8),
      Q => \add_ln34_3_reg_565_reg_n_0_[10]\,
      R => '0'
    );
\add_ln34_3_reg_565_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => p_0_in(9),
      Q => \add_ln34_3_reg_565_reg_n_0_[11]\,
      R => '0'
    );
\add_ln34_3_reg_565_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => p_0_in(10),
      Q => \add_ln34_3_reg_565_reg_n_0_[12]\,
      R => '0'
    );
\add_ln34_3_reg_565_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => p_0_in(11),
      Q => \add_ln34_3_reg_565_reg_n_0_[13]\,
      R => '0'
    );
\add_ln34_3_reg_565_reg[13]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \add_ln34_3_reg_565_reg[9]_i_1_n_0\,
      CO(3) => \add_ln34_3_reg_565_reg[13]_i_1_n_0\,
      CO(2) => \add_ln34_3_reg_565_reg[13]_i_1_n_1\,
      CO(1) => \add_ln34_3_reg_565_reg[13]_i_1_n_2\,
      CO(0) => \add_ln34_3_reg_565_reg[13]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => \add_ln34_3_reg_565[13]_i_2_n_0\,
      DI(2) => \add_ln34_3_reg_565[13]_i_3_n_0\,
      DI(1) => \add_ln34_3_reg_565[13]_i_4_n_0\,
      DI(0) => \add_ln34_3_reg_565[13]_i_5_n_0\,
      O(3 downto 0) => p_0_in(11 downto 8),
      S(3) => \add_ln34_3_reg_565[13]_i_6_n_0\,
      S(2) => \add_ln34_3_reg_565[13]_i_7_n_0\,
      S(1) => \add_ln34_3_reg_565[13]_i_8_n_0\,
      S(0) => \add_ln34_3_reg_565[13]_i_9_n_0\
    );
\add_ln34_3_reg_565_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => p_0_in(12),
      Q => \add_ln34_3_reg_565_reg_n_0_[14]\,
      R => '0'
    );
\add_ln34_3_reg_565_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => p_0_in(13),
      Q => \add_ln34_3_reg_565_reg_n_0_[15]\,
      R => '0'
    );
\add_ln34_3_reg_565_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => p_0_in(14),
      Q => \add_ln34_3_reg_565_reg_n_0_[16]\,
      R => '0'
    );
\add_ln34_3_reg_565_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => p_0_in(15),
      Q => \add_ln34_3_reg_565_reg_n_0_[17]\,
      R => '0'
    );
\add_ln34_3_reg_565_reg[17]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \add_ln34_3_reg_565_reg[13]_i_1_n_0\,
      CO(3) => \add_ln34_3_reg_565_reg[17]_i_1_n_0\,
      CO(2) => \add_ln34_3_reg_565_reg[17]_i_1_n_1\,
      CO(1) => \add_ln34_3_reg_565_reg[17]_i_1_n_2\,
      CO(0) => \add_ln34_3_reg_565_reg[17]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => \add_ln34_3_reg_565[17]_i_2_n_0\,
      DI(2) => \add_ln34_3_reg_565[17]_i_3_n_0\,
      DI(1) => \add_ln34_3_reg_565[17]_i_4_n_0\,
      DI(0) => \add_ln34_3_reg_565[17]_i_5_n_0\,
      O(3 downto 0) => p_0_in(15 downto 12),
      S(3) => \add_ln34_3_reg_565[17]_i_6_n_0\,
      S(2) => \add_ln34_3_reg_565[17]_i_7_n_0\,
      S(1) => \add_ln34_3_reg_565[17]_i_8_n_0\,
      S(0) => \add_ln34_3_reg_565[17]_i_9_n_0\
    );
\add_ln34_3_reg_565_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => p_0_in(16),
      Q => \add_ln34_3_reg_565_reg_n_0_[18]\,
      R => '0'
    );
\add_ln34_3_reg_565_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => p_0_in(17),
      Q => \add_ln34_3_reg_565_reg_n_0_[19]\,
      R => '0'
    );
\add_ln34_3_reg_565_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => p_0_in(18),
      Q => \add_ln34_3_reg_565_reg_n_0_[20]\,
      R => '0'
    );
\add_ln34_3_reg_565_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => p_0_in(19),
      Q => \add_ln34_3_reg_565_reg_n_0_[21]\,
      R => '0'
    );
\add_ln34_3_reg_565_reg[21]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \add_ln34_3_reg_565_reg[17]_i_1_n_0\,
      CO(3) => \add_ln34_3_reg_565_reg[21]_i_1_n_0\,
      CO(2) => \add_ln34_3_reg_565_reg[21]_i_1_n_1\,
      CO(1) => \add_ln34_3_reg_565_reg[21]_i_1_n_2\,
      CO(0) => \add_ln34_3_reg_565_reg[21]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => \add_ln34_3_reg_565[21]_i_2_n_0\,
      DI(2) => \add_ln34_3_reg_565[21]_i_3_n_0\,
      DI(1) => \add_ln34_3_reg_565[21]_i_4_n_0\,
      DI(0) => \add_ln34_3_reg_565[21]_i_5_n_0\,
      O(3 downto 0) => p_0_in(19 downto 16),
      S(3) => \add_ln34_3_reg_565[21]_i_6_n_0\,
      S(2) => \add_ln34_3_reg_565[21]_i_7_n_0\,
      S(1) => \add_ln34_3_reg_565[21]_i_8_n_0\,
      S(0) => \add_ln34_3_reg_565[21]_i_9_n_0\
    );
\add_ln34_3_reg_565_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => p_0_in(20),
      Q => \add_ln34_3_reg_565_reg_n_0_[22]\,
      R => '0'
    );
\add_ln34_3_reg_565_reg[22]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \add_ln34_3_reg_565_reg[21]_i_1_n_0\,
      CO(3 downto 0) => \NLW_add_ln34_3_reg_565_reg[22]_i_1_CO_UNCONNECTED\(3 downto 0),
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 1) => \NLW_add_ln34_3_reg_565_reg[22]_i_1_O_UNCONNECTED\(3 downto 1),
      O(0) => p_0_in(20),
      S(3 downto 0) => B"0001"
    );
\add_ln34_3_reg_565_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => p_0_in(0),
      Q => \add_ln34_3_reg_565_reg_n_0_[2]\,
      R => '0'
    );
\add_ln34_3_reg_565_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => p_0_in(1),
      Q => \add_ln34_3_reg_565_reg_n_0_[3]\,
      R => '0'
    );
\add_ln34_3_reg_565_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => p_0_in(2),
      Q => \add_ln34_3_reg_565_reg_n_0_[4]\,
      R => '0'
    );
\add_ln34_3_reg_565_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => p_0_in(3),
      Q => \add_ln34_3_reg_565_reg_n_0_[5]\,
      R => '0'
    );
\add_ln34_3_reg_565_reg[5]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \add_ln34_3_reg_565_reg[5]_i_1_n_0\,
      CO(2) => \add_ln34_3_reg_565_reg[5]_i_1_n_1\,
      CO(1) => \add_ln34_3_reg_565_reg[5]_i_1_n_2\,
      CO(0) => \add_ln34_3_reg_565_reg[5]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => \add_ln34_3_reg_565[5]_i_2_n_0\,
      DI(2) => \tmp12_reg_553_reg_n_0_[0]\,
      DI(1) => \tmp10_reg_547_reg_n_0_[0]\,
      DI(0) => '0',
      O(3 downto 0) => p_0_in(3 downto 0),
      S(3) => \add_ln34_3_reg_565[5]_i_3_n_0\,
      S(2) => \add_ln34_3_reg_565[5]_i_4_n_0\,
      S(1) => \add_ln34_3_reg_565[5]_i_5_n_0\,
      S(0) => \tmp12_reg_553_reg_n_0_[0]\
    );
\add_ln34_3_reg_565_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => p_0_in(4),
      Q => \add_ln34_3_reg_565_reg_n_0_[6]\,
      R => '0'
    );
\add_ln34_3_reg_565_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => p_0_in(5),
      Q => \add_ln34_3_reg_565_reg_n_0_[7]\,
      R => '0'
    );
\add_ln34_3_reg_565_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => p_0_in(6),
      Q => \add_ln34_3_reg_565_reg_n_0_[8]\,
      R => '0'
    );
\add_ln34_3_reg_565_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => p_0_in(7),
      Q => \add_ln34_3_reg_565_reg_n_0_[9]\,
      R => '0'
    );
\add_ln34_3_reg_565_reg[9]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \add_ln34_3_reg_565_reg[5]_i_1_n_0\,
      CO(3) => \add_ln34_3_reg_565_reg[9]_i_1_n_0\,
      CO(2) => \add_ln34_3_reg_565_reg[9]_i_1_n_1\,
      CO(1) => \add_ln34_3_reg_565_reg[9]_i_1_n_2\,
      CO(0) => \add_ln34_3_reg_565_reg[9]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => \add_ln34_3_reg_565[9]_i_2_n_0\,
      DI(2) => \add_ln34_3_reg_565[9]_i_3_n_0\,
      DI(1) => \add_ln34_3_reg_565[9]_i_4_n_0\,
      DI(0) => \add_ln34_3_reg_565[9]_i_5_n_0\,
      O(3 downto 0) => p_0_in(7 downto 4),
      S(3) => \add_ln34_3_reg_565[9]_i_6_n_0\,
      S(2) => \add_ln34_3_reg_565[9]_i_7_n_0\,
      S(1) => \add_ln34_3_reg_565[9]_i_8_n_0\,
      S(0) => \add_ln34_3_reg_565[9]_i_9_n_0\
    );
\add_ln34_4_reg_590_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_54,
      Q => add_ln34_4_reg_590(0),
      R => '0'
    );
\add_ln34_4_reg_590_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_4_fu_463_p2(10),
      Q => add_ln34_4_reg_590(10),
      R => '0'
    );
\add_ln34_4_reg_590_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_4_fu_463_p2(11),
      Q => add_ln34_4_reg_590(11),
      R => '0'
    );
\add_ln34_4_reg_590_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_4_fu_463_p2(12),
      Q => add_ln34_4_reg_590(12),
      R => '0'
    );
\add_ln34_4_reg_590_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_4_fu_463_p2(13),
      Q => add_ln34_4_reg_590(13),
      R => '0'
    );
\add_ln34_4_reg_590_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_4_fu_463_p2(14),
      Q => add_ln34_4_reg_590(14),
      R => '0'
    );
\add_ln34_4_reg_590_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_4_fu_463_p2(15),
      Q => add_ln34_4_reg_590(15),
      R => '0'
    );
\add_ln34_4_reg_590_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_4_fu_463_p2(16),
      Q => add_ln34_4_reg_590(16),
      R => '0'
    );
\add_ln34_4_reg_590_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_4_fu_463_p2(17),
      Q => add_ln34_4_reg_590(17),
      R => '0'
    );
\add_ln34_4_reg_590_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_4_fu_463_p2(18),
      Q => add_ln34_4_reg_590(18),
      R => '0'
    );
\add_ln34_4_reg_590_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_4_fu_463_p2(19),
      Q => add_ln34_4_reg_590(19),
      R => '0'
    );
\add_ln34_4_reg_590_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_53,
      Q => add_ln34_4_reg_590(1),
      R => '0'
    );
\add_ln34_4_reg_590_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_4_fu_463_p2(20),
      Q => add_ln34_4_reg_590(20),
      R => '0'
    );
\add_ln34_4_reg_590_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_4_fu_463_p2(21),
      Q => add_ln34_4_reg_590(21),
      R => '0'
    );
\add_ln34_4_reg_590_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_4_fu_463_p2(22),
      Q => add_ln34_4_reg_590(22),
      R => '0'
    );
\add_ln34_4_reg_590_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_4_fu_463_p2(23),
      Q => add_ln34_4_reg_590(23),
      R => '0'
    );
\add_ln34_4_reg_590_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_4_fu_463_p2(24),
      Q => add_ln34_4_reg_590(24),
      R => '0'
    );
\add_ln34_4_reg_590_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_4_fu_463_p2(2),
      Q => add_ln34_4_reg_590(2),
      R => '0'
    );
\add_ln34_4_reg_590_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_4_fu_463_p2(3),
      Q => add_ln34_4_reg_590(3),
      R => '0'
    );
\add_ln34_4_reg_590_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_4_fu_463_p2(4),
      Q => add_ln34_4_reg_590(4),
      R => '0'
    );
\add_ln34_4_reg_590_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_4_fu_463_p2(5),
      Q => add_ln34_4_reg_590(5),
      R => '0'
    );
\add_ln34_4_reg_590_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_4_fu_463_p2(6),
      Q => add_ln34_4_reg_590(6),
      R => '0'
    );
\add_ln34_4_reg_590_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_4_fu_463_p2(7),
      Q => add_ln34_4_reg_590(7),
      R => '0'
    );
\add_ln34_4_reg_590_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_4_fu_463_p2(8),
      Q => add_ln34_4_reg_590(8),
      R => '0'
    );
\add_ln34_4_reg_590_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => add_ln34_4_fu_463_p2(9),
      Q => add_ln34_4_reg_590(9),
      R => '0'
    );
am_addmul_16s_16s_7ns_25_4_1_U2: entity work.design_1_fir_filter_0_1_fir_filter_am_addmul_16s_16s_7ns_25_4_1
     port map (
      PCOUT(47) => am_addmul_16s_16s_7ns_25_4_1_U2_n_0,
      PCOUT(46) => am_addmul_16s_16s_7ns_25_4_1_U2_n_1,
      PCOUT(45) => am_addmul_16s_16s_7ns_25_4_1_U2_n_2,
      PCOUT(44) => am_addmul_16s_16s_7ns_25_4_1_U2_n_3,
      PCOUT(43) => am_addmul_16s_16s_7ns_25_4_1_U2_n_4,
      PCOUT(42) => am_addmul_16s_16s_7ns_25_4_1_U2_n_5,
      PCOUT(41) => am_addmul_16s_16s_7ns_25_4_1_U2_n_6,
      PCOUT(40) => am_addmul_16s_16s_7ns_25_4_1_U2_n_7,
      PCOUT(39) => am_addmul_16s_16s_7ns_25_4_1_U2_n_8,
      PCOUT(38) => am_addmul_16s_16s_7ns_25_4_1_U2_n_9,
      PCOUT(37) => am_addmul_16s_16s_7ns_25_4_1_U2_n_10,
      PCOUT(36) => am_addmul_16s_16s_7ns_25_4_1_U2_n_11,
      PCOUT(35) => am_addmul_16s_16s_7ns_25_4_1_U2_n_12,
      PCOUT(34) => am_addmul_16s_16s_7ns_25_4_1_U2_n_13,
      PCOUT(33) => am_addmul_16s_16s_7ns_25_4_1_U2_n_14,
      PCOUT(32) => am_addmul_16s_16s_7ns_25_4_1_U2_n_15,
      PCOUT(31) => am_addmul_16s_16s_7ns_25_4_1_U2_n_16,
      PCOUT(30) => am_addmul_16s_16s_7ns_25_4_1_U2_n_17,
      PCOUT(29) => am_addmul_16s_16s_7ns_25_4_1_U2_n_18,
      PCOUT(28) => am_addmul_16s_16s_7ns_25_4_1_U2_n_19,
      PCOUT(27) => am_addmul_16s_16s_7ns_25_4_1_U2_n_20,
      PCOUT(26) => am_addmul_16s_16s_7ns_25_4_1_U2_n_21,
      PCOUT(25) => am_addmul_16s_16s_7ns_25_4_1_U2_n_22,
      PCOUT(24) => am_addmul_16s_16s_7ns_25_4_1_U2_n_23,
      PCOUT(23) => am_addmul_16s_16s_7ns_25_4_1_U2_n_24,
      PCOUT(22) => am_addmul_16s_16s_7ns_25_4_1_U2_n_25,
      PCOUT(21) => am_addmul_16s_16s_7ns_25_4_1_U2_n_26,
      PCOUT(20) => am_addmul_16s_16s_7ns_25_4_1_U2_n_27,
      PCOUT(19) => am_addmul_16s_16s_7ns_25_4_1_U2_n_28,
      PCOUT(18) => am_addmul_16s_16s_7ns_25_4_1_U2_n_29,
      PCOUT(17) => am_addmul_16s_16s_7ns_25_4_1_U2_n_30,
      PCOUT(16) => am_addmul_16s_16s_7ns_25_4_1_U2_n_31,
      PCOUT(15) => am_addmul_16s_16s_7ns_25_4_1_U2_n_32,
      PCOUT(14) => am_addmul_16s_16s_7ns_25_4_1_U2_n_33,
      PCOUT(13) => am_addmul_16s_16s_7ns_25_4_1_U2_n_34,
      PCOUT(12) => am_addmul_16s_16s_7ns_25_4_1_U2_n_35,
      PCOUT(11) => am_addmul_16s_16s_7ns_25_4_1_U2_n_36,
      PCOUT(10) => am_addmul_16s_16s_7ns_25_4_1_U2_n_37,
      PCOUT(9) => am_addmul_16s_16s_7ns_25_4_1_U2_n_38,
      PCOUT(8) => am_addmul_16s_16s_7ns_25_4_1_U2_n_39,
      PCOUT(7) => am_addmul_16s_16s_7ns_25_4_1_U2_n_40,
      PCOUT(6) => am_addmul_16s_16s_7ns_25_4_1_U2_n_41,
      PCOUT(5) => am_addmul_16s_16s_7ns_25_4_1_U2_n_42,
      PCOUT(4) => am_addmul_16s_16s_7ns_25_4_1_U2_n_43,
      PCOUT(3) => am_addmul_16s_16s_7ns_25_4_1_U2_n_44,
      PCOUT(2) => am_addmul_16s_16s_7ns_25_4_1_U2_n_45,
      PCOUT(1) => am_addmul_16s_16s_7ns_25_4_1_U2_n_46,
      PCOUT(0) => am_addmul_16s_16s_7ns_25_4_1_U2_n_47,
      Q(15 downto 0) => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0(15 downto 0),
      ap_clk => ap_clk,
      ap_enable_reg_pp0_iter0 => ap_enable_reg_pp0_iter0,
      p_reg_reg(15 downto 0) => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(15 downto 0)
    );
ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1: entity work.design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_21s_25_4_1
     port map (
      ACOUT(29) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_0,
      ACOUT(28) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_1,
      ACOUT(27) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_2,
      ACOUT(26) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_3,
      ACOUT(25) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_4,
      ACOUT(24) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_5,
      ACOUT(23) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_6,
      ACOUT(22) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_7,
      ACOUT(21) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_8,
      ACOUT(20) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_9,
      ACOUT(19) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_10,
      ACOUT(18) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_11,
      ACOUT(17) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_12,
      ACOUT(16) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_13,
      ACOUT(15) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_14,
      ACOUT(14) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_15,
      ACOUT(13) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_16,
      ACOUT(12) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_17,
      ACOUT(11) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_18,
      ACOUT(10) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_19,
      ACOUT(9) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_20,
      ACOUT(8) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_21,
      ACOUT(7) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_22,
      ACOUT(6) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_23,
      ACOUT(5) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_24,
      ACOUT(4) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_25,
      ACOUT(3) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_26,
      ACOUT(2) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_27,
      ACOUT(1) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_28,
      ACOUT(0) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_29,
      P(24) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_0,
      P(23) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_1,
      P(22) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_2,
      P(21) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_3,
      P(20) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_4,
      P(19) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_5,
      P(18) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_6,
      P(17) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_7,
      P(16) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_8,
      P(15) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_9,
      P(14) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_10,
      P(13) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_11,
      P(12) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_12,
      P(11) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_13,
      P(10) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_14,
      P(9) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_15,
      P(8) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_16,
      P(7) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_17,
      P(6) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_18,
      P(5) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_19,
      P(4) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_20,
      P(3) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_21,
      P(2) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_22,
      P(1) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_23,
      P(0) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_24,
      Q(15 downto 0) => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9(15 downto 0),
      ap_clk => ap_clk,
      ap_enable_reg_pp0_iter0 => ap_enable_reg_pp0_iter0,
      p_shl_fu_432_p1(16 downto 0) => p_shl_fu_432_p1(19 downto 3)
    );
ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4: entity work.design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_25s_25_4_1
     port map (
      ACOUT(29) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_0,
      ACOUT(28) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_1,
      ACOUT(27) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_2,
      ACOUT(26) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_3,
      ACOUT(25) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_4,
      ACOUT(24) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_5,
      ACOUT(23) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_6,
      ACOUT(22) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_7,
      ACOUT(21) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_8,
      ACOUT(20) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_9,
      ACOUT(19) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_10,
      ACOUT(18) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_11,
      ACOUT(17) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_12,
      ACOUT(16) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_13,
      ACOUT(15) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_14,
      ACOUT(14) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_15,
      ACOUT(13) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_16,
      ACOUT(12) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_17,
      ACOUT(11) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_18,
      ACOUT(10) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_19,
      ACOUT(9) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_20,
      ACOUT(8) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_21,
      ACOUT(7) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_22,
      ACOUT(6) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_23,
      ACOUT(5) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_24,
      ACOUT(4) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_25,
      ACOUT(3) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_26,
      ACOUT(2) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_27,
      ACOUT(1) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_28,
      ACOUT(0) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_29,
      D(24 downto 2) => add_ln34_4_fu_463_p2(24 downto 2),
      D(1) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_53,
      D(0) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U4_n_54,
      PCOUT(47) => am_addmul_16s_16s_7ns_25_4_1_U2_n_0,
      PCOUT(46) => am_addmul_16s_16s_7ns_25_4_1_U2_n_1,
      PCOUT(45) => am_addmul_16s_16s_7ns_25_4_1_U2_n_2,
      PCOUT(44) => am_addmul_16s_16s_7ns_25_4_1_U2_n_3,
      PCOUT(43) => am_addmul_16s_16s_7ns_25_4_1_U2_n_4,
      PCOUT(42) => am_addmul_16s_16s_7ns_25_4_1_U2_n_5,
      PCOUT(41) => am_addmul_16s_16s_7ns_25_4_1_U2_n_6,
      PCOUT(40) => am_addmul_16s_16s_7ns_25_4_1_U2_n_7,
      PCOUT(39) => am_addmul_16s_16s_7ns_25_4_1_U2_n_8,
      PCOUT(38) => am_addmul_16s_16s_7ns_25_4_1_U2_n_9,
      PCOUT(37) => am_addmul_16s_16s_7ns_25_4_1_U2_n_10,
      PCOUT(36) => am_addmul_16s_16s_7ns_25_4_1_U2_n_11,
      PCOUT(35) => am_addmul_16s_16s_7ns_25_4_1_U2_n_12,
      PCOUT(34) => am_addmul_16s_16s_7ns_25_4_1_U2_n_13,
      PCOUT(33) => am_addmul_16s_16s_7ns_25_4_1_U2_n_14,
      PCOUT(32) => am_addmul_16s_16s_7ns_25_4_1_U2_n_15,
      PCOUT(31) => am_addmul_16s_16s_7ns_25_4_1_U2_n_16,
      PCOUT(30) => am_addmul_16s_16s_7ns_25_4_1_U2_n_17,
      PCOUT(29) => am_addmul_16s_16s_7ns_25_4_1_U2_n_18,
      PCOUT(28) => am_addmul_16s_16s_7ns_25_4_1_U2_n_19,
      PCOUT(27) => am_addmul_16s_16s_7ns_25_4_1_U2_n_20,
      PCOUT(26) => am_addmul_16s_16s_7ns_25_4_1_U2_n_21,
      PCOUT(25) => am_addmul_16s_16s_7ns_25_4_1_U2_n_22,
      PCOUT(24) => am_addmul_16s_16s_7ns_25_4_1_U2_n_23,
      PCOUT(23) => am_addmul_16s_16s_7ns_25_4_1_U2_n_24,
      PCOUT(22) => am_addmul_16s_16s_7ns_25_4_1_U2_n_25,
      PCOUT(21) => am_addmul_16s_16s_7ns_25_4_1_U2_n_26,
      PCOUT(20) => am_addmul_16s_16s_7ns_25_4_1_U2_n_27,
      PCOUT(19) => am_addmul_16s_16s_7ns_25_4_1_U2_n_28,
      PCOUT(18) => am_addmul_16s_16s_7ns_25_4_1_U2_n_29,
      PCOUT(17) => am_addmul_16s_16s_7ns_25_4_1_U2_n_30,
      PCOUT(16) => am_addmul_16s_16s_7ns_25_4_1_U2_n_31,
      PCOUT(15) => am_addmul_16s_16s_7ns_25_4_1_U2_n_32,
      PCOUT(14) => am_addmul_16s_16s_7ns_25_4_1_U2_n_33,
      PCOUT(13) => am_addmul_16s_16s_7ns_25_4_1_U2_n_34,
      PCOUT(12) => am_addmul_16s_16s_7ns_25_4_1_U2_n_35,
      PCOUT(11) => am_addmul_16s_16s_7ns_25_4_1_U2_n_36,
      PCOUT(10) => am_addmul_16s_16s_7ns_25_4_1_U2_n_37,
      PCOUT(9) => am_addmul_16s_16s_7ns_25_4_1_U2_n_38,
      PCOUT(8) => am_addmul_16s_16s_7ns_25_4_1_U2_n_39,
      PCOUT(7) => am_addmul_16s_16s_7ns_25_4_1_U2_n_40,
      PCOUT(6) => am_addmul_16s_16s_7ns_25_4_1_U2_n_41,
      PCOUT(5) => am_addmul_16s_16s_7ns_25_4_1_U2_n_42,
      PCOUT(4) => am_addmul_16s_16s_7ns_25_4_1_U2_n_43,
      PCOUT(3) => am_addmul_16s_16s_7ns_25_4_1_U2_n_44,
      PCOUT(2) => am_addmul_16s_16s_7ns_25_4_1_U2_n_45,
      PCOUT(1) => am_addmul_16s_16s_7ns_25_4_1_U2_n_46,
      PCOUT(0) => am_addmul_16s_16s_7ns_25_4_1_U2_n_47,
      Q(15 downto 0) => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13(15 downto 0),
      \add_ln34_4_reg_590_reg[24]\(20 downto 0) => add_ln34_3_reg_565_pp0_iter3_reg_reg(20 downto 0),
      ap_clk => ap_clk,
      ap_enable_reg_pp0_iter0 => ap_enable_reg_pp0_iter0,
      p_reg_reg(15 downto 0) => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(15 downto 0)
    );
ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3: entity work.design_1_fir_filter_0_1_fir_filter_ama_addmuladd_17s_17s_8ns_25s_26_4_1
     port map (
      D(25) => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_0,
      D(24) => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_1,
      D(23) => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_2,
      D(22) => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_3,
      D(21) => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_4,
      D(20) => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_5,
      D(19) => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_6,
      D(18) => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_7,
      D(17) => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_8,
      D(16) => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_9,
      D(15) => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_10,
      D(14) => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_11,
      D(13) => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_12,
      D(12) => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_13,
      D(11) => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_14,
      D(10) => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_15,
      D(9) => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_16,
      D(8) => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_17,
      D(7) => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_18,
      D(6) => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_19,
      D(5) => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_20,
      D(4) => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_21,
      D(3) => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_22,
      D(2) => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_23,
      D(1) => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_24,
      D(0) => ama_addmuladd_17s_17s_8ns_25s_26_4_1_U3_n_25,
      P(24) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_0,
      P(23) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_1,
      P(22) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_2,
      P(21) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_3,
      P(20) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_4,
      P(19) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_5,
      P(18) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_6,
      P(17) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_7,
      P(16) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_8,
      P(15) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_9,
      P(14) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_10,
      P(13) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_11,
      P(12) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_12,
      P(11) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_13,
      P(10) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_14,
      P(9) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_15,
      P(8) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_16,
      P(7) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_17,
      P(6) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_18,
      P(5) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_19,
      P(4) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_20,
      P(3) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_21,
      P(2) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_22,
      P(1) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_23,
      P(0) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U1_n_24,
      Q(15 downto 0) => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3(15 downto 0),
      ap_clk => ap_clk,
      p_reg_reg(15 downto 0) => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg(15 downto 0),
      p_reg_reg_0(15 downto 0) => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12(15 downto 0),
      p_reg_reg_1(15 downto 0) => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9(15 downto 0)
    );
ap_enable_reg_pp0_iter1_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => ap_enable_reg_pp0_iter0,
      Q => ap_enable_reg_pp0_iter1,
      R => ap_rst_n_inv
    );
ap_enable_reg_pp0_iter2_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => ap_enable_reg_pp0_iter1,
      Q => ap_enable_reg_pp0_iter2,
      R => ap_rst_n_inv
    );
ap_enable_reg_pp0_iter3_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => ap_enable_reg_pp0_iter2,
      Q => ap_enable_reg_pp0_iter3,
      R => ap_rst_n_inv
    );
ap_enable_reg_pp0_iter4_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => ap_enable_reg_pp0_iter3,
      Q => ap_enable_reg_pp0_iter4,
      R => ap_rst_n_inv
    );
ap_enable_reg_pp0_iter5_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => ap_enable_reg_pp0_iter4,
      Q => ap_enable_reg_pp0_iter5,
      R => ap_rst_n_inv
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9(0),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0(0),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9(10),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0(10),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9(11),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0(11),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9(12),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0(12),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9(13),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0(13),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9(14),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0(14),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9(15),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0(15),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9(1),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0(1),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9(2),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0(2),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9(3),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0(3),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9(4),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0(4),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9(5),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0(5),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9(6),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0(6),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9(7),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0(7),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9(8),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0(8),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9(9),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0(9),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13(0),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(0),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13(10),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(10),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13(11),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(11),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13(12),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(12),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13(13),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(13),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13(14),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(14),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13(15),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(15),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13(1),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(1),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13(2),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(2),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13(3),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(3),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13(4),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(4),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13(5),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(5),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13(6),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(6),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13(7),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(7),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13(8),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(8),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13(9),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(9),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(0),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(0),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(10),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(10),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(11),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(11),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(12),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(12),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(13),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(13),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(14),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(14),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(15),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(15),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(1),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(1),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(2),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(2),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(3),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(3),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(4),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(4),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(5),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(5),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(6),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(6),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(7),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(7),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(8),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(8),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(9),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(9),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3(0),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12(0),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3(10),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12(10),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3(11),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12(11),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3(12),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12(12),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3(13),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12(13),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3(14),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12(14),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3(15),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12(15),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3(1),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12(1),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3(2),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12(2),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3(3),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12(3),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3(4),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12(4),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3(5),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12(5),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3(6),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12(6),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3(7),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12(7),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3(8),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12(8),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3(9),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12(9),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4(0),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13(0),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4(10),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13(10),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4(11),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13(11),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4(12),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13(12),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4(13),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13(13),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4(14),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13(14),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4(15),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13(15),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4(1),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13(1),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4(2),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13(2),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4(3),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13(3),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4(4),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13(4),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4(5),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13(5),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4(6),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13(6),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4(7),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13(7),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4(8),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13(8),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4(9),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_13(9),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(0),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(0),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(10),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(10),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(11),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(11),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(12),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(12),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(13),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(13),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(14),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(14),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(15),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(15),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(1),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(1),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(2),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(2),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(3),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(3),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(4),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(4),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(5),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(5),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(6),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(6),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(7),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(7),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(8),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(8),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(9),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(9),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg(0),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3(0),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg(10),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3(10),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg(11),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3(11),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg(12),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3(12),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg(13),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3(13),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg(14),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3(14),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg(15),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3(15),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg(1),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3(1),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg(2),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3(2),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg(3),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3(3),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg(4),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3(4),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg(5),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3(5),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg(6),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3(6),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg(7),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3(7),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg(8),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3(8),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg(9),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_3(9),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0(0),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4(0),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0(10),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4(10),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0(11),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4(11),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0(12),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4(12),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0(13),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4(13),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0(14),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4(14),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0(15),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4(15),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0(1),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4(1),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0(2),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4(2),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0(3),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4(3),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0(4),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4(4),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0(5),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4(5),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0(6),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4(6),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0(7),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4(7),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0(8),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4(8),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_0(9),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_4(9),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(0),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5(0),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(10),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5(10),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(11),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5(11),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(12),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5(12),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(13),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5(13),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(14),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5(14),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(15),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5(15),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(1),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5(1),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(2),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5(2),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(3),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5(3),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(4),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5(4),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(5),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5(5),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(6),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5(6),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(7),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5(7),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(8),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5(8),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(9),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_5(9),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => x(0),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(0),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => x(10),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(10),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => x(11),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(11),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => x(12),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(12),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => x(13),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(13),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => x(14),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(14),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => x(15),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(15),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => x(1),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(1),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => x(2),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(2),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => x(3),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(3),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => x(4),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(4),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => x(5),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(5),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => x(6),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(6),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => x(7),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(7),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => x(8),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(8),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => x(9),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(9),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[0]_srl3\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '0',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => ap_enable_reg_pp0_iter0,
      CLK => ap_clk,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(0),
      Q => \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[0]_srl3_n_0\
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[10]_srl3\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '0',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => ap_enable_reg_pp0_iter0,
      CLK => ap_clk,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(10),
      Q => \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[10]_srl3_n_0\
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[11]_srl3\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '0',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => ap_enable_reg_pp0_iter0,
      CLK => ap_clk,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(11),
      Q => \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[11]_srl3_n_0\
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[12]_srl3\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '0',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => ap_enable_reg_pp0_iter0,
      CLK => ap_clk,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(12),
      Q => \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[12]_srl3_n_0\
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[13]_srl3\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '0',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => ap_enable_reg_pp0_iter0,
      CLK => ap_clk,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(13),
      Q => \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[13]_srl3_n_0\
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[14]_srl3\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '0',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => ap_enable_reg_pp0_iter0,
      CLK => ap_clk,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(14),
      Q => \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[14]_srl3_n_0\
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[15]_srl3\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '0',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => ap_enable_reg_pp0_iter0,
      CLK => ap_clk,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(15),
      Q => \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[15]_srl3_n_0\
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[1]_srl3\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '0',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => ap_enable_reg_pp0_iter0,
      CLK => ap_clk,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(1),
      Q => \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[1]_srl3_n_0\
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[2]_srl3\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '0',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => ap_enable_reg_pp0_iter0,
      CLK => ap_clk,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(2),
      Q => \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[2]_srl3_n_0\
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[3]_srl3\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '0',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => ap_enable_reg_pp0_iter0,
      CLK => ap_clk,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(3),
      Q => \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[3]_srl3_n_0\
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[4]_srl3\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '0',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => ap_enable_reg_pp0_iter0,
      CLK => ap_clk,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(4),
      Q => \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[4]_srl3_n_0\
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[5]_srl3\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '0',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => ap_enable_reg_pp0_iter0,
      CLK => ap_clk,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(5),
      Q => \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[5]_srl3_n_0\
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[6]_srl3\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '0',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => ap_enable_reg_pp0_iter0,
      CLK => ap_clk,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(6),
      Q => \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[6]_srl3_n_0\
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[7]_srl3\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '0',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => ap_enable_reg_pp0_iter0,
      CLK => ap_clk,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(7),
      Q => \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[7]_srl3_n_0\
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[8]_srl3\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '0',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => ap_enable_reg_pp0_iter0,
      CLK => ap_clk,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(8),
      Q => \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[8]_srl3_n_0\
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[9]_srl3\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"0000"
    )
        port map (
      A0 => '0',
      A1 => '1',
      A2 => '0',
      A3 => '0',
      CE => ap_enable_reg_pp0_iter0,
      CLK => ap_clk,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(9),
      Q => \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[9]_srl3_n_0\
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12(0),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9(0),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12(10),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9(10),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12(11),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9(11),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12(12),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9(12),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12(13),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9(13),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12(14),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9(14),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12(15),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9(15),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12(1),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9(1),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12(2),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9(2),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12(3),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9(3),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12(4),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9(4),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12(5),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9(5),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12(6),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9(6),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12(7),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9(7),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12(8),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9(8),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_12(9),
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_9(9),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[0]_srl3_n_0\,
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg(0),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[10]_srl3_n_0\,
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg(10),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[11]_srl3_n_0\,
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg(11),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[12]_srl3_n_0\,
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg(12),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[13]_srl3_n_0\,
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg(13),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[14]_srl3_n_0\,
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg(14),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[15]_srl3_n_0\,
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg(15),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[1]_srl3_n_0\,
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg(1),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[2]_srl3_n_0\,
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg(2),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[3]_srl3_n_0\,
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg(3),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[4]_srl3_n_0\,
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg(4),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[5]_srl3_n_0\,
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg(5),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[6]_srl3_n_0\,
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg(6),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[7]_srl3_n_0\,
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg(7),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[8]_srl3_n_0\,
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg(8),
      R => '0'
    );
\fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_enable_reg_pp0_iter0,
      D => \fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_8_reg[9]_srl3_n_0\,
      Q => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg(9),
      R => '0'
    );
\tmp10_reg_547[11]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(11),
      I1 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(11),
      O => \tmp10_reg_547[11]_i_2_n_0\
    );
\tmp10_reg_547[11]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(10),
      I1 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(10),
      O => \tmp10_reg_547[11]_i_3_n_0\
    );
\tmp10_reg_547[11]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(9),
      I1 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(9),
      O => \tmp10_reg_547[11]_i_4_n_0\
    );
\tmp10_reg_547[11]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(8),
      I1 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(8),
      O => \tmp10_reg_547[11]_i_5_n_0\
    );
\tmp10_reg_547[15]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(15),
      O => \tmp10_reg_547[15]_i_2_n_0\
    );
\tmp10_reg_547[15]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(15),
      I1 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(15),
      O => \tmp10_reg_547[15]_i_3_n_0\
    );
\tmp10_reg_547[15]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(14),
      I1 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(14),
      O => \tmp10_reg_547[15]_i_4_n_0\
    );
\tmp10_reg_547[15]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(13),
      I1 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(13),
      O => \tmp10_reg_547[15]_i_5_n_0\
    );
\tmp10_reg_547[15]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(12),
      I1 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(12),
      O => \tmp10_reg_547[15]_i_6_n_0\
    );
\tmp10_reg_547[3]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(3),
      I1 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(3),
      O => \tmp10_reg_547[3]_i_2_n_0\
    );
\tmp10_reg_547[3]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(2),
      I1 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(2),
      O => \tmp10_reg_547[3]_i_3_n_0\
    );
\tmp10_reg_547[3]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(1),
      I1 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(1),
      O => \tmp10_reg_547[3]_i_4_n_0\
    );
\tmp10_reg_547[3]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(0),
      I1 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(0),
      O => \tmp10_reg_547[3]_i_5_n_0\
    );
\tmp10_reg_547[7]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(7),
      I1 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(7),
      O => \tmp10_reg_547[7]_i_2_n_0\
    );
\tmp10_reg_547[7]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(6),
      I1 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(6),
      O => \tmp10_reg_547[7]_i_3_n_0\
    );
\tmp10_reg_547[7]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(5),
      I1 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(5),
      O => \tmp10_reg_547[7]_i_4_n_0\
    );
\tmp10_reg_547[7]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(4),
      I1 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_10(4),
      O => \tmp10_reg_547[7]_i_5_n_0\
    );
\tmp10_reg_547_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp10_fu_333_p2(0),
      Q => \tmp10_reg_547_reg_n_0_[0]\,
      R => '0'
    );
\tmp10_reg_547_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp10_fu_333_p2(10),
      Q => \tmp10_reg_547_reg_n_0_[10]\,
      R => '0'
    );
\tmp10_reg_547_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp10_fu_333_p2(11),
      Q => \tmp10_reg_547_reg_n_0_[11]\,
      R => '0'
    );
\tmp10_reg_547_reg[11]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \tmp10_reg_547_reg[7]_i_1_n_0\,
      CO(3) => \tmp10_reg_547_reg[11]_i_1_n_0\,
      CO(2) => \tmp10_reg_547_reg[11]_i_1_n_1\,
      CO(1) => \tmp10_reg_547_reg[11]_i_1_n_2\,
      CO(0) => \tmp10_reg_547_reg[11]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(11 downto 8),
      O(3 downto 0) => tmp10_fu_333_p2(11 downto 8),
      S(3) => \tmp10_reg_547[11]_i_2_n_0\,
      S(2) => \tmp10_reg_547[11]_i_3_n_0\,
      S(1) => \tmp10_reg_547[11]_i_4_n_0\,
      S(0) => \tmp10_reg_547[11]_i_5_n_0\
    );
\tmp10_reg_547_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp10_fu_333_p2(12),
      Q => \tmp10_reg_547_reg_n_0_[12]\,
      R => '0'
    );
\tmp10_reg_547_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp10_fu_333_p2(13),
      Q => \tmp10_reg_547_reg_n_0_[13]\,
      R => '0'
    );
\tmp10_reg_547_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp10_fu_333_p2(14),
      Q => \tmp10_reg_547_reg_n_0_[14]\,
      R => '0'
    );
\tmp10_reg_547_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp10_fu_333_p2(15),
      Q => \tmp10_reg_547_reg_n_0_[15]\,
      R => '0'
    );
\tmp10_reg_547_reg[15]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \tmp10_reg_547_reg[11]_i_1_n_0\,
      CO(3) => \tmp10_reg_547_reg[15]_i_1_n_0\,
      CO(2) => \tmp10_reg_547_reg[15]_i_1_n_1\,
      CO(1) => \tmp10_reg_547_reg[15]_i_1_n_2\,
      CO(0) => \tmp10_reg_547_reg[15]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => \tmp10_reg_547[15]_i_2_n_0\,
      DI(2 downto 0) => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(14 downto 12),
      O(3 downto 0) => tmp10_fu_333_p2(15 downto 12),
      S(3) => \tmp10_reg_547[15]_i_3_n_0\,
      S(2) => \tmp10_reg_547[15]_i_4_n_0\,
      S(1) => \tmp10_reg_547[15]_i_5_n_0\,
      S(0) => \tmp10_reg_547[15]_i_6_n_0\
    );
\tmp10_reg_547_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp10_fu_333_p2(16),
      Q => p_shl26_fu_381_p10,
      R => '0'
    );
\tmp10_reg_547_reg[16]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \tmp10_reg_547_reg[15]_i_1_n_0\,
      CO(3 downto 0) => \NLW_tmp10_reg_547_reg[16]_i_1_CO_UNCONNECTED\(3 downto 0),
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 1) => \NLW_tmp10_reg_547_reg[16]_i_1_O_UNCONNECTED\(3 downto 1),
      O(0) => tmp10_fu_333_p2(16),
      S(3 downto 0) => B"0001"
    );
\tmp10_reg_547_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp10_fu_333_p2(1),
      Q => \tmp10_reg_547_reg_n_0_[1]\,
      R => '0'
    );
\tmp10_reg_547_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp10_fu_333_p2(2),
      Q => \tmp10_reg_547_reg_n_0_[2]\,
      R => '0'
    );
\tmp10_reg_547_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp10_fu_333_p2(3),
      Q => \tmp10_reg_547_reg_n_0_[3]\,
      R => '0'
    );
\tmp10_reg_547_reg[3]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \tmp10_reg_547_reg[3]_i_1_n_0\,
      CO(2) => \tmp10_reg_547_reg[3]_i_1_n_1\,
      CO(1) => \tmp10_reg_547_reg[3]_i_1_n_2\,
      CO(0) => \tmp10_reg_547_reg[3]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(3 downto 0),
      O(3 downto 0) => tmp10_fu_333_p2(3 downto 0),
      S(3) => \tmp10_reg_547[3]_i_2_n_0\,
      S(2) => \tmp10_reg_547[3]_i_3_n_0\,
      S(1) => \tmp10_reg_547[3]_i_4_n_0\,
      S(0) => \tmp10_reg_547[3]_i_5_n_0\
    );
\tmp10_reg_547_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp10_fu_333_p2(4),
      Q => \tmp10_reg_547_reg_n_0_[4]\,
      R => '0'
    );
\tmp10_reg_547_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp10_fu_333_p2(5),
      Q => \tmp10_reg_547_reg_n_0_[5]\,
      R => '0'
    );
\tmp10_reg_547_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp10_fu_333_p2(6),
      Q => \tmp10_reg_547_reg_n_0_[6]\,
      R => '0'
    );
\tmp10_reg_547_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp10_fu_333_p2(7),
      Q => \tmp10_reg_547_reg_n_0_[7]\,
      R => '0'
    );
\tmp10_reg_547_reg[7]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \tmp10_reg_547_reg[3]_i_1_n_0\,
      CO(3) => \tmp10_reg_547_reg[7]_i_1_n_0\,
      CO(2) => \tmp10_reg_547_reg[7]_i_1_n_1\,
      CO(1) => \tmp10_reg_547_reg[7]_i_1_n_2\,
      CO(0) => \tmp10_reg_547_reg[7]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_11(7 downto 4),
      O(3 downto 0) => tmp10_fu_333_p2(7 downto 4),
      S(3) => \tmp10_reg_547[7]_i_2_n_0\,
      S(2) => \tmp10_reg_547[7]_i_3_n_0\,
      S(1) => \tmp10_reg_547[7]_i_4_n_0\,
      S(0) => \tmp10_reg_547[7]_i_5_n_0\
    );
\tmp10_reg_547_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp10_fu_333_p2(8),
      Q => \tmp10_reg_547_reg_n_0_[8]\,
      R => '0'
    );
\tmp10_reg_547_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp10_fu_333_p2(9),
      Q => \tmp10_reg_547_reg_n_0_[9]\,
      R => '0'
    );
\tmp12_reg_553[11]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(11),
      I1 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(11),
      O => \tmp12_reg_553[11]_i_2_n_0\
    );
\tmp12_reg_553[11]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(10),
      I1 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(10),
      O => \tmp12_reg_553[11]_i_3_n_0\
    );
\tmp12_reg_553[11]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(9),
      I1 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(9),
      O => \tmp12_reg_553[11]_i_4_n_0\
    );
\tmp12_reg_553[11]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(8),
      I1 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(8),
      O => \tmp12_reg_553[11]_i_5_n_0\
    );
\tmp12_reg_553[15]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(15),
      O => \tmp12_reg_553[15]_i_2_n_0\
    );
\tmp12_reg_553[15]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(15),
      I1 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(15),
      O => \tmp12_reg_553[15]_i_3_n_0\
    );
\tmp12_reg_553[15]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(14),
      I1 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(14),
      O => \tmp12_reg_553[15]_i_4_n_0\
    );
\tmp12_reg_553[15]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(13),
      I1 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(13),
      O => \tmp12_reg_553[15]_i_5_n_0\
    );
\tmp12_reg_553[15]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(12),
      I1 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(12),
      O => \tmp12_reg_553[15]_i_6_n_0\
    );
\tmp12_reg_553[3]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(3),
      I1 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(3),
      O => \tmp12_reg_553[3]_i_2_n_0\
    );
\tmp12_reg_553[3]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(2),
      I1 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(2),
      O => \tmp12_reg_553[3]_i_3_n_0\
    );
\tmp12_reg_553[3]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(1),
      I1 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(1),
      O => \tmp12_reg_553[3]_i_4_n_0\
    );
\tmp12_reg_553[3]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(0),
      I1 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(0),
      O => \tmp12_reg_553[3]_i_5_n_0\
    );
\tmp12_reg_553[7]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(7),
      I1 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(7),
      O => \tmp12_reg_553[7]_i_2_n_0\
    );
\tmp12_reg_553[7]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(6),
      I1 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(6),
      O => \tmp12_reg_553[7]_i_3_n_0\
    );
\tmp12_reg_553[7]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(5),
      I1 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(5),
      O => \tmp12_reg_553[7]_i_4_n_0\
    );
\tmp12_reg_553[7]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(4),
      I1 => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_1(4),
      O => \tmp12_reg_553[7]_i_5_n_0\
    );
\tmp12_reg_553_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp12_fu_339_p2(0),
      Q => \tmp12_reg_553_reg_n_0_[0]\,
      R => '0'
    );
\tmp12_reg_553_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp12_fu_339_p2(10),
      Q => \tmp12_reg_553_reg_n_0_[10]\,
      R => '0'
    );
\tmp12_reg_553_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp12_fu_339_p2(11),
      Q => \tmp12_reg_553_reg_n_0_[11]\,
      R => '0'
    );
\tmp12_reg_553_reg[11]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \tmp12_reg_553_reg[7]_i_1_n_0\,
      CO(3) => \tmp12_reg_553_reg[11]_i_1_n_0\,
      CO(2) => \tmp12_reg_553_reg[11]_i_1_n_1\,
      CO(1) => \tmp12_reg_553_reg[11]_i_1_n_2\,
      CO(0) => \tmp12_reg_553_reg[11]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(11 downto 8),
      O(3 downto 0) => tmp12_fu_339_p2(11 downto 8),
      S(3) => \tmp12_reg_553[11]_i_2_n_0\,
      S(2) => \tmp12_reg_553[11]_i_3_n_0\,
      S(1) => \tmp12_reg_553[11]_i_4_n_0\,
      S(0) => \tmp12_reg_553[11]_i_5_n_0\
    );
\tmp12_reg_553_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp12_fu_339_p2(12),
      Q => \tmp12_reg_553_reg_n_0_[12]\,
      R => '0'
    );
\tmp12_reg_553_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp12_fu_339_p2(13),
      Q => \tmp12_reg_553_reg_n_0_[13]\,
      R => '0'
    );
\tmp12_reg_553_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp12_fu_339_p2(14),
      Q => \tmp12_reg_553_reg_n_0_[14]\,
      R => '0'
    );
\tmp12_reg_553_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp12_fu_339_p2(15),
      Q => \tmp12_reg_553_reg_n_0_[15]\,
      R => '0'
    );
\tmp12_reg_553_reg[15]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \tmp12_reg_553_reg[11]_i_1_n_0\,
      CO(3) => \tmp12_reg_553_reg[15]_i_1_n_0\,
      CO(2) => \tmp12_reg_553_reg[15]_i_1_n_1\,
      CO(1) => \tmp12_reg_553_reg[15]_i_1_n_2\,
      CO(0) => \tmp12_reg_553_reg[15]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => \tmp12_reg_553[15]_i_2_n_0\,
      DI(2 downto 0) => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(14 downto 12),
      O(3 downto 0) => tmp12_fu_339_p2(15 downto 12),
      S(3) => \tmp12_reg_553[15]_i_3_n_0\,
      S(2) => \tmp12_reg_553[15]_i_4_n_0\,
      S(1) => \tmp12_reg_553[15]_i_5_n_0\,
      S(0) => \tmp12_reg_553[15]_i_6_n_0\
    );
\tmp12_reg_553_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp12_fu_339_p2(16),
      Q => p_shl23_fu_398_p10,
      R => '0'
    );
\tmp12_reg_553_reg[16]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \tmp12_reg_553_reg[15]_i_1_n_0\,
      CO(3 downto 0) => \NLW_tmp12_reg_553_reg[16]_i_1_CO_UNCONNECTED\(3 downto 0),
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 1) => \NLW_tmp12_reg_553_reg[16]_i_1_O_UNCONNECTED\(3 downto 1),
      O(0) => tmp12_fu_339_p2(16),
      S(3 downto 0) => B"0001"
    );
\tmp12_reg_553_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp12_fu_339_p2(1),
      Q => \tmp12_reg_553_reg_n_0_[1]\,
      R => '0'
    );
\tmp12_reg_553_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp12_fu_339_p2(2),
      Q => \tmp12_reg_553_reg_n_0_[2]\,
      R => '0'
    );
\tmp12_reg_553_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp12_fu_339_p2(3),
      Q => \tmp12_reg_553_reg_n_0_[3]\,
      R => '0'
    );
\tmp12_reg_553_reg[3]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \tmp12_reg_553_reg[3]_i_1_n_0\,
      CO(2) => \tmp12_reg_553_reg[3]_i_1_n_1\,
      CO(1) => \tmp12_reg_553_reg[3]_i_1_n_2\,
      CO(0) => \tmp12_reg_553_reg[3]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(3 downto 0),
      O(3 downto 0) => tmp12_fu_339_p2(3 downto 0),
      S(3) => \tmp12_reg_553[3]_i_2_n_0\,
      S(2) => \tmp12_reg_553[3]_i_3_n_0\,
      S(1) => \tmp12_reg_553[3]_i_4_n_0\,
      S(0) => \tmp12_reg_553[3]_i_5_n_0\
    );
\tmp12_reg_553_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp12_fu_339_p2(4),
      Q => \tmp12_reg_553_reg_n_0_[4]\,
      R => '0'
    );
\tmp12_reg_553_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp12_fu_339_p2(5),
      Q => \tmp12_reg_553_reg_n_0_[5]\,
      R => '0'
    );
\tmp12_reg_553_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp12_fu_339_p2(6),
      Q => \tmp12_reg_553_reg_n_0_[6]\,
      R => '0'
    );
\tmp12_reg_553_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp12_fu_339_p2(7),
      Q => \tmp12_reg_553_reg_n_0_[7]\,
      R => '0'
    );
\tmp12_reg_553_reg[7]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \tmp12_reg_553_reg[3]_i_1_n_0\,
      CO(3) => \tmp12_reg_553_reg[7]_i_1_n_0\,
      CO(2) => \tmp12_reg_553_reg[7]_i_1_n_1\,
      CO(1) => \tmp12_reg_553_reg[7]_i_1_n_2\,
      CO(0) => \tmp12_reg_553_reg[7]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => fir_filter_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_ap_fixed_16_6_ap_q_mode_5_ap_o_mode_3_0_shift_reg_7(7 downto 4),
      O(3 downto 0) => tmp12_fu_339_p2(7 downto 4),
      S(3) => \tmp12_reg_553[7]_i_2_n_0\,
      S(2) => \tmp12_reg_553[7]_i_3_n_0\,
      S(1) => \tmp12_reg_553[7]_i_4_n_0\,
      S(0) => \tmp12_reg_553[7]_i_5_n_0\
    );
\tmp12_reg_553_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp12_fu_339_p2(8),
      Q => \tmp12_reg_553_reg_n_0_[8]\,
      R => '0'
    );
\tmp12_reg_553_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp12_fu_339_p2(9),
      Q => \tmp12_reg_553_reg_n_0_[9]\,
      R => '0'
    );
\tmp14_reg_559_pp0_iter1_reg_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp14_reg_559(0),
      Q => p_shl_fu_432_p1(3),
      R => '0'
    );
\tmp14_reg_559_pp0_iter1_reg_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp14_reg_559(10),
      Q => p_shl_fu_432_p1(13),
      R => '0'
    );
\tmp14_reg_559_pp0_iter1_reg_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp14_reg_559(11),
      Q => p_shl_fu_432_p1(14),
      R => '0'
    );
\tmp14_reg_559_pp0_iter1_reg_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp14_reg_559(12),
      Q => p_shl_fu_432_p1(15),
      R => '0'
    );
\tmp14_reg_559_pp0_iter1_reg_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp14_reg_559(13),
      Q => p_shl_fu_432_p1(16),
      R => '0'
    );
\tmp14_reg_559_pp0_iter1_reg_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp14_reg_559(14),
      Q => p_shl_fu_432_p1(17),
      R => '0'
    );
\tmp14_reg_559_pp0_iter1_reg_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp14_reg_559(15),
      Q => p_shl_fu_432_p1(18),
      R => '0'
    );
\tmp14_reg_559_pp0_iter1_reg_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp14_reg_559(16),
      Q => p_shl_fu_432_p1(19),
      R => '0'
    );
\tmp14_reg_559_pp0_iter1_reg_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp14_reg_559(1),
      Q => p_shl_fu_432_p1(4),
      R => '0'
    );
\tmp14_reg_559_pp0_iter1_reg_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp14_reg_559(2),
      Q => p_shl_fu_432_p1(5),
      R => '0'
    );
\tmp14_reg_559_pp0_iter1_reg_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp14_reg_559(3),
      Q => p_shl_fu_432_p1(6),
      R => '0'
    );
\tmp14_reg_559_pp0_iter1_reg_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp14_reg_559(4),
      Q => p_shl_fu_432_p1(7),
      R => '0'
    );
\tmp14_reg_559_pp0_iter1_reg_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp14_reg_559(5),
      Q => p_shl_fu_432_p1(8),
      R => '0'
    );
\tmp14_reg_559_pp0_iter1_reg_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp14_reg_559(6),
      Q => p_shl_fu_432_p1(9),
      R => '0'
    );
\tmp14_reg_559_pp0_iter1_reg_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp14_reg_559(7),
      Q => p_shl_fu_432_p1(10),
      R => '0'
    );
\tmp14_reg_559_pp0_iter1_reg_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp14_reg_559(8),
      Q => p_shl_fu_432_p1(11),
      R => '0'
    );
\tmp14_reg_559_pp0_iter1_reg_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp14_reg_559(9),
      Q => p_shl_fu_432_p1(12),
      R => '0'
    );
\tmp14_reg_559_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp14_fu_345_p2(0),
      Q => tmp14_reg_559(0),
      R => '0'
    );
\tmp14_reg_559_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp14_fu_345_p2(10),
      Q => tmp14_reg_559(10),
      R => '0'
    );
\tmp14_reg_559_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp14_fu_345_p2(11),
      Q => tmp14_reg_559(11),
      R => '0'
    );
\tmp14_reg_559_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp14_fu_345_p2(12),
      Q => tmp14_reg_559(12),
      R => '0'
    );
\tmp14_reg_559_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp14_fu_345_p2(13),
      Q => tmp14_reg_559(13),
      R => '0'
    );
\tmp14_reg_559_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp14_fu_345_p2(14),
      Q => tmp14_reg_559(14),
      R => '0'
    );
\tmp14_reg_559_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp14_fu_345_p2(15),
      Q => tmp14_reg_559(15),
      R => '0'
    );
\tmp14_reg_559_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp14_fu_345_p2(16),
      Q => tmp14_reg_559(16),
      R => '0'
    );
\tmp14_reg_559_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp14_fu_345_p2(1),
      Q => tmp14_reg_559(1),
      R => '0'
    );
\tmp14_reg_559_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp14_fu_345_p2(2),
      Q => tmp14_reg_559(2),
      R => '0'
    );
\tmp14_reg_559_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp14_fu_345_p2(3),
      Q => tmp14_reg_559(3),
      R => '0'
    );
\tmp14_reg_559_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp14_fu_345_p2(4),
      Q => tmp14_reg_559(4),
      R => '0'
    );
\tmp14_reg_559_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp14_fu_345_p2(5),
      Q => tmp14_reg_559(5),
      R => '0'
    );
\tmp14_reg_559_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp14_fu_345_p2(6),
      Q => tmp14_reg_559(6),
      R => '0'
    );
\tmp14_reg_559_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp14_fu_345_p2(7),
      Q => tmp14_reg_559(7),
      R => '0'
    );
\tmp14_reg_559_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp14_fu_345_p2(8),
      Q => tmp14_reg_559(8),
      R => '0'
    );
\tmp14_reg_559_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => tmp14_fu_345_p2(9),
      Q => tmp14_reg_559(9),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_fir_filter_0_1 is
  port (
    s_axi_CTRL_ARADDR : in STD_LOGIC_VECTOR ( 4 downto 0 );
    s_axi_CTRL_ARREADY : out STD_LOGIC;
    s_axi_CTRL_ARVALID : in STD_LOGIC;
    s_axi_CTRL_AWADDR : in STD_LOGIC_VECTOR ( 4 downto 0 );
    s_axi_CTRL_AWREADY : out STD_LOGIC;
    s_axi_CTRL_AWVALID : in STD_LOGIC;
    s_axi_CTRL_BREADY : in STD_LOGIC;
    s_axi_CTRL_BRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_CTRL_BVALID : out STD_LOGIC;
    s_axi_CTRL_RDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_CTRL_RREADY : in STD_LOGIC;
    s_axi_CTRL_RRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_CTRL_RVALID : out STD_LOGIC;
    s_axi_CTRL_WDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_CTRL_WREADY : out STD_LOGIC;
    s_axi_CTRL_WSTRB : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_CTRL_WVALID : in STD_LOGIC;
    ap_clk : in STD_LOGIC;
    ap_rst_n : in STD_LOGIC;
    interrupt : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_1_fir_filter_0_1 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_fir_filter_0_1 : entity is "design_1_fir_filter_0_1,fir_filter,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of design_1_fir_filter_0_1 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of design_1_fir_filter_0_1 : entity is "HLS";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of design_1_fir_filter_0_1 : entity is "fir_filter,Vivado 2024.2";
  attribute hls_module : string;
  attribute hls_module of design_1_fir_filter_0_1 : entity is "yes";
end design_1_fir_filter_0_1;

architecture STRUCTURE of design_1_fir_filter_0_1 is
  signal \<const0>\ : STD_LOGIC;
  signal \^s_axi_ctrl_rdata\ : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_inst_s_axi_CTRL_BRESP_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal NLW_inst_s_axi_CTRL_RDATA_UNCONNECTED : STD_LOGIC_VECTOR ( 31 downto 16 );
  signal NLW_inst_s_axi_CTRL_RRESP_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute C_S_AXI_CTRL_ADDR_WIDTH : integer;
  attribute C_S_AXI_CTRL_ADDR_WIDTH of inst : label is 5;
  attribute C_S_AXI_CTRL_DATA_WIDTH : integer;
  attribute C_S_AXI_CTRL_DATA_WIDTH of inst : label is 32;
  attribute C_S_AXI_CTRL_WSTRB_WIDTH : integer;
  attribute C_S_AXI_CTRL_WSTRB_WIDTH of inst : label is 4;
  attribute C_S_AXI_DATA_WIDTH : integer;
  attribute C_S_AXI_DATA_WIDTH of inst : label is 32;
  attribute C_S_AXI_WSTRB_WIDTH : integer;
  attribute C_S_AXI_WSTRB_WIDTH of inst : label is 4;
  attribute SDX_KERNEL : string;
  attribute SDX_KERNEL of inst : label is "true";
  attribute SDX_KERNEL_SYNTH_INST : string;
  attribute SDX_KERNEL_SYNTH_INST of inst : label is "inst";
  attribute SDX_KERNEL_TYPE : string;
  attribute SDX_KERNEL_TYPE of inst : label is "hls";
  attribute ap_ST_fsm_pp0_stage0 : string;
  attribute ap_ST_fsm_pp0_stage0 of inst : label is "1'b1";
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of ap_clk : signal is "xilinx.com:signal:clock:1.0 ap_clk CLK";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of ap_clk : signal is "slave";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of ap_clk : signal is "XIL_INTERFACENAME ap_clk, ASSOCIATED_BUSIF s_axi_CTRL, ASSOCIATED_RESET ap_rst_n, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_CLK100MHZ, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of ap_rst_n : signal is "xilinx.com:signal:reset:1.0 ap_rst_n RST";
  attribute X_INTERFACE_MODE of ap_rst_n : signal is "slave";
  attribute X_INTERFACE_PARAMETER of ap_rst_n : signal is "XIL_INTERFACENAME ap_rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of interrupt : signal is "xilinx.com:signal:interrupt:1.0 interrupt INTERRUPT";
  attribute X_INTERFACE_MODE of interrupt : signal is "master";
  attribute X_INTERFACE_PARAMETER of interrupt : signal is "XIL_INTERFACENAME interrupt, SENSITIVITY LEVEL_HIGH, PortWidth 1";
  attribute X_INTERFACE_INFO of s_axi_CTRL_ARREADY : signal is "xilinx.com:interface:aximm:1.0 s_axi_CTRL ARREADY";
  attribute X_INTERFACE_INFO of s_axi_CTRL_ARVALID : signal is "xilinx.com:interface:aximm:1.0 s_axi_CTRL ARVALID";
  attribute X_INTERFACE_INFO of s_axi_CTRL_AWREADY : signal is "xilinx.com:interface:aximm:1.0 s_axi_CTRL AWREADY";
  attribute X_INTERFACE_INFO of s_axi_CTRL_AWVALID : signal is "xilinx.com:interface:aximm:1.0 s_axi_CTRL AWVALID";
  attribute X_INTERFACE_INFO of s_axi_CTRL_BREADY : signal is "xilinx.com:interface:aximm:1.0 s_axi_CTRL BREADY";
  attribute X_INTERFACE_INFO of s_axi_CTRL_BVALID : signal is "xilinx.com:interface:aximm:1.0 s_axi_CTRL BVALID";
  attribute X_INTERFACE_INFO of s_axi_CTRL_RREADY : signal is "xilinx.com:interface:aximm:1.0 s_axi_CTRL RREADY";
  attribute X_INTERFACE_INFO of s_axi_CTRL_RVALID : signal is "xilinx.com:interface:aximm:1.0 s_axi_CTRL RVALID";
  attribute X_INTERFACE_INFO of s_axi_CTRL_WREADY : signal is "xilinx.com:interface:aximm:1.0 s_axi_CTRL WREADY";
  attribute X_INTERFACE_INFO of s_axi_CTRL_WVALID : signal is "xilinx.com:interface:aximm:1.0 s_axi_CTRL WVALID";
  attribute X_INTERFACE_INFO of s_axi_CTRL_ARADDR : signal is "xilinx.com:interface:aximm:1.0 s_axi_CTRL ARADDR";
  attribute X_INTERFACE_MODE of s_axi_CTRL_ARADDR : signal is "slave";
  attribute X_INTERFACE_PARAMETER of s_axi_CTRL_ARADDR : signal is "XIL_INTERFACENAME s_axi_CTRL, ADDR_WIDTH 5, DATA_WIDTH 32, PROTOCOL AXI4LITE, READ_WRITE_MODE READ_WRITE, FREQ_HZ 100000000, ID_WIDTH 0, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 0, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN design_1_CLK100MHZ, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axi_CTRL_AWADDR : signal is "xilinx.com:interface:aximm:1.0 s_axi_CTRL AWADDR";
  attribute X_INTERFACE_INFO of s_axi_CTRL_BRESP : signal is "xilinx.com:interface:aximm:1.0 s_axi_CTRL BRESP";
  attribute X_INTERFACE_INFO of s_axi_CTRL_RDATA : signal is "xilinx.com:interface:aximm:1.0 s_axi_CTRL RDATA";
  attribute X_INTERFACE_INFO of s_axi_CTRL_RRESP : signal is "xilinx.com:interface:aximm:1.0 s_axi_CTRL RRESP";
  attribute X_INTERFACE_INFO of s_axi_CTRL_WDATA : signal is "xilinx.com:interface:aximm:1.0 s_axi_CTRL WDATA";
  attribute X_INTERFACE_INFO of s_axi_CTRL_WSTRB : signal is "xilinx.com:interface:aximm:1.0 s_axi_CTRL WSTRB";
begin
  s_axi_CTRL_BRESP(1) <= \<const0>\;
  s_axi_CTRL_BRESP(0) <= \<const0>\;
  s_axi_CTRL_RDATA(31) <= \<const0>\;
  s_axi_CTRL_RDATA(30) <= \<const0>\;
  s_axi_CTRL_RDATA(29) <= \<const0>\;
  s_axi_CTRL_RDATA(28) <= \<const0>\;
  s_axi_CTRL_RDATA(27) <= \<const0>\;
  s_axi_CTRL_RDATA(26) <= \<const0>\;
  s_axi_CTRL_RDATA(25) <= \<const0>\;
  s_axi_CTRL_RDATA(24) <= \<const0>\;
  s_axi_CTRL_RDATA(23) <= \<const0>\;
  s_axi_CTRL_RDATA(22) <= \<const0>\;
  s_axi_CTRL_RDATA(21) <= \<const0>\;
  s_axi_CTRL_RDATA(20) <= \<const0>\;
  s_axi_CTRL_RDATA(19) <= \<const0>\;
  s_axi_CTRL_RDATA(18) <= \<const0>\;
  s_axi_CTRL_RDATA(17) <= \<const0>\;
  s_axi_CTRL_RDATA(16) <= \<const0>\;
  s_axi_CTRL_RDATA(15 downto 0) <= \^s_axi_ctrl_rdata\(15 downto 0);
  s_axi_CTRL_RRESP(1) <= \<const0>\;
  s_axi_CTRL_RRESP(0) <= \<const0>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
inst: entity work.design_1_fir_filter_0_1_fir_filter
     port map (
      ap_clk => ap_clk,
      ap_rst_n => ap_rst_n,
      interrupt => interrupt,
      s_axi_CTRL_ARADDR(4 downto 0) => s_axi_CTRL_ARADDR(4 downto 0),
      s_axi_CTRL_ARREADY => s_axi_CTRL_ARREADY,
      s_axi_CTRL_ARVALID => s_axi_CTRL_ARVALID,
      s_axi_CTRL_AWADDR(4 downto 2) => s_axi_CTRL_AWADDR(4 downto 2),
      s_axi_CTRL_AWADDR(1 downto 0) => B"00",
      s_axi_CTRL_AWREADY => s_axi_CTRL_AWREADY,
      s_axi_CTRL_AWVALID => s_axi_CTRL_AWVALID,
      s_axi_CTRL_BREADY => s_axi_CTRL_BREADY,
      s_axi_CTRL_BRESP(1 downto 0) => NLW_inst_s_axi_CTRL_BRESP_UNCONNECTED(1 downto 0),
      s_axi_CTRL_BVALID => s_axi_CTRL_BVALID,
      s_axi_CTRL_RDATA(31 downto 16) => NLW_inst_s_axi_CTRL_RDATA_UNCONNECTED(31 downto 16),
      s_axi_CTRL_RDATA(15 downto 0) => \^s_axi_ctrl_rdata\(15 downto 0),
      s_axi_CTRL_RREADY => s_axi_CTRL_RREADY,
      s_axi_CTRL_RRESP(1 downto 0) => NLW_inst_s_axi_CTRL_RRESP_UNCONNECTED(1 downto 0),
      s_axi_CTRL_RVALID => s_axi_CTRL_RVALID,
      s_axi_CTRL_WDATA(31 downto 16) => B"0000000000000000",
      s_axi_CTRL_WDATA(15 downto 0) => s_axi_CTRL_WDATA(15 downto 0),
      s_axi_CTRL_WREADY => s_axi_CTRL_WREADY,
      s_axi_CTRL_WSTRB(3 downto 2) => B"00",
      s_axi_CTRL_WSTRB(1 downto 0) => s_axi_CTRL_WSTRB(1 downto 0),
      s_axi_CTRL_WVALID => s_axi_CTRL_WVALID
    );
end STRUCTURE;
