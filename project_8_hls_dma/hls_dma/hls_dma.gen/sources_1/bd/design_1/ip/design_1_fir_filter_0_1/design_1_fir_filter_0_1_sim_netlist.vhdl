-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
-- Date        : Wed May 13 17:20:39 2026
-- Host        : DESKTOP-2F8F5S8 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim -rename_top design_1_fir_filter_0_1 -prefix
--               design_1_fir_filter_0_1_ design_1_fir_filter_0_1_sim_netlist.vhdl
-- Design      : design_1_fir_filter_0_1
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7a35ticsg324-1L
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_fir_filter_0_1_fir_filter_am_addmul_16s_16s_7ns_25_4_1_DSP48_0 is
  port (
    PCOUT : out STD_LOGIC_VECTOR ( 47 downto 0 );
    Q : in STD_LOGIC_VECTOR ( 0 to 0 );
    grp_fu_533_ce : in STD_LOGIC;
    ap_clk : in STD_LOGIC;
    p_reg_reg_0 : in STD_LOGIC_VECTOR ( 5 downto 0 );
    p_reg_reg_1 : in STD_LOGIC_VECTOR ( 5 downto 0 )
  );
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
      A(29) => p_reg_reg_1(5),
      A(28) => p_reg_reg_1(5),
      A(27) => p_reg_reg_1(5),
      A(26) => p_reg_reg_1(5),
      A(25) => p_reg_reg_1(5),
      A(24) => p_reg_reg_1(5),
      A(23) => p_reg_reg_1(5),
      A(22) => p_reg_reg_1(5),
      A(21) => p_reg_reg_1(5),
      A(20) => p_reg_reg_1(5),
      A(19) => p_reg_reg_1(5),
      A(18) => p_reg_reg_1(5),
      A(17) => p_reg_reg_1(5),
      A(16) => p_reg_reg_1(5),
      A(15 downto 10) => p_reg_reg_1(5 downto 0),
      A(9 downto 0) => B"0000000000",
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
      CEA1 => '0',
      CEA2 => Q(0),
      CEAD => grp_fu_533_ce,
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => grp_fu_533_ce,
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => Q(0),
      CEINMODE => '0',
      CEM => grp_fu_533_ce,
      CEP => grp_fu_533_ce,
      CLK => ap_clk,
      D(24) => p_reg_reg_0(5),
      D(23) => p_reg_reg_0(5),
      D(22) => p_reg_reg_0(5),
      D(21) => p_reg_reg_0(5),
      D(20) => p_reg_reg_0(5),
      D(19) => p_reg_reg_0(5),
      D(18) => p_reg_reg_0(5),
      D(17) => p_reg_reg_0(5),
      D(16) => p_reg_reg_0(5),
      D(15 downto 10) => p_reg_reg_0(5 downto 0),
      D(9 downto 0) => B"0000000000",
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
    Q : in STD_LOGIC_VECTOR ( 1 downto 0 );
    ap_clk : in STD_LOGIC;
    p_reg_reg_0 : in STD_LOGIC_VECTOR ( 5 downto 0 );
    p_reg_reg_1 : in STD_LOGIC_VECTOR ( 5 downto 0 );
    \p_reg_reg_i_4__0_0\ : in STD_LOGIC_VECTOR ( 5 downto 0 );
    \p_reg_reg_i_4__0_1\ : in STD_LOGIC_VECTOR ( 5 downto 0 )
  );
end design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_21s_25_4_1_DSP48_0;

architecture STRUCTURE of design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_21s_25_4_1_DSP48_0 is
  signal C : STD_LOGIC_VECTOR ( 20 downto 13 );
  signal \p_reg_reg_i_10__0_n_0\ : STD_LOGIC;
  signal \p_reg_reg_i_11__0_n_0\ : STD_LOGIC;
  signal \p_reg_reg_i_12__0_n_0\ : STD_LOGIC;
  signal \p_reg_reg_i_13__0_n_0\ : STD_LOGIC;
  signal \p_reg_reg_i_14__0_n_0\ : STD_LOGIC;
  signal \p_reg_reg_i_15__0_n_0\ : STD_LOGIC;
  signal \p_reg_reg_i_16__0_n_0\ : STD_LOGIC;
  signal \p_reg_reg_i_17__0_n_0\ : STD_LOGIC;
  signal \p_reg_reg_i_18__0_n_0\ : STD_LOGIC;
  signal \p_reg_reg_i_1__1_n_1\ : STD_LOGIC;
  signal \p_reg_reg_i_1__1_n_2\ : STD_LOGIC;
  signal \p_reg_reg_i_1__1_n_3\ : STD_LOGIC;
  signal \p_reg_reg_i_2__0_n_0\ : STD_LOGIC;
  signal \p_reg_reg_i_2__0_n_1\ : STD_LOGIC;
  signal \p_reg_reg_i_2__0_n_2\ : STD_LOGIC;
  signal \p_reg_reg_i_2__0_n_3\ : STD_LOGIC;
  signal \p_reg_reg_i_3__0_n_0\ : STD_LOGIC;
  signal \p_reg_reg_i_3__0_n_1\ : STD_LOGIC;
  signal \p_reg_reg_i_3__0_n_2\ : STD_LOGIC;
  signal \p_reg_reg_i_3__0_n_3\ : STD_LOGIC;
  signal \p_reg_reg_i_4__0_n_0\ : STD_LOGIC;
  signal \p_reg_reg_i_4__0_n_2\ : STD_LOGIC;
  signal \p_reg_reg_i_4__0_n_3\ : STD_LOGIC;
  signal \p_reg_reg_i_5__0_n_0\ : STD_LOGIC;
  signal \p_reg_reg_i_6__0_n_0\ : STD_LOGIC;
  signal \p_reg_reg_i_7__0_n_0\ : STD_LOGIC;
  signal p_reg_reg_i_8_n_0 : STD_LOGIC;
  signal \p_reg_reg_i_9__0_n_0\ : STD_LOGIC;
  signal tmp14_fu_459_p2 : STD_LOGIC_VECTOR ( 11 downto 10 );
  signal \tmp14_fu_459_p2__0\ : STD_LOGIC_VECTOR ( 15 downto 12 );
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
  signal \NLW_p_reg_reg_i_1__1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_p_reg_reg_i_3__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \NLW_p_reg_reg_i_4__0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 2 to 2 );
  signal \NLW_p_reg_reg_i_4__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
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
      A(29) => p_reg_reg_1(5),
      A(28) => p_reg_reg_1(5),
      A(27) => p_reg_reg_1(5),
      A(26) => p_reg_reg_1(5),
      A(25) => p_reg_reg_1(5),
      A(24) => p_reg_reg_1(5),
      A(23) => p_reg_reg_1(5),
      A(22) => p_reg_reg_1(5),
      A(21) => p_reg_reg_1(5),
      A(20) => p_reg_reg_1(5),
      A(19) => p_reg_reg_1(5),
      A(18) => p_reg_reg_1(5),
      A(17) => p_reg_reg_1(5),
      A(16) => p_reg_reg_1(5),
      A(15 downto 10) => p_reg_reg_1(5 downto 0),
      A(9 downto 0) => B"0000000000",
      ACIN(29 downto 0) => B"000000000000000000000000000000",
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
      C(20 downto 13) => C(20 downto 13),
      C(12 downto 11) => tmp14_fu_459_p2(11 downto 10),
      C(10 downto 0) => B"00000000000",
      CARRYCASCIN => '0',
      CARRYCASCOUT => NLW_p_reg_reg_CARRYCASCOUT_UNCONNECTED,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => NLW_p_reg_reg_CARRYOUT_UNCONNECTED(3 downto 0),
      CEA1 => '0',
      CEA2 => Q(1),
      CEAD => '1',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '1',
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => Q(0),
      CEINMODE => '0',
      CEM => '1',
      CEP => '1',
      CLK => ap_clk,
      D(24) => p_reg_reg_0(5),
      D(23) => p_reg_reg_0(5),
      D(22) => p_reg_reg_0(5),
      D(21) => p_reg_reg_0(5),
      D(20) => p_reg_reg_0(5),
      D(19) => p_reg_reg_0(5),
      D(18) => p_reg_reg_0(5),
      D(17) => p_reg_reg_0(5),
      D(16) => p_reg_reg_0(5),
      D(15 downto 10) => p_reg_reg_0(5 downto 0),
      D(9 downto 0) => B"0000000000",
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
\p_reg_reg_i_10__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => tmp14_fu_459_p2(11),
      I1 => \tmp14_fu_459_p2__0\(13),
      O => \p_reg_reg_i_10__0_n_0\
    );
\p_reg_reg_i_11__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => tmp14_fu_459_p2(10),
      I1 => \tmp14_fu_459_p2__0\(12),
      O => \p_reg_reg_i_11__0_n_0\
    );
\p_reg_reg_i_12__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \p_reg_reg_i_4__0_0\(2),
      I1 => \p_reg_reg_i_4__0_1\(2),
      O => \p_reg_reg_i_12__0_n_0\
    );
\p_reg_reg_i_13__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \p_reg_reg_i_4__0_0\(1),
      I1 => \p_reg_reg_i_4__0_1\(1),
      O => \p_reg_reg_i_13__0_n_0\
    );
\p_reg_reg_i_14__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \p_reg_reg_i_4__0_0\(0),
      I1 => \p_reg_reg_i_4__0_1\(0),
      O => \p_reg_reg_i_14__0_n_0\
    );
\p_reg_reg_i_15__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \p_reg_reg_i_4__0_0\(5),
      O => \p_reg_reg_i_15__0_n_0\
    );
\p_reg_reg_i_16__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \p_reg_reg_i_4__0_0\(5),
      I1 => \p_reg_reg_i_4__0_1\(5),
      O => \p_reg_reg_i_16__0_n_0\
    );
\p_reg_reg_i_17__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \p_reg_reg_i_4__0_0\(4),
      I1 => \p_reg_reg_i_4__0_1\(4),
      O => \p_reg_reg_i_17__0_n_0\
    );
\p_reg_reg_i_18__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \p_reg_reg_i_4__0_0\(3),
      I1 => \p_reg_reg_i_4__0_1\(3),
      O => \p_reg_reg_i_18__0_n_0\
    );
\p_reg_reg_i_1__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_reg_reg_i_2__0_n_0\,
      CO(3) => \NLW_p_reg_reg_i_1__1_CO_UNCONNECTED\(3),
      CO(2) => \p_reg_reg_i_1__1_n_1\,
      CO(1) => \p_reg_reg_i_1__1_n_2\,
      CO(0) => \p_reg_reg_i_1__1_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2) => \tmp14_fu_459_p2__0\(15),
      DI(1) => \p_reg_reg_i_4__0_n_0\,
      DI(0) => \tmp14_fu_459_p2__0\(14),
      O(3 downto 0) => C(20 downto 17),
      S(3) => '1',
      S(2) => \p_reg_reg_i_5__0_n_0\,
      S(1) => \p_reg_reg_i_6__0_n_0\,
      S(0) => \p_reg_reg_i_7__0_n_0\
    );
\p_reg_reg_i_2__0\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \p_reg_reg_i_2__0_n_0\,
      CO(2) => \p_reg_reg_i_2__0_n_1\,
      CO(1) => \p_reg_reg_i_2__0_n_2\,
      CO(0) => \p_reg_reg_i_2__0_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => \tmp14_fu_459_p2__0\(13 downto 12),
      DI(1 downto 0) => tmp14_fu_459_p2(11 downto 10),
      O(3 downto 0) => C(16 downto 13),
      S(3) => p_reg_reg_i_8_n_0,
      S(2) => \p_reg_reg_i_9__0_n_0\,
      S(1) => \p_reg_reg_i_10__0_n_0\,
      S(0) => \p_reg_reg_i_11__0_n_0\
    );
\p_reg_reg_i_3__0\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \p_reg_reg_i_3__0_n_0\,
      CO(2) => \p_reg_reg_i_3__0_n_1\,
      CO(1) => \p_reg_reg_i_3__0_n_2\,
      CO(0) => \p_reg_reg_i_3__0_n_3\,
      CYINIT => '0',
      DI(3 downto 1) => \p_reg_reg_i_4__0_0\(2 downto 0),
      DI(0) => '0',
      O(3) => \tmp14_fu_459_p2__0\(12),
      O(2 downto 1) => tmp14_fu_459_p2(11 downto 10),
      O(0) => \NLW_p_reg_reg_i_3__0_O_UNCONNECTED\(0),
      S(3) => \p_reg_reg_i_12__0_n_0\,
      S(2) => \p_reg_reg_i_13__0_n_0\,
      S(1) => \p_reg_reg_i_14__0_n_0\,
      S(0) => '0'
    );
\p_reg_reg_i_4__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_reg_reg_i_3__0_n_0\,
      CO(3) => \p_reg_reg_i_4__0_n_0\,
      CO(2) => \NLW_p_reg_reg_i_4__0_CO_UNCONNECTED\(2),
      CO(1) => \p_reg_reg_i_4__0_n_2\,
      CO(0) => \p_reg_reg_i_4__0_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2) => \p_reg_reg_i_15__0_n_0\,
      DI(1 downto 0) => \p_reg_reg_i_4__0_0\(4 downto 3),
      O(3) => \NLW_p_reg_reg_i_4__0_O_UNCONNECTED\(3),
      O(2 downto 0) => \tmp14_fu_459_p2__0\(15 downto 13),
      S(3) => '1',
      S(2) => \p_reg_reg_i_16__0_n_0\,
      S(1) => \p_reg_reg_i_17__0_n_0\,
      S(0) => \p_reg_reg_i_18__0_n_0\
    );
\p_reg_reg_i_5__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \tmp14_fu_459_p2__0\(15),
      I1 => \p_reg_reg_i_4__0_n_0\,
      O => \p_reg_reg_i_5__0_n_0\
    );
\p_reg_reg_i_6__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \p_reg_reg_i_4__0_n_0\,
      I1 => \tmp14_fu_459_p2__0\(15),
      O => \p_reg_reg_i_6__0_n_0\
    );
\p_reg_reg_i_7__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \p_reg_reg_i_4__0_n_0\,
      I1 => \tmp14_fu_459_p2__0\(14),
      O => \p_reg_reg_i_7__0_n_0\
    );
p_reg_reg_i_8: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \tmp14_fu_459_p2__0\(13),
      I1 => \tmp14_fu_459_p2__0\(15),
      O => p_reg_reg_i_8_n_0
    );
\p_reg_reg_i_9__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \tmp14_fu_459_p2__0\(12),
      I1 => \tmp14_fu_459_p2__0\(14),
      O => \p_reg_reg_i_9__0_n_0\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_25s_25_4_1_DSP48_0 is
  port (
    D : out STD_LOGIC_VECTOR ( 24 downto 0 );
    Q : in STD_LOGIC_VECTOR ( 1 downto 0 );
    ap_clk : in STD_LOGIC;
    p_reg_reg_0 : in STD_LOGIC_VECTOR ( 5 downto 0 );
    p_reg_reg_1 : in STD_LOGIC_VECTOR ( 5 downto 0 );
    PCOUT : in STD_LOGIC_VECTOR ( 47 downto 0 );
    \add_ln32_4_reg_634_reg[23]\ : in STD_LOGIC_VECTOR ( 10 downto 0 )
  );
end design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_25s_25_4_1_DSP48_0;

architecture STRUCTURE of design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_25s_25_4_1_DSP48_0 is
  signal \add_ln32_4_reg_634[15]_i_2_n_0\ : STD_LOGIC;
  signal \add_ln32_4_reg_634[15]_i_3_n_0\ : STD_LOGIC;
  signal \add_ln32_4_reg_634[15]_i_4_n_0\ : STD_LOGIC;
  signal \add_ln32_4_reg_634[15]_i_5_n_0\ : STD_LOGIC;
  signal \add_ln32_4_reg_634[19]_i_2_n_0\ : STD_LOGIC;
  signal \add_ln32_4_reg_634[19]_i_3_n_0\ : STD_LOGIC;
  signal \add_ln32_4_reg_634[19]_i_4_n_0\ : STD_LOGIC;
  signal \add_ln32_4_reg_634[19]_i_5_n_0\ : STD_LOGIC;
  signal \add_ln32_4_reg_634[23]_i_2_n_0\ : STD_LOGIC;
  signal \add_ln32_4_reg_634[23]_i_3_n_0\ : STD_LOGIC;
  signal \add_ln32_4_reg_634[23]_i_4_n_0\ : STD_LOGIC;
  signal \add_ln32_4_reg_634[23]_i_5_n_0\ : STD_LOGIC;
  signal \add_ln32_4_reg_634[23]_i_6_n_0\ : STD_LOGIC;
  signal \add_ln32_4_reg_634[24]_i_2_n_0\ : STD_LOGIC;
  signal \add_ln32_4_reg_634_reg[15]_i_1_n_0\ : STD_LOGIC;
  signal \add_ln32_4_reg_634_reg[15]_i_1_n_1\ : STD_LOGIC;
  signal \add_ln32_4_reg_634_reg[15]_i_1_n_2\ : STD_LOGIC;
  signal \add_ln32_4_reg_634_reg[15]_i_1_n_3\ : STD_LOGIC;
  signal \add_ln32_4_reg_634_reg[19]_i_1_n_0\ : STD_LOGIC;
  signal \add_ln32_4_reg_634_reg[19]_i_1_n_1\ : STD_LOGIC;
  signal \add_ln32_4_reg_634_reg[19]_i_1_n_2\ : STD_LOGIC;
  signal \add_ln32_4_reg_634_reg[19]_i_1_n_3\ : STD_LOGIC;
  signal \add_ln32_4_reg_634_reg[23]_i_1_n_0\ : STD_LOGIC;
  signal \add_ln32_4_reg_634_reg[23]_i_1_n_1\ : STD_LOGIC;
  signal \add_ln32_4_reg_634_reg[23]_i_1_n_2\ : STD_LOGIC;
  signal \add_ln32_4_reg_634_reg[23]_i_1_n_3\ : STD_LOGIC;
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
  signal \NLW_add_ln32_4_reg_634_reg[24]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_add_ln32_4_reg_634_reg[24]_i_1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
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
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \add_ln32_4_reg_634_reg[15]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \add_ln32_4_reg_634_reg[19]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \add_ln32_4_reg_634_reg[23]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \add_ln32_4_reg_634_reg[24]_i_1\ : label is 35;
begin
\add_ln32_4_reg_634[15]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \add_ln32_4_reg_634_reg[23]\(3),
      I1 => p_reg_reg_n_90,
      O => \add_ln32_4_reg_634[15]_i_2_n_0\
    );
\add_ln32_4_reg_634[15]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \add_ln32_4_reg_634_reg[23]\(2),
      I1 => p_reg_reg_n_91,
      O => \add_ln32_4_reg_634[15]_i_3_n_0\
    );
\add_ln32_4_reg_634[15]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \add_ln32_4_reg_634_reg[23]\(1),
      I1 => p_reg_reg_n_92,
      O => \add_ln32_4_reg_634[15]_i_4_n_0\
    );
\add_ln32_4_reg_634[15]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \add_ln32_4_reg_634_reg[23]\(0),
      I1 => p_reg_reg_n_93,
      O => \add_ln32_4_reg_634[15]_i_5_n_0\
    );
\add_ln32_4_reg_634[19]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \add_ln32_4_reg_634_reg[23]\(7),
      I1 => p_reg_reg_n_86,
      O => \add_ln32_4_reg_634[19]_i_2_n_0\
    );
\add_ln32_4_reg_634[19]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \add_ln32_4_reg_634_reg[23]\(6),
      I1 => p_reg_reg_n_87,
      O => \add_ln32_4_reg_634[19]_i_3_n_0\
    );
\add_ln32_4_reg_634[19]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \add_ln32_4_reg_634_reg[23]\(5),
      I1 => p_reg_reg_n_88,
      O => \add_ln32_4_reg_634[19]_i_4_n_0\
    );
\add_ln32_4_reg_634[19]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \add_ln32_4_reg_634_reg[23]\(4),
      I1 => p_reg_reg_n_89,
      O => \add_ln32_4_reg_634[19]_i_5_n_0\
    );
\add_ln32_4_reg_634[23]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => p_reg_reg_n_83,
      O => \add_ln32_4_reg_634[23]_i_2_n_0\
    );
\add_ln32_4_reg_634[23]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => p_reg_reg_n_83,
      I1 => p_reg_reg_n_82,
      O => \add_ln32_4_reg_634[23]_i_3_n_0\
    );
\add_ln32_4_reg_634[23]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => p_reg_reg_n_83,
      I1 => \add_ln32_4_reg_634_reg[23]\(10),
      O => \add_ln32_4_reg_634[23]_i_4_n_0\
    );
\add_ln32_4_reg_634[23]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \add_ln32_4_reg_634_reg[23]\(9),
      I1 => p_reg_reg_n_84,
      O => \add_ln32_4_reg_634[23]_i_5_n_0\
    );
\add_ln32_4_reg_634[23]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \add_ln32_4_reg_634_reg[23]\(8),
      I1 => p_reg_reg_n_85,
      O => \add_ln32_4_reg_634[23]_i_6_n_0\
    );
\add_ln32_4_reg_634[24]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => p_reg_reg_n_82,
      I1 => p_reg_reg_n_81,
      O => \add_ln32_4_reg_634[24]_i_2_n_0\
    );
\add_ln32_4_reg_634_reg[15]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \add_ln32_4_reg_634_reg[15]_i_1_n_0\,
      CO(2) => \add_ln32_4_reg_634_reg[15]_i_1_n_1\,
      CO(1) => \add_ln32_4_reg_634_reg[15]_i_1_n_2\,
      CO(0) => \add_ln32_4_reg_634_reg[15]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \add_ln32_4_reg_634_reg[23]\(3 downto 0),
      O(3 downto 0) => D(15 downto 12),
      S(3) => \add_ln32_4_reg_634[15]_i_2_n_0\,
      S(2) => \add_ln32_4_reg_634[15]_i_3_n_0\,
      S(1) => \add_ln32_4_reg_634[15]_i_4_n_0\,
      S(0) => \add_ln32_4_reg_634[15]_i_5_n_0\
    );
\add_ln32_4_reg_634_reg[19]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \add_ln32_4_reg_634_reg[15]_i_1_n_0\,
      CO(3) => \add_ln32_4_reg_634_reg[19]_i_1_n_0\,
      CO(2) => \add_ln32_4_reg_634_reg[19]_i_1_n_1\,
      CO(1) => \add_ln32_4_reg_634_reg[19]_i_1_n_2\,
      CO(0) => \add_ln32_4_reg_634_reg[19]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \add_ln32_4_reg_634_reg[23]\(7 downto 4),
      O(3 downto 0) => D(19 downto 16),
      S(3) => \add_ln32_4_reg_634[19]_i_2_n_0\,
      S(2) => \add_ln32_4_reg_634[19]_i_3_n_0\,
      S(1) => \add_ln32_4_reg_634[19]_i_4_n_0\,
      S(0) => \add_ln32_4_reg_634[19]_i_5_n_0\
    );
\add_ln32_4_reg_634_reg[23]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \add_ln32_4_reg_634_reg[19]_i_1_n_0\,
      CO(3) => \add_ln32_4_reg_634_reg[23]_i_1_n_0\,
      CO(2) => \add_ln32_4_reg_634_reg[23]_i_1_n_1\,
      CO(1) => \add_ln32_4_reg_634_reg[23]_i_1_n_2\,
      CO(0) => \add_ln32_4_reg_634_reg[23]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => p_reg_reg_n_83,
      DI(2) => \add_ln32_4_reg_634[23]_i_2_n_0\,
      DI(1 downto 0) => \add_ln32_4_reg_634_reg[23]\(9 downto 8),
      O(3 downto 0) => D(23 downto 20),
      S(3) => \add_ln32_4_reg_634[23]_i_3_n_0\,
      S(2) => \add_ln32_4_reg_634[23]_i_4_n_0\,
      S(1) => \add_ln32_4_reg_634[23]_i_5_n_0\,
      S(0) => \add_ln32_4_reg_634[23]_i_6_n_0\
    );
\add_ln32_4_reg_634_reg[24]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \add_ln32_4_reg_634_reg[23]_i_1_n_0\,
      CO(3 downto 0) => \NLW_add_ln32_4_reg_634_reg[24]_i_1_CO_UNCONNECTED\(3 downto 0),
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 1) => \NLW_add_ln32_4_reg_634_reg[24]_i_1_O_UNCONNECTED\(3 downto 1),
      O(0) => D(24),
      S(3 downto 1) => B"000",
      S(0) => \add_ln32_4_reg_634[24]_i_2_n_0\
    );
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
      A(29) => p_reg_reg_1(5),
      A(28) => p_reg_reg_1(5),
      A(27) => p_reg_reg_1(5),
      A(26) => p_reg_reg_1(5),
      A(25) => p_reg_reg_1(5),
      A(24) => p_reg_reg_1(5),
      A(23) => p_reg_reg_1(5),
      A(22) => p_reg_reg_1(5),
      A(21) => p_reg_reg_1(5),
      A(20) => p_reg_reg_1(5),
      A(19) => p_reg_reg_1(5),
      A(18) => p_reg_reg_1(5),
      A(17) => p_reg_reg_1(5),
      A(16) => p_reg_reg_1(5),
      A(15 downto 10) => p_reg_reg_1(5 downto 0),
      A(9 downto 0) => B"0000000000",
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => NLW_p_reg_reg_ACOUT_UNCONNECTED(29 downto 0),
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
      CEA1 => '0',
      CEA2 => Q(0),
      CEAD => '1',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '1',
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => Q(1),
      CEINMODE => '0',
      CEM => '1',
      CEP => '1',
      CLK => ap_clk,
      D(24) => p_reg_reg_0(5),
      D(23) => p_reg_reg_0(5),
      D(22) => p_reg_reg_0(5),
      D(21) => p_reg_reg_0(5),
      D(20) => p_reg_reg_0(5),
      D(19) => p_reg_reg_0(5),
      D(18) => p_reg_reg_0(5),
      D(17) => p_reg_reg_0(5),
      D(16) => p_reg_reg_0(5),
      D(15 downto 10) => p_reg_reg_0(5 downto 0),
      D(9 downto 0) => B"0000000000",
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
      P(11 downto 0) => D(11 downto 0),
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
    p_reg_reg_0 : out STD_LOGIC_VECTOR ( 26 downto 0 );
    grp_fu_563_ce : in STD_LOGIC;
    ap_clk : in STD_LOGIC;
    P : in STD_LOGIC_VECTOR ( 24 downto 0 );
    Q : in STD_LOGIC_VECTOR ( 24 downto 0 );
    p_reg_reg_1 : in STD_LOGIC_VECTOR ( 5 downto 0 );
    p_reg_reg_2 : in STD_LOGIC_VECTOR ( 5 downto 0 );
    p_reg_reg_3 : in STD_LOGIC_VECTOR ( 5 downto 0 );
    p_reg_reg_4 : in STD_LOGIC_VECTOR ( 5 downto 0 )
  );
end design_1_fir_filter_0_1_fir_filter_ama_addmuladd_17s_17s_8ns_25s_26_4_1_DSP48_0;

architecture STRUCTURE of design_1_fir_filter_0_1_fir_filter_ama_addmuladd_17s_17s_8ns_25s_26_4_1_DSP48_0 is
  signal A : STD_LOGIC_VECTOR ( 16 downto 10 );
  signal D : STD_LOGIC_VECTOR ( 16 downto 10 );
  signal \data_p2[11]_i_2_n_0\ : STD_LOGIC;
  signal \data_p2[11]_i_3_n_0\ : STD_LOGIC;
  signal \data_p2[11]_i_4_n_0\ : STD_LOGIC;
  signal \data_p2[11]_i_5_n_0\ : STD_LOGIC;
  signal \data_p2[15]_i_2_n_0\ : STD_LOGIC;
  signal \data_p2[15]_i_3_n_0\ : STD_LOGIC;
  signal \data_p2[15]_i_4_n_0\ : STD_LOGIC;
  signal \data_p2[15]_i_5_n_0\ : STD_LOGIC;
  signal \data_p2[19]_i_2_n_0\ : STD_LOGIC;
  signal \data_p2[19]_i_3_n_0\ : STD_LOGIC;
  signal \data_p2[19]_i_4_n_0\ : STD_LOGIC;
  signal \data_p2[19]_i_5_n_0\ : STD_LOGIC;
  signal \data_p2[23]_i_2_n_0\ : STD_LOGIC;
  signal \data_p2[23]_i_3_n_0\ : STD_LOGIC;
  signal \data_p2[23]_i_4_n_0\ : STD_LOGIC;
  signal \data_p2[23]_i_5_n_0\ : STD_LOGIC;
  signal \data_p2[26]_i_3_n_0\ : STD_LOGIC;
  signal \data_p2[26]_i_4_n_0\ : STD_LOGIC;
  signal \data_p2[26]_i_5_n_0\ : STD_LOGIC;
  signal \data_p2[3]_i_2_n_0\ : STD_LOGIC;
  signal \data_p2[3]_i_3_n_0\ : STD_LOGIC;
  signal \data_p2[3]_i_4_n_0\ : STD_LOGIC;
  signal \data_p2[3]_i_5_n_0\ : STD_LOGIC;
  signal \data_p2[7]_i_2_n_0\ : STD_LOGIC;
  signal \data_p2[7]_i_3_n_0\ : STD_LOGIC;
  signal \data_p2[7]_i_4_n_0\ : STD_LOGIC;
  signal \data_p2[7]_i_5_n_0\ : STD_LOGIC;
  signal \data_p2_reg[11]_i_1_n_0\ : STD_LOGIC;
  signal \data_p2_reg[11]_i_1_n_1\ : STD_LOGIC;
  signal \data_p2_reg[11]_i_1_n_2\ : STD_LOGIC;
  signal \data_p2_reg[11]_i_1_n_3\ : STD_LOGIC;
  signal \data_p2_reg[15]_i_1_n_0\ : STD_LOGIC;
  signal \data_p2_reg[15]_i_1_n_1\ : STD_LOGIC;
  signal \data_p2_reg[15]_i_1_n_2\ : STD_LOGIC;
  signal \data_p2_reg[15]_i_1_n_3\ : STD_LOGIC;
  signal \data_p2_reg[19]_i_1_n_0\ : STD_LOGIC;
  signal \data_p2_reg[19]_i_1_n_1\ : STD_LOGIC;
  signal \data_p2_reg[19]_i_1_n_2\ : STD_LOGIC;
  signal \data_p2_reg[19]_i_1_n_3\ : STD_LOGIC;
  signal \data_p2_reg[23]_i_1_n_0\ : STD_LOGIC;
  signal \data_p2_reg[23]_i_1_n_1\ : STD_LOGIC;
  signal \data_p2_reg[23]_i_1_n_2\ : STD_LOGIC;
  signal \data_p2_reg[23]_i_1_n_3\ : STD_LOGIC;
  signal \data_p2_reg[26]_i_2_n_2\ : STD_LOGIC;
  signal \data_p2_reg[26]_i_2_n_3\ : STD_LOGIC;
  signal \data_p2_reg[3]_i_1_n_0\ : STD_LOGIC;
  signal \data_p2_reg[3]_i_1_n_1\ : STD_LOGIC;
  signal \data_p2_reg[3]_i_1_n_2\ : STD_LOGIC;
  signal \data_p2_reg[3]_i_1_n_3\ : STD_LOGIC;
  signal \data_p2_reg[7]_i_1_n_0\ : STD_LOGIC;
  signal \data_p2_reg[7]_i_1_n_1\ : STD_LOGIC;
  signal \data_p2_reg[7]_i_1_n_2\ : STD_LOGIC;
  signal \data_p2_reg[7]_i_1_n_3\ : STD_LOGIC;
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
  signal p_reg_reg_i_20_n_0 : STD_LOGIC;
  signal p_reg_reg_i_21_n_0 : STD_LOGIC;
  signal p_reg_reg_i_22_n_0 : STD_LOGIC;
  signal p_reg_reg_i_23_n_0 : STD_LOGIC;
  signal p_reg_reg_i_24_n_0 : STD_LOGIC;
  signal p_reg_reg_i_25_n_0 : STD_LOGIC;
  signal p_reg_reg_i_26_n_0 : STD_LOGIC;
  signal p_reg_reg_i_27_n_0 : STD_LOGIC;
  signal p_reg_reg_i_28_n_0 : STD_LOGIC;
  signal p_reg_reg_i_29_n_0 : STD_LOGIC;
  signal p_reg_reg_i_2_n_2 : STD_LOGIC;
  signal p_reg_reg_i_2_n_3 : STD_LOGIC;
  signal p_reg_reg_i_3_n_0 : STD_LOGIC;
  signal p_reg_reg_i_3_n_1 : STD_LOGIC;
  signal p_reg_reg_i_3_n_2 : STD_LOGIC;
  signal p_reg_reg_i_3_n_3 : STD_LOGIC;
  signal p_reg_reg_i_4_n_2 : STD_LOGIC;
  signal p_reg_reg_i_4_n_3 : STD_LOGIC;
  signal p_reg_reg_i_5_n_0 : STD_LOGIC;
  signal p_reg_reg_i_5_n_1 : STD_LOGIC;
  signal p_reg_reg_i_5_n_2 : STD_LOGIC;
  signal p_reg_reg_i_5_n_3 : STD_LOGIC;
  signal p_reg_reg_i_6_n_0 : STD_LOGIC;
  signal p_reg_reg_i_7_n_0 : STD_LOGIC;
  signal \p_reg_reg_i_8__0_n_0\ : STD_LOGIC;
  signal p_reg_reg_i_9_n_0 : STD_LOGIC;
  signal p_reg_reg_n_100 : STD_LOGIC;
  signal p_reg_reg_n_101 : STD_LOGIC;
  signal p_reg_reg_n_102 : STD_LOGIC;
  signal p_reg_reg_n_103 : STD_LOGIC;
  signal p_reg_reg_n_104 : STD_LOGIC;
  signal p_reg_reg_n_105 : STD_LOGIC;
  signal p_reg_reg_n_80 : STD_LOGIC;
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
  signal \NLW_data_p2_reg[26]_i_2_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_data_p2_reg[26]_i_2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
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
  signal NLW_p_reg_reg_i_2_CO_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal NLW_p_reg_reg_i_2_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 to 3 );
  signal NLW_p_reg_reg_i_4_CO_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal NLW_p_reg_reg_i_4_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 to 3 );
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of p_reg_reg_i_2 : label is 35;
  attribute ADDER_THRESHOLD of p_reg_reg_i_3 : label is 35;
  attribute ADDER_THRESHOLD of p_reg_reg_i_4 : label is 35;
  attribute ADDER_THRESHOLD of p_reg_reg_i_5 : label is 35;
begin
\data_p2[11]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(11),
      I1 => p_reg_reg_n_94,
      O => \data_p2[11]_i_2_n_0\
    );
\data_p2[11]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(10),
      I1 => p_reg_reg_n_95,
      O => \data_p2[11]_i_3_n_0\
    );
\data_p2[11]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(9),
      I1 => p_reg_reg_n_96,
      O => \data_p2[11]_i_4_n_0\
    );
\data_p2[11]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(8),
      I1 => p_reg_reg_n_97,
      O => \data_p2[11]_i_5_n_0\
    );
\data_p2[15]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(15),
      I1 => p_reg_reg_n_90,
      O => \data_p2[15]_i_2_n_0\
    );
\data_p2[15]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(14),
      I1 => p_reg_reg_n_91,
      O => \data_p2[15]_i_3_n_0\
    );
\data_p2[15]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(13),
      I1 => p_reg_reg_n_92,
      O => \data_p2[15]_i_4_n_0\
    );
\data_p2[15]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(12),
      I1 => p_reg_reg_n_93,
      O => \data_p2[15]_i_5_n_0\
    );
\data_p2[19]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(19),
      I1 => p_reg_reg_n_86,
      O => \data_p2[19]_i_2_n_0\
    );
\data_p2[19]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(18),
      I1 => p_reg_reg_n_87,
      O => \data_p2[19]_i_3_n_0\
    );
\data_p2[19]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(17),
      I1 => p_reg_reg_n_88,
      O => \data_p2[19]_i_4_n_0\
    );
\data_p2[19]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(16),
      I1 => p_reg_reg_n_89,
      O => \data_p2[19]_i_5_n_0\
    );
\data_p2[23]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(23),
      I1 => p_reg_reg_n_82,
      O => \data_p2[23]_i_2_n_0\
    );
\data_p2[23]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(22),
      I1 => p_reg_reg_n_83,
      O => \data_p2[23]_i_3_n_0\
    );
\data_p2[23]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(21),
      I1 => p_reg_reg_n_84,
      O => \data_p2[23]_i_4_n_0\
    );
\data_p2[23]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(20),
      I1 => p_reg_reg_n_85,
      O => \data_p2[23]_i_5_n_0\
    );
\data_p2[26]_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => p_reg_reg_n_81,
      O => \data_p2[26]_i_3_n_0\
    );
\data_p2[26]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => p_reg_reg_n_81,
      I1 => p_reg_reg_n_80,
      O => \data_p2[26]_i_4_n_0\
    );
\data_p2[26]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => p_reg_reg_n_81,
      I1 => Q(24),
      O => \data_p2[26]_i_5_n_0\
    );
\data_p2[3]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(3),
      I1 => p_reg_reg_n_102,
      O => \data_p2[3]_i_2_n_0\
    );
\data_p2[3]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(2),
      I1 => p_reg_reg_n_103,
      O => \data_p2[3]_i_3_n_0\
    );
\data_p2[3]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(1),
      I1 => p_reg_reg_n_104,
      O => \data_p2[3]_i_4_n_0\
    );
\data_p2[3]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(0),
      I1 => p_reg_reg_n_105,
      O => \data_p2[3]_i_5_n_0\
    );
\data_p2[7]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(7),
      I1 => p_reg_reg_n_98,
      O => \data_p2[7]_i_2_n_0\
    );
\data_p2[7]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(6),
      I1 => p_reg_reg_n_99,
      O => \data_p2[7]_i_3_n_0\
    );
\data_p2[7]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(5),
      I1 => p_reg_reg_n_100,
      O => \data_p2[7]_i_4_n_0\
    );
\data_p2[7]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(4),
      I1 => p_reg_reg_n_101,
      O => \data_p2[7]_i_5_n_0\
    );
\data_p2_reg[11]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \data_p2_reg[7]_i_1_n_0\,
      CO(3) => \data_p2_reg[11]_i_1_n_0\,
      CO(2) => \data_p2_reg[11]_i_1_n_1\,
      CO(1) => \data_p2_reg[11]_i_1_n_2\,
      CO(0) => \data_p2_reg[11]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => Q(11 downto 8),
      O(3 downto 0) => p_reg_reg_0(11 downto 8),
      S(3) => \data_p2[11]_i_2_n_0\,
      S(2) => \data_p2[11]_i_3_n_0\,
      S(1) => \data_p2[11]_i_4_n_0\,
      S(0) => \data_p2[11]_i_5_n_0\
    );
\data_p2_reg[15]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \data_p2_reg[11]_i_1_n_0\,
      CO(3) => \data_p2_reg[15]_i_1_n_0\,
      CO(2) => \data_p2_reg[15]_i_1_n_1\,
      CO(1) => \data_p2_reg[15]_i_1_n_2\,
      CO(0) => \data_p2_reg[15]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => Q(15 downto 12),
      O(3 downto 0) => p_reg_reg_0(15 downto 12),
      S(3) => \data_p2[15]_i_2_n_0\,
      S(2) => \data_p2[15]_i_3_n_0\,
      S(1) => \data_p2[15]_i_4_n_0\,
      S(0) => \data_p2[15]_i_5_n_0\
    );
\data_p2_reg[19]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \data_p2_reg[15]_i_1_n_0\,
      CO(3) => \data_p2_reg[19]_i_1_n_0\,
      CO(2) => \data_p2_reg[19]_i_1_n_1\,
      CO(1) => \data_p2_reg[19]_i_1_n_2\,
      CO(0) => \data_p2_reg[19]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => Q(19 downto 16),
      O(3 downto 0) => p_reg_reg_0(19 downto 16),
      S(3) => \data_p2[19]_i_2_n_0\,
      S(2) => \data_p2[19]_i_3_n_0\,
      S(1) => \data_p2[19]_i_4_n_0\,
      S(0) => \data_p2[19]_i_5_n_0\
    );
\data_p2_reg[23]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \data_p2_reg[19]_i_1_n_0\,
      CO(3) => \data_p2_reg[23]_i_1_n_0\,
      CO(2) => \data_p2_reg[23]_i_1_n_1\,
      CO(1) => \data_p2_reg[23]_i_1_n_2\,
      CO(0) => \data_p2_reg[23]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => Q(23 downto 20),
      O(3 downto 0) => p_reg_reg_0(23 downto 20),
      S(3) => \data_p2[23]_i_2_n_0\,
      S(2) => \data_p2[23]_i_3_n_0\,
      S(1) => \data_p2[23]_i_4_n_0\,
      S(0) => \data_p2[23]_i_5_n_0\
    );
\data_p2_reg[26]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \data_p2_reg[23]_i_1_n_0\,
      CO(3 downto 2) => \NLW_data_p2_reg[26]_i_2_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \data_p2_reg[26]_i_2_n_2\,
      CO(0) => \data_p2_reg[26]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1) => p_reg_reg_n_81,
      DI(0) => \data_p2[26]_i_3_n_0\,
      O(3) => \NLW_data_p2_reg[26]_i_2_O_UNCONNECTED\(3),
      O(2 downto 0) => p_reg_reg_0(26 downto 24),
      S(3 downto 2) => B"01",
      S(1) => \data_p2[26]_i_4_n_0\,
      S(0) => \data_p2[26]_i_5_n_0\
    );
\data_p2_reg[3]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \data_p2_reg[3]_i_1_n_0\,
      CO(2) => \data_p2_reg[3]_i_1_n_1\,
      CO(1) => \data_p2_reg[3]_i_1_n_2\,
      CO(0) => \data_p2_reg[3]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => Q(3 downto 0),
      O(3 downto 0) => p_reg_reg_0(3 downto 0),
      S(3) => \data_p2[3]_i_2_n_0\,
      S(2) => \data_p2[3]_i_3_n_0\,
      S(1) => \data_p2[3]_i_4_n_0\,
      S(0) => \data_p2[3]_i_5_n_0\
    );
\data_p2_reg[7]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \data_p2_reg[3]_i_1_n_0\,
      CO(3) => \data_p2_reg[7]_i_1_n_0\,
      CO(2) => \data_p2_reg[7]_i_1_n_1\,
      CO(1) => \data_p2_reg[7]_i_1_n_2\,
      CO(0) => \data_p2_reg[7]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => Q(7 downto 4),
      O(3 downto 0) => p_reg_reg_0(7 downto 4),
      S(3) => \data_p2[7]_i_2_n_0\,
      S(2) => \data_p2[7]_i_3_n_0\,
      S(1) => \data_p2[7]_i_4_n_0\,
      S(0) => \data_p2[7]_i_5_n_0\
    );
p_reg_reg: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 0,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 0,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 1,
      BREG => 1,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 0,
      DREG => 0,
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
      A(29) => D(16),
      A(28) => D(16),
      A(27) => D(16),
      A(26) => D(16),
      A(25) => D(16),
      A(24) => D(16),
      A(23) => D(16),
      A(22) => D(16),
      A(21) => D(16),
      A(20) => D(16),
      A(19) => D(16),
      A(18) => D(16),
      A(17) => D(16),
      A(16 downto 10) => D(16 downto 10),
      A(9 downto 0) => B"0000000000",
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
      CEA2 => '0',
      CEAD => grp_fu_563_ce,
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => grp_fu_563_ce,
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => grp_fu_563_ce,
      CEP => grp_fu_563_ce,
      CLK => ap_clk,
      D(24) => A(16),
      D(23) => A(16),
      D(22) => A(16),
      D(21) => A(16),
      D(20) => A(16),
      D(19) => A(16),
      D(18) => A(16),
      D(17) => A(16),
      D(16 downto 10) => A(16 downto 10),
      D(9 downto 0) => B"0000000000",
      INMODE(4 downto 0) => B"00100",
      MULTSIGNIN => '0',
      MULTSIGNOUT => NLW_p_reg_reg_MULTSIGNOUT_UNCONNECTED,
      OPMODE(6 downto 0) => B"0110101",
      OVERFLOW => NLW_p_reg_reg_OVERFLOW_UNCONNECTED,
      P(47 downto 26) => NLW_p_reg_reg_P_UNCONNECTED(47 downto 26),
      P(25) => p_reg_reg_n_80,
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
      P(1) => p_reg_reg_n_104,
      P(0) => p_reg_reg_n_105,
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
p_reg_reg_i_10: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8778"
    )
        port map (
      I0 => p_reg_reg_1(3),
      I1 => p_reg_reg_2(3),
      I2 => p_reg_reg_2(4),
      I3 => p_reg_reg_1(4),
      O => p_reg_reg_i_10_n_0
    );
p_reg_reg_i_11: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_reg_reg_2(2),
      I1 => p_reg_reg_1(2),
      O => p_reg_reg_i_11_n_0
    );
p_reg_reg_i_12: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_reg_reg_2(1),
      I1 => p_reg_reg_1(1),
      O => p_reg_reg_i_12_n_0
    );
p_reg_reg_i_13: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_reg_reg_1(0),
      I1 => p_reg_reg_2(0),
      O => p_reg_reg_i_13_n_0
    );
p_reg_reg_i_14: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8778"
    )
        port map (
      I0 => p_reg_reg_1(2),
      I1 => p_reg_reg_2(2),
      I2 => p_reg_reg_2(3),
      I3 => p_reg_reg_1(3),
      O => p_reg_reg_i_14_n_0
    );
p_reg_reg_i_15: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8778"
    )
        port map (
      I0 => p_reg_reg_1(1),
      I1 => p_reg_reg_2(1),
      I2 => p_reg_reg_2(2),
      I3 => p_reg_reg_1(2),
      O => p_reg_reg_i_15_n_0
    );
p_reg_reg_i_16: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8778"
    )
        port map (
      I0 => p_reg_reg_1(0),
      I1 => p_reg_reg_2(0),
      I2 => p_reg_reg_2(1),
      I3 => p_reg_reg_1(1),
      O => p_reg_reg_i_16_n_0
    );
p_reg_reg_i_17: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => p_reg_reg_1(0),
      I1 => p_reg_reg_2(0),
      O => p_reg_reg_i_17_n_0
    );
p_reg_reg_i_18: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_reg_reg_4(4),
      I1 => p_reg_reg_3(4),
      O => p_reg_reg_i_18_n_0
    );
p_reg_reg_i_19: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_reg_reg_4(3),
      I1 => p_reg_reg_3(3),
      O => p_reg_reg_i_19_n_0
    );
p_reg_reg_i_2: unisim.vcomponents.CARRY4
     port map (
      CI => p_reg_reg_i_3_n_0,
      CO(3 downto 2) => NLW_p_reg_reg_i_2_CO_UNCONNECTED(3 downto 2),
      CO(1) => p_reg_reg_i_2_n_2,
      CO(0) => p_reg_reg_i_2_n_3,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1) => p_reg_reg_i_6_n_0,
      DI(0) => p_reg_reg_i_7_n_0,
      O(3) => NLW_p_reg_reg_i_2_O_UNCONNECTED(3),
      O(2 downto 0) => A(16 downto 14),
      S(3) => '0',
      S(2) => \p_reg_reg_i_8__0_n_0\,
      S(1) => p_reg_reg_i_9_n_0,
      S(0) => p_reg_reg_i_10_n_0
    );
p_reg_reg_i_20: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => p_reg_reg_4(5),
      I1 => p_reg_reg_3(5),
      O => p_reg_reg_i_20_n_0
    );
p_reg_reg_i_21: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8778"
    )
        port map (
      I0 => p_reg_reg_3(4),
      I1 => p_reg_reg_4(4),
      I2 => p_reg_reg_4(5),
      I3 => p_reg_reg_3(5),
      O => p_reg_reg_i_21_n_0
    );
p_reg_reg_i_22: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8778"
    )
        port map (
      I0 => p_reg_reg_3(3),
      I1 => p_reg_reg_4(3),
      I2 => p_reg_reg_4(4),
      I3 => p_reg_reg_3(4),
      O => p_reg_reg_i_22_n_0
    );
p_reg_reg_i_23: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_reg_reg_4(2),
      I1 => p_reg_reg_3(2),
      O => p_reg_reg_i_23_n_0
    );
p_reg_reg_i_24: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_reg_reg_4(1),
      I1 => p_reg_reg_3(1),
      O => p_reg_reg_i_24_n_0
    );
p_reg_reg_i_25: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_reg_reg_3(0),
      I1 => p_reg_reg_4(0),
      O => p_reg_reg_i_25_n_0
    );
p_reg_reg_i_26: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8778"
    )
        port map (
      I0 => p_reg_reg_3(2),
      I1 => p_reg_reg_4(2),
      I2 => p_reg_reg_4(3),
      I3 => p_reg_reg_3(3),
      O => p_reg_reg_i_26_n_0
    );
p_reg_reg_i_27: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8778"
    )
        port map (
      I0 => p_reg_reg_3(1),
      I1 => p_reg_reg_4(1),
      I2 => p_reg_reg_4(2),
      I3 => p_reg_reg_3(2),
      O => p_reg_reg_i_27_n_0
    );
p_reg_reg_i_28: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8778"
    )
        port map (
      I0 => p_reg_reg_3(0),
      I1 => p_reg_reg_4(0),
      I2 => p_reg_reg_4(1),
      I3 => p_reg_reg_3(1),
      O => p_reg_reg_i_28_n_0
    );
p_reg_reg_i_29: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => p_reg_reg_3(0),
      I1 => p_reg_reg_4(0),
      O => p_reg_reg_i_29_n_0
    );
p_reg_reg_i_3: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => p_reg_reg_i_3_n_0,
      CO(2) => p_reg_reg_i_3_n_1,
      CO(1) => p_reg_reg_i_3_n_2,
      CO(0) => p_reg_reg_i_3_n_3,
      CYINIT => '0',
      DI(3) => p_reg_reg_i_11_n_0,
      DI(2) => p_reg_reg_i_12_n_0,
      DI(1) => p_reg_reg_i_13_n_0,
      DI(0) => '0',
      O(3 downto 0) => A(13 downto 10),
      S(3) => p_reg_reg_i_14_n_0,
      S(2) => p_reg_reg_i_15_n_0,
      S(1) => p_reg_reg_i_16_n_0,
      S(0) => p_reg_reg_i_17_n_0
    );
p_reg_reg_i_4: unisim.vcomponents.CARRY4
     port map (
      CI => p_reg_reg_i_5_n_0,
      CO(3 downto 2) => NLW_p_reg_reg_i_4_CO_UNCONNECTED(3 downto 2),
      CO(1) => p_reg_reg_i_4_n_2,
      CO(0) => p_reg_reg_i_4_n_3,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1) => p_reg_reg_i_18_n_0,
      DI(0) => p_reg_reg_i_19_n_0,
      O(3) => NLW_p_reg_reg_i_4_O_UNCONNECTED(3),
      O(2 downto 0) => D(16 downto 14),
      S(3) => '0',
      S(2) => p_reg_reg_i_20_n_0,
      S(1) => p_reg_reg_i_21_n_0,
      S(0) => p_reg_reg_i_22_n_0
    );
p_reg_reg_i_5: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => p_reg_reg_i_5_n_0,
      CO(2) => p_reg_reg_i_5_n_1,
      CO(1) => p_reg_reg_i_5_n_2,
      CO(0) => p_reg_reg_i_5_n_3,
      CYINIT => '0',
      DI(3) => p_reg_reg_i_23_n_0,
      DI(2) => p_reg_reg_i_24_n_0,
      DI(1) => p_reg_reg_i_25_n_0,
      DI(0) => '0',
      O(3 downto 0) => D(13 downto 10),
      S(3) => p_reg_reg_i_26_n_0,
      S(2) => p_reg_reg_i_27_n_0,
      S(1) => p_reg_reg_i_28_n_0,
      S(0) => p_reg_reg_i_29_n_0
    );
p_reg_reg_i_6: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_reg_reg_2(4),
      I1 => p_reg_reg_1(4),
      O => p_reg_reg_i_6_n_0
    );
p_reg_reg_i_7: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_reg_reg_2(3),
      I1 => p_reg_reg_1(3),
      O => p_reg_reg_i_7_n_0
    );
\p_reg_reg_i_8__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => p_reg_reg_2(5),
      I1 => p_reg_reg_1(5),
      O => \p_reg_reg_i_8__0_n_0\
    );
p_reg_reg_i_9: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8778"
    )
        port map (
      I0 => p_reg_reg_1(4),
      I1 => p_reg_reg_2(4),
      I2 => p_reg_reg_2(5),
      I3 => p_reg_reg_1(5),
      O => p_reg_reg_i_9_n_0
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_fir_filter_0_1_fir_filter_regslice_both is
  port (
    ack_in_t_reg_0 : out STD_LOGIC;
    Q : out STD_LOGIC_VECTOR ( 0 to 0 );
    grp_fu_533_ce : out STD_LOGIC;
    E : out STD_LOGIC_VECTOR ( 0 to 0 );
    D : out STD_LOGIC_VECTOR ( 0 to 0 );
    \data_p1_reg[5]_0\ : out STD_LOGIC_VECTOR ( 5 downto 0 );
    SR : in STD_LOGIC_VECTOR ( 0 to 0 );
    ap_clk : in STD_LOGIC;
    \ap_CS_fsm_reg[1]\ : in STD_LOGIC_VECTOR ( 6 downto 0 );
    in_stream_TVALID : in STD_LOGIC;
    in_stream_TDATA : in STD_LOGIC_VECTOR ( 5 downto 0 )
  );
end design_1_fir_filter_0_1_fir_filter_regslice_both;

architecture STRUCTURE of design_1_fir_filter_0_1_fir_filter_regslice_both is
  signal \^q\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal ack_in_t_i_2_n_0 : STD_LOGIC;
  signal \^ack_in_t_reg_0\ : STD_LOGIC;
  signal \ap_CS_fsm[1]_i_2_n_0\ : STD_LOGIC;
  signal \data_p1[0]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[1]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[2]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[3]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[4]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[5]_i_2_n_0\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[0]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[1]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[2]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[3]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[4]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[5]\ : STD_LOGIC;
  signal load_p1 : STD_LOGIC;
  signal load_p2 : STD_LOGIC;
  signal \next__0\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal state : STD_LOGIC_VECTOR ( 1 to 1 );
  signal \state[0]_i_1_n_0\ : STD_LOGIC;
  signal \state[1]_i_1__0_n_0\ : STD_LOGIC;
  signal \state__0\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[0]\ : label is "ZERO:01,TWO:10,ONE:11,iSTATE:00";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[1]\ : label is "ZERO:01,TWO:10,ONE:11,iSTATE:00";
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \fir_filter_stream_stream_axis_0_shift_reg_5[15]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \state[0]_i_1\ : label is "soft_lutpair0";
begin
  Q(0) <= \^q\(0);
  ack_in_t_reg_0 <= \^ack_in_t_reg_0\;
\FSM_sequential_state[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"88F8FFFF"
    )
        port map (
      I0 => \^q\(0),
      I1 => \ap_CS_fsm_reg[1]\(0),
      I2 => \state__0\(0),
      I3 => in_stream_TVALID,
      I4 => \state__0\(1),
      O => \next__0\(0)
    );
\FSM_sequential_state[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FF70F070F0F0F0F0"
    )
        port map (
      I0 => \^q\(0),
      I1 => \ap_CS_fsm_reg[1]\(0),
      I2 => \state__0\(1),
      I3 => in_stream_TVALID,
      I4 => \^ack_in_t_reg_0\,
      I5 => \state__0\(0),
      O => \next__0\(1)
    );
\FSM_sequential_state_reg[0]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \next__0\(0),
      Q => \state__0\(0),
      S => SR(0)
    );
\FSM_sequential_state_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \next__0\(1),
      Q => \state__0\(1),
      R => SR(0)
    );
ack_in_t_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"D5FFFFFF00FFC000"
    )
        port map (
      I0 => in_stream_TVALID,
      I1 => \ap_CS_fsm_reg[1]\(0),
      I2 => \^q\(0),
      I3 => \state__0\(1),
      I4 => \state__0\(0),
      I5 => \^ack_in_t_reg_0\,
      O => ack_in_t_i_2_n_0
    );
ack_in_t_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => ack_in_t_i_2_n_0,
      Q => \^ack_in_t_reg_0\,
      R => SR(0)
    );
\ap_CS_fsm[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"04"
    )
        port map (
      I0 => \ap_CS_fsm_reg[1]\(3),
      I1 => \ap_CS_fsm[1]_i_2_n_0\,
      I2 => \ap_CS_fsm_reg[1]\(6),
      O => D(0)
    );
\ap_CS_fsm[1]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000040000"
    )
        port map (
      I0 => \ap_CS_fsm_reg[1]\(1),
      I1 => \ap_CS_fsm_reg[1]\(0),
      I2 => \ap_CS_fsm_reg[1]\(5),
      I3 => \ap_CS_fsm_reg[1]\(4),
      I4 => \^q\(0),
      I5 => \ap_CS_fsm_reg[1]\(2),
      O => \ap_CS_fsm[1]_i_2_n_0\
    );
\data_p1[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EF40"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \data_p2_reg_n_0_[0]\,
      I2 => \state__0\(1),
      I3 => in_stream_TDATA(0),
      O => \data_p1[0]_i_1_n_0\
    );
\data_p1[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EF40"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \data_p2_reg_n_0_[1]\,
      I2 => \state__0\(1),
      I3 => in_stream_TDATA(1),
      O => \data_p1[1]_i_1_n_0\
    );
\data_p1[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EF40"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \data_p2_reg_n_0_[2]\,
      I2 => \state__0\(1),
      I3 => in_stream_TDATA(2),
      O => \data_p1[2]_i_1_n_0\
    );
\data_p1[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EF40"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \data_p2_reg_n_0_[3]\,
      I2 => \state__0\(1),
      I3 => in_stream_TDATA(3),
      O => \data_p1[3]_i_1_n_0\
    );
\data_p1[4]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EF40"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \data_p2_reg_n_0_[4]\,
      I2 => \state__0\(1),
      I3 => in_stream_TDATA(4),
      O => \data_p1[4]_i_1_n_0\
    );
\data_p1[5]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"8F008080"
    )
        port map (
      I0 => \ap_CS_fsm_reg[1]\(0),
      I1 => \^q\(0),
      I2 => \state__0\(1),
      I3 => in_stream_TVALID,
      I4 => \state__0\(0),
      O => load_p1
    );
\data_p1[5]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EF40"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \data_p2_reg_n_0_[5]\,
      I2 => \state__0\(1),
      I3 => in_stream_TDATA(5),
      O => \data_p1[5]_i_2_n_0\
    );
\data_p1_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[0]_i_1_n_0\,
      Q => \data_p1_reg[5]_0\(0),
      R => '0'
    );
\data_p1_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[1]_i_1_n_0\,
      Q => \data_p1_reg[5]_0\(1),
      R => '0'
    );
\data_p1_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[2]_i_1_n_0\,
      Q => \data_p1_reg[5]_0\(2),
      R => '0'
    );
\data_p1_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[3]_i_1_n_0\,
      Q => \data_p1_reg[5]_0\(3),
      R => '0'
    );
\data_p1_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[4]_i_1_n_0\,
      Q => \data_p1_reg[5]_0\(4),
      R => '0'
    );
\data_p1_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[5]_i_2_n_0\,
      Q => \data_p1_reg[5]_0\(5),
      R => '0'
    );
\data_p2[5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^ack_in_t_reg_0\,
      I1 => in_stream_TVALID,
      O => load_p2
    );
\data_p2_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p2,
      D => in_stream_TDATA(0),
      Q => \data_p2_reg_n_0_[0]\,
      R => '0'
    );
\data_p2_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p2,
      D => in_stream_TDATA(1),
      Q => \data_p2_reg_n_0_[1]\,
      R => '0'
    );
\data_p2_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p2,
      D => in_stream_TDATA(2),
      Q => \data_p2_reg_n_0_[2]\,
      R => '0'
    );
\data_p2_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p2,
      D => in_stream_TDATA(3),
      Q => \data_p2_reg_n_0_[3]\,
      R => '0'
    );
\data_p2_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p2,
      D => in_stream_TDATA(4),
      Q => \data_p2_reg_n_0_[4]\,
      R => '0'
    );
\data_p2_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p2,
      D => in_stream_TDATA(5),
      Q => \data_p2_reg_n_0_[5]\,
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_5[15]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \ap_CS_fsm_reg[1]\(0),
      I1 => \^q\(0),
      O => E(0)
    );
p_reg_reg_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFEA"
    )
        port map (
      I0 => \ap_CS_fsm_reg[1]\(2),
      I1 => \^q\(0),
      I2 => \ap_CS_fsm_reg[1]\(0),
      I3 => \ap_CS_fsm_reg[1]\(1),
      I4 => \ap_CS_fsm_reg[1]\(3),
      O => grp_fu_533_ce
    );
\state[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F4C4CCCC"
    )
        port map (
      I0 => \ap_CS_fsm_reg[1]\(0),
      I1 => \^q\(0),
      I2 => in_stream_TVALID,
      I3 => \^ack_in_t_reg_0\,
      I4 => state(1),
      O => \state[0]_i_1_n_0\
    );
\state[1]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AEFF"
    )
        port map (
      I0 => \ap_CS_fsm_reg[1]\(0),
      I1 => state(1),
      I2 => in_stream_TVALID,
      I3 => \^q\(0),
      O => \state[1]_i_1__0_n_0\
    );
\state_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \state[0]_i_1_n_0\,
      Q => \^q\(0),
      R => SR(0)
    );
\state_reg[1]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \state[1]_i_1__0_n_0\,
      Q => state(1),
      S => SR(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_fir_filter_0_1_fir_filter_regslice_both_0 is
  port (
    out_stream_TREADY_int_regslice : out STD_LOGIC;
    SR : out STD_LOGIC_VECTOR ( 0 to 0 );
    out_stream_TVALID : out STD_LOGIC;
    D : out STD_LOGIC_VECTOR ( 2 downto 0 );
    E : out STD_LOGIC_VECTOR ( 0 to 0 );
    grp_fu_563_ce : out STD_LOGIC;
    out_stream_TDATA : out STD_LOGIC_VECTOR ( 26 downto 0 );
    ap_clk : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 5 downto 0 );
    out_stream_TREADY : in STD_LOGIC;
    \ap_CS_fsm_reg[0]\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \data_p2_reg[26]_0\ : in STD_LOGIC_VECTOR ( 26 downto 0 );
    ap_rst_n : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_fir_filter_0_1_fir_filter_regslice_both_0 : entity is "fir_filter_regslice_both";
end design_1_fir_filter_0_1_fir_filter_regslice_both_0;

architecture STRUCTURE of design_1_fir_filter_0_1_fir_filter_regslice_both_0 is
  signal \^e\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \^sr\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \ack_in_t_i_1__1_n_0\ : STD_LOGIC;
  signal \ap_CS_fsm[0]_i_2_n_0\ : STD_LOGIC;
  signal \data_p1[0]_i_1__0_n_0\ : STD_LOGIC;
  signal \data_p1[10]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[11]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[12]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[13]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[14]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[15]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[16]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[17]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[18]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[19]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[1]_i_1__0_n_0\ : STD_LOGIC;
  signal \data_p1[20]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[21]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[22]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[23]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[24]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[25]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[2]_i_1__0_n_0\ : STD_LOGIC;
  signal \data_p1[31]_i_2_n_0\ : STD_LOGIC;
  signal \data_p1[3]_i_1__0_n_0\ : STD_LOGIC;
  signal \data_p1[4]_i_1__0_n_0\ : STD_LOGIC;
  signal \data_p1[5]_i_1__0_n_0\ : STD_LOGIC;
  signal \data_p1[6]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[7]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[8]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[9]_i_1_n_0\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[0]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[10]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[11]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[12]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[13]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[14]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[15]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[16]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[17]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[18]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[19]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[1]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[20]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[21]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[22]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[23]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[24]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[25]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[26]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[2]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[3]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[4]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[5]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[6]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[7]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[8]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[9]\ : STD_LOGIC;
  signal load_p1 : STD_LOGIC;
  signal \next__0\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \^out_stream_tready_int_regslice\ : STD_LOGIC;
  signal \^out_stream_tvalid\ : STD_LOGIC;
  signal state : STD_LOGIC_VECTOR ( 1 to 1 );
  signal \state[0]_i_1__0_n_0\ : STD_LOGIC;
  signal \state[1]_i_1_n_0\ : STD_LOGIC;
  signal \state__0\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_sequential_state[1]_i_1__2\ : label is "soft_lutpair2";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[0]\ : label is "ZERO:01,TWO:10,ONE:11,iSTATE:00";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[1]\ : label is "ZERO:01,TWO:10,ONE:11,iSTATE:00";
  attribute SOFT_HLUTNM of \ack_in_t_i_1__1\ : label is "soft_lutpair2";
begin
  E(0) <= \^e\(0);
  SR(0) <= \^sr\(0);
  out_stream_TREADY_int_regslice <= \^out_stream_tready_int_regslice\;
  out_stream_TVALID <= \^out_stream_tvalid\;
\FSM_sequential_state[0]_i_1__1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFF7F55"
    )
        port map (
      I0 => \state__0\(1),
      I1 => Q(4),
      I2 => \^out_stream_tready_int_regslice\,
      I3 => \state__0\(0),
      I4 => out_stream_TREADY,
      O => \next__0\(0)
    );
\FSM_sequential_state[1]_i_1__2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F777C000"
    )
        port map (
      I0 => out_stream_TREADY,
      I1 => \state__0\(0),
      I2 => Q(4),
      I3 => \^out_stream_tready_int_regslice\,
      I4 => \state__0\(1),
      O => \next__0\(1)
    );
\FSM_sequential_state_reg[0]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \next__0\(0),
      Q => \state__0\(0),
      S => \^sr\(0)
    );
\FSM_sequential_state_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \next__0\(1),
      Q => \state__0\(1),
      R => \^sr\(0)
    );
ack_in_t_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => ap_rst_n,
      O => \^sr\(0)
    );
\ack_in_t_i_1__1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"8CFFEECC"
    )
        port map (
      I0 => out_stream_TREADY,
      I1 => \^out_stream_tready_int_regslice\,
      I2 => Q(4),
      I3 => \state__0\(1),
      I4 => \state__0\(0),
      O => \ack_in_t_i_1__1_n_0\
    );
ack_in_t_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \ack_in_t_i_1__1_n_0\,
      Q => \^out_stream_tready_int_regslice\,
      R => \^sr\(0)
    );
\ap_CS_fsm[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"88B8"
    )
        port map (
      I0 => \ap_CS_fsm[0]_i_2_n_0\,
      I1 => Q(5),
      I2 => Q(0),
      I3 => \ap_CS_fsm_reg[0]\(0),
      O => D(0)
    );
\ap_CS_fsm[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8FFF0F0F88FF0000"
    )
        port map (
      I0 => \state__0\(0),
      I1 => out_stream_TREADY,
      I2 => \ap_CS_fsm_reg[0]\(0),
      I3 => \state__0\(1),
      I4 => \^out_stream_tready_int_regslice\,
      I5 => Q(0),
      O => \ap_CS_fsm[0]_i_2_n_0\
    );
\ap_CS_fsm[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"DC"
    )
        port map (
      I0 => \^out_stream_tready_int_regslice\,
      I1 => Q(3),
      I2 => Q(4),
      O => D(1)
    );
\ap_CS_fsm[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFF7000FF00FF00"
    )
        port map (
      I0 => \state__0\(0),
      I1 => out_stream_TREADY,
      I2 => \state__0\(1),
      I3 => Q(5),
      I4 => Q(4),
      I5 => \^out_stream_tready_int_regslice\,
      O => D(2)
    );
\data_p1[0]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EF40"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \data_p2_reg_n_0_[0]\,
      I2 => \state__0\(1),
      I3 => \data_p2_reg[26]_0\(0),
      O => \data_p1[0]_i_1__0_n_0\
    );
\data_p1[10]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EF40"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \data_p2_reg_n_0_[10]\,
      I2 => \state__0\(1),
      I3 => \data_p2_reg[26]_0\(10),
      O => \data_p1[10]_i_1_n_0\
    );
\data_p1[11]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EF40"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \data_p2_reg_n_0_[11]\,
      I2 => \state__0\(1),
      I3 => \data_p2_reg[26]_0\(11),
      O => \data_p1[11]_i_1_n_0\
    );
\data_p1[12]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EF40"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \data_p2_reg_n_0_[12]\,
      I2 => \state__0\(1),
      I3 => \data_p2_reg[26]_0\(12),
      O => \data_p1[12]_i_1_n_0\
    );
\data_p1[13]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EF40"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \data_p2_reg_n_0_[13]\,
      I2 => \state__0\(1),
      I3 => \data_p2_reg[26]_0\(13),
      O => \data_p1[13]_i_1_n_0\
    );
\data_p1[14]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EF40"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \data_p2_reg_n_0_[14]\,
      I2 => \state__0\(1),
      I3 => \data_p2_reg[26]_0\(14),
      O => \data_p1[14]_i_1_n_0\
    );
\data_p1[15]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EF40"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \data_p2_reg_n_0_[15]\,
      I2 => \state__0\(1),
      I3 => \data_p2_reg[26]_0\(15),
      O => \data_p1[15]_i_1_n_0\
    );
\data_p1[16]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EF40"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \data_p2_reg_n_0_[16]\,
      I2 => \state__0\(1),
      I3 => \data_p2_reg[26]_0\(16),
      O => \data_p1[16]_i_1_n_0\
    );
\data_p1[17]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EF40"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \data_p2_reg_n_0_[17]\,
      I2 => \state__0\(1),
      I3 => \data_p2_reg[26]_0\(17),
      O => \data_p1[17]_i_1_n_0\
    );
\data_p1[18]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EF40"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \data_p2_reg_n_0_[18]\,
      I2 => \state__0\(1),
      I3 => \data_p2_reg[26]_0\(18),
      O => \data_p1[18]_i_1_n_0\
    );
\data_p1[19]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EF40"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \data_p2_reg_n_0_[19]\,
      I2 => \state__0\(1),
      I3 => \data_p2_reg[26]_0\(19),
      O => \data_p1[19]_i_1_n_0\
    );
\data_p1[1]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EF40"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \data_p2_reg_n_0_[1]\,
      I2 => \state__0\(1),
      I3 => \data_p2_reg[26]_0\(1),
      O => \data_p1[1]_i_1__0_n_0\
    );
\data_p1[20]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EF40"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \data_p2_reg_n_0_[20]\,
      I2 => \state__0\(1),
      I3 => \data_p2_reg[26]_0\(20),
      O => \data_p1[20]_i_1_n_0\
    );
\data_p1[21]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EF40"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \data_p2_reg_n_0_[21]\,
      I2 => \state__0\(1),
      I3 => \data_p2_reg[26]_0\(21),
      O => \data_p1[21]_i_1_n_0\
    );
\data_p1[22]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EF40"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \data_p2_reg_n_0_[22]\,
      I2 => \state__0\(1),
      I3 => \data_p2_reg[26]_0\(22),
      O => \data_p1[22]_i_1_n_0\
    );
\data_p1[23]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EF40"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \data_p2_reg_n_0_[23]\,
      I2 => \state__0\(1),
      I3 => \data_p2_reg[26]_0\(23),
      O => \data_p1[23]_i_1_n_0\
    );
\data_p1[24]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EF40"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \data_p2_reg_n_0_[24]\,
      I2 => \state__0\(1),
      I3 => \data_p2_reg[26]_0\(24),
      O => \data_p1[24]_i_1_n_0\
    );
\data_p1[25]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EF40"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \data_p2_reg_n_0_[25]\,
      I2 => \state__0\(1),
      I3 => \data_p2_reg[26]_0\(25),
      O => \data_p1[25]_i_1_n_0\
    );
\data_p1[2]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EF40"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \data_p2_reg_n_0_[2]\,
      I2 => \state__0\(1),
      I3 => \data_p2_reg[26]_0\(2),
      O => \data_p1[2]_i_1__0_n_0\
    );
\data_p1[31]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A222C000"
    )
        port map (
      I0 => out_stream_TREADY,
      I1 => \state__0\(0),
      I2 => Q(4),
      I3 => \^out_stream_tready_int_regslice\,
      I4 => \state__0\(1),
      O => load_p1
    );
\data_p1[31]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EF40"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \data_p2_reg_n_0_[26]\,
      I2 => \state__0\(1),
      I3 => \data_p2_reg[26]_0\(26),
      O => \data_p1[31]_i_2_n_0\
    );
\data_p1[3]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EF40"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \data_p2_reg_n_0_[3]\,
      I2 => \state__0\(1),
      I3 => \data_p2_reg[26]_0\(3),
      O => \data_p1[3]_i_1__0_n_0\
    );
\data_p1[4]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EF40"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \data_p2_reg_n_0_[4]\,
      I2 => \state__0\(1),
      I3 => \data_p2_reg[26]_0\(4),
      O => \data_p1[4]_i_1__0_n_0\
    );
\data_p1[5]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EF40"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \data_p2_reg_n_0_[5]\,
      I2 => \state__0\(1),
      I3 => \data_p2_reg[26]_0\(5),
      O => \data_p1[5]_i_1__0_n_0\
    );
\data_p1[6]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EF40"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \data_p2_reg_n_0_[6]\,
      I2 => \state__0\(1),
      I3 => \data_p2_reg[26]_0\(6),
      O => \data_p1[6]_i_1_n_0\
    );
\data_p1[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EF40"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \data_p2_reg_n_0_[7]\,
      I2 => \state__0\(1),
      I3 => \data_p2_reg[26]_0\(7),
      O => \data_p1[7]_i_1_n_0\
    );
\data_p1[8]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EF40"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \data_p2_reg_n_0_[8]\,
      I2 => \state__0\(1),
      I3 => \data_p2_reg[26]_0\(8),
      O => \data_p1[8]_i_1_n_0\
    );
\data_p1[9]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EF40"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \data_p2_reg_n_0_[9]\,
      I2 => \state__0\(1),
      I3 => \data_p2_reg[26]_0\(9),
      O => \data_p1[9]_i_1_n_0\
    );
\data_p1_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[0]_i_1__0_n_0\,
      Q => out_stream_TDATA(0),
      R => '0'
    );
\data_p1_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[10]_i_1_n_0\,
      Q => out_stream_TDATA(10),
      R => '0'
    );
\data_p1_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[11]_i_1_n_0\,
      Q => out_stream_TDATA(11),
      R => '0'
    );
\data_p1_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[12]_i_1_n_0\,
      Q => out_stream_TDATA(12),
      R => '0'
    );
\data_p1_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[13]_i_1_n_0\,
      Q => out_stream_TDATA(13),
      R => '0'
    );
\data_p1_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[14]_i_1_n_0\,
      Q => out_stream_TDATA(14),
      R => '0'
    );
\data_p1_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[15]_i_1_n_0\,
      Q => out_stream_TDATA(15),
      R => '0'
    );
\data_p1_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[16]_i_1_n_0\,
      Q => out_stream_TDATA(16),
      R => '0'
    );
\data_p1_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[17]_i_1_n_0\,
      Q => out_stream_TDATA(17),
      R => '0'
    );
\data_p1_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[18]_i_1_n_0\,
      Q => out_stream_TDATA(18),
      R => '0'
    );
\data_p1_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[19]_i_1_n_0\,
      Q => out_stream_TDATA(19),
      R => '0'
    );
\data_p1_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[1]_i_1__0_n_0\,
      Q => out_stream_TDATA(1),
      R => '0'
    );
\data_p1_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[20]_i_1_n_0\,
      Q => out_stream_TDATA(20),
      R => '0'
    );
\data_p1_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[21]_i_1_n_0\,
      Q => out_stream_TDATA(21),
      R => '0'
    );
\data_p1_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[22]_i_1_n_0\,
      Q => out_stream_TDATA(22),
      R => '0'
    );
\data_p1_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[23]_i_1_n_0\,
      Q => out_stream_TDATA(23),
      R => '0'
    );
\data_p1_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[24]_i_1_n_0\,
      Q => out_stream_TDATA(24),
      R => '0'
    );
\data_p1_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[25]_i_1_n_0\,
      Q => out_stream_TDATA(25),
      R => '0'
    );
\data_p1_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[2]_i_1__0_n_0\,
      Q => out_stream_TDATA(2),
      R => '0'
    );
\data_p1_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[31]_i_2_n_0\,
      Q => out_stream_TDATA(26),
      R => '0'
    );
\data_p1_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[3]_i_1__0_n_0\,
      Q => out_stream_TDATA(3),
      R => '0'
    );
\data_p1_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[4]_i_1__0_n_0\,
      Q => out_stream_TDATA(4),
      R => '0'
    );
\data_p1_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[5]_i_1__0_n_0\,
      Q => out_stream_TDATA(5),
      R => '0'
    );
\data_p1_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[6]_i_1_n_0\,
      Q => out_stream_TDATA(6),
      R => '0'
    );
\data_p1_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[7]_i_1_n_0\,
      Q => out_stream_TDATA(7),
      R => '0'
    );
\data_p1_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[8]_i_1_n_0\,
      Q => out_stream_TDATA(8),
      R => '0'
    );
\data_p1_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[9]_i_1_n_0\,
      Q => out_stream_TDATA(9),
      R => '0'
    );
\data_p2[26]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(4),
      I1 => \^out_stream_tready_int_regslice\,
      O => \^e\(0)
    );
\data_p2_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \^e\(0),
      D => \data_p2_reg[26]_0\(0),
      Q => \data_p2_reg_n_0_[0]\,
      R => '0'
    );
\data_p2_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \^e\(0),
      D => \data_p2_reg[26]_0\(10),
      Q => \data_p2_reg_n_0_[10]\,
      R => '0'
    );
\data_p2_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \^e\(0),
      D => \data_p2_reg[26]_0\(11),
      Q => \data_p2_reg_n_0_[11]\,
      R => '0'
    );
\data_p2_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \^e\(0),
      D => \data_p2_reg[26]_0\(12),
      Q => \data_p2_reg_n_0_[12]\,
      R => '0'
    );
\data_p2_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \^e\(0),
      D => \data_p2_reg[26]_0\(13),
      Q => \data_p2_reg_n_0_[13]\,
      R => '0'
    );
\data_p2_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \^e\(0),
      D => \data_p2_reg[26]_0\(14),
      Q => \data_p2_reg_n_0_[14]\,
      R => '0'
    );
\data_p2_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \^e\(0),
      D => \data_p2_reg[26]_0\(15),
      Q => \data_p2_reg_n_0_[15]\,
      R => '0'
    );
\data_p2_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \^e\(0),
      D => \data_p2_reg[26]_0\(16),
      Q => \data_p2_reg_n_0_[16]\,
      R => '0'
    );
\data_p2_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \^e\(0),
      D => \data_p2_reg[26]_0\(17),
      Q => \data_p2_reg_n_0_[17]\,
      R => '0'
    );
\data_p2_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \^e\(0),
      D => \data_p2_reg[26]_0\(18),
      Q => \data_p2_reg_n_0_[18]\,
      R => '0'
    );
\data_p2_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \^e\(0),
      D => \data_p2_reg[26]_0\(19),
      Q => \data_p2_reg_n_0_[19]\,
      R => '0'
    );
\data_p2_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \^e\(0),
      D => \data_p2_reg[26]_0\(1),
      Q => \data_p2_reg_n_0_[1]\,
      R => '0'
    );
\data_p2_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \^e\(0),
      D => \data_p2_reg[26]_0\(20),
      Q => \data_p2_reg_n_0_[20]\,
      R => '0'
    );
\data_p2_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \^e\(0),
      D => \data_p2_reg[26]_0\(21),
      Q => \data_p2_reg_n_0_[21]\,
      R => '0'
    );
\data_p2_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \^e\(0),
      D => \data_p2_reg[26]_0\(22),
      Q => \data_p2_reg_n_0_[22]\,
      R => '0'
    );
\data_p2_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \^e\(0),
      D => \data_p2_reg[26]_0\(23),
      Q => \data_p2_reg_n_0_[23]\,
      R => '0'
    );
\data_p2_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \^e\(0),
      D => \data_p2_reg[26]_0\(24),
      Q => \data_p2_reg_n_0_[24]\,
      R => '0'
    );
\data_p2_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \^e\(0),
      D => \data_p2_reg[26]_0\(25),
      Q => \data_p2_reg_n_0_[25]\,
      R => '0'
    );
\data_p2_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \^e\(0),
      D => \data_p2_reg[26]_0\(26),
      Q => \data_p2_reg_n_0_[26]\,
      R => '0'
    );
\data_p2_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \^e\(0),
      D => \data_p2_reg[26]_0\(2),
      Q => \data_p2_reg_n_0_[2]\,
      R => '0'
    );
\data_p2_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \^e\(0),
      D => \data_p2_reg[26]_0\(3),
      Q => \data_p2_reg_n_0_[3]\,
      R => '0'
    );
\data_p2_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \^e\(0),
      D => \data_p2_reg[26]_0\(4),
      Q => \data_p2_reg_n_0_[4]\,
      R => '0'
    );
\data_p2_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \^e\(0),
      D => \data_p2_reg[26]_0\(5),
      Q => \data_p2_reg_n_0_[5]\,
      R => '0'
    );
\data_p2_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \^e\(0),
      D => \data_p2_reg[26]_0\(6),
      Q => \data_p2_reg_n_0_[6]\,
      R => '0'
    );
\data_p2_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \^e\(0),
      D => \data_p2_reg[26]_0\(7),
      Q => \data_p2_reg_n_0_[7]\,
      R => '0'
    );
\data_p2_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \^e\(0),
      D => \data_p2_reg[26]_0\(8),
      Q => \data_p2_reg_n_0_[8]\,
      R => '0'
    );
\data_p2_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \^e\(0),
      D => \data_p2_reg[26]_0\(9),
      Q => \data_p2_reg_n_0_[9]\,
      R => '0'
    );
\p_reg_reg_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFEA"
    )
        port map (
      I0 => Q(1),
      I1 => Q(4),
      I2 => \^out_stream_tready_int_regslice\,
      I3 => Q(3),
      I4 => Q(2),
      O => grp_fu_563_ce
    );
\state[0]_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F444CCCC"
    )
        port map (
      I0 => out_stream_TREADY,
      I1 => \^out_stream_tvalid\,
      I2 => \^out_stream_tready_int_regslice\,
      I3 => Q(4),
      I4 => state(1),
      O => \state[0]_i_1__0_n_0\
    );
\state[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AEEEFFFF"
    )
        port map (
      I0 => out_stream_TREADY,
      I1 => state(1),
      I2 => \^out_stream_tready_int_regslice\,
      I3 => Q(4),
      I4 => \^out_stream_tvalid\,
      O => \state[1]_i_1_n_0\
    );
\state_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \state[0]_i_1__0_n_0\,
      Q => \^out_stream_tvalid\,
      R => \^sr\(0)
    );
\state_reg[1]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \state[1]_i_1_n_0\,
      Q => state(1),
      S => \^sr\(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_1_fir_filter_0_1_fir_filter_regslice_both__parameterized0\ is
  port (
    out_stream_TSTRB : out STD_LOGIC_VECTOR ( 0 to 0 );
    SR : in STD_LOGIC_VECTOR ( 0 to 0 );
    ap_clk : in STD_LOGIC;
    out_stream_TREADY : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 0 to 0 );
    out_stream_TREADY_int_regslice : in STD_LOGIC;
    E : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_1_fir_filter_0_1_fir_filter_regslice_both__parameterized0\ : entity is "fir_filter_regslice_both";
end \design_1_fir_filter_0_1_fir_filter_regslice_both__parameterized0\;

architecture STRUCTURE of \design_1_fir_filter_0_1_fir_filter_regslice_both__parameterized0\ is
  signal \ack_in_t_i_1__2_n_0\ : STD_LOGIC;
  signal ack_in_t_reg_n_0 : STD_LOGIC;
  signal \data_p1[3]_i_1_n_0\ : STD_LOGIC;
  signal data_p2 : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \data_p2[3]_i_1_n_0\ : STD_LOGIC;
  signal \next__0\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \^out_stream_tstrb\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \state__0\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[0]\ : label is "ZERO:01,TWO:10,ONE:11,iSTATE:00";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[1]\ : label is "ZERO:01,TWO:10,ONE:11,iSTATE:00";
begin
  out_stream_TSTRB(0) <= \^out_stream_tstrb\(0);
\FSM_sequential_state[0]_i_1__2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFAAFFFF"
    )
        port map (
      I0 => out_stream_TREADY,
      I1 => Q(0),
      I2 => out_stream_TREADY_int_regslice,
      I3 => \state__0\(0),
      I4 => \state__0\(1),
      O => \next__0\(0)
    );
\FSM_sequential_state[1]_i_1__3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FC4C4C4CCC4C4C4C"
    )
        port map (
      I0 => out_stream_TREADY,
      I1 => \state__0\(1),
      I2 => \state__0\(0),
      I3 => Q(0),
      I4 => out_stream_TREADY_int_regslice,
      I5 => ack_in_t_reg_n_0,
      O => \next__0\(1)
    );
\FSM_sequential_state_reg[0]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \next__0\(0),
      Q => \state__0\(0),
      S => SR(0)
    );
\FSM_sequential_state_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \next__0\(1),
      Q => \state__0\(1),
      R => SR(0)
    );
\ack_in_t_i_1__2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BFFFFFFF00FFAA00"
    )
        port map (
      I0 => out_stream_TREADY,
      I1 => out_stream_TREADY_int_regslice,
      I2 => Q(0),
      I3 => \state__0\(1),
      I4 => \state__0\(0),
      I5 => ack_in_t_reg_n_0,
      O => \ack_in_t_i_1__2_n_0\
    );
ack_in_t_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \ack_in_t_i_1__2_n_0\,
      Q => ack_in_t_reg_n_0,
      R => SR(0)
    );
\data_p1[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFBFBFCF008080"
    )
        port map (
      I0 => data_p2(3),
      I1 => out_stream_TREADY,
      I2 => \state__0\(1),
      I3 => E(0),
      I4 => \state__0\(0),
      I5 => \^out_stream_tstrb\(0),
      O => \data_p1[3]_i_1_n_0\
    );
\data_p1_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \data_p1[3]_i_1_n_0\,
      Q => \^out_stream_tstrb\(0),
      R => '0'
    );
\data_p2[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FF80"
    )
        port map (
      I0 => ack_in_t_reg_n_0,
      I1 => Q(0),
      I2 => out_stream_TREADY_int_regslice,
      I3 => data_p2(3),
      O => \data_p2[3]_i_1_n_0\
    );
\data_p2_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \data_p2[3]_i_1_n_0\,
      Q => data_p2(3),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_1_fir_filter_0_1_fir_filter_regslice_both__parameterized1\ is
  port (
    \data_p1_reg[0]_0\ : out STD_LOGIC;
    SR : in STD_LOGIC_VECTOR ( 0 to 0 );
    ap_clk : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 0 to 0 );
    ack_in_t_reg_0 : in STD_LOGIC_VECTOR ( 0 to 0 );
    in_stream_TVALID : in STD_LOGIC;
    in_stream_TLAST : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_1_fir_filter_0_1_fir_filter_regslice_both__parameterized1\ : entity is "fir_filter_regslice_both";
end \design_1_fir_filter_0_1_fir_filter_regslice_both__parameterized1\;

architecture STRUCTURE of \design_1_fir_filter_0_1_fir_filter_regslice_both__parameterized1\ is
  signal \ack_in_t_i_1__0_n_0\ : STD_LOGIC;
  signal ack_in_t_reg_n_0 : STD_LOGIC;
  signal \data_p1[0]_i_1__1_n_0\ : STD_LOGIC;
  signal \^data_p1_reg[0]_0\ : STD_LOGIC;
  signal data_p2 : STD_LOGIC;
  signal \data_p2[0]_i_1_n_0\ : STD_LOGIC;
  signal load_p1 : STD_LOGIC;
  signal \next__0\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \state__0\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_sequential_state[0]_i_1__0\ : label is "soft_lutpair1";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[0]\ : label is "ZERO:01,TWO:10,ONE:11,iSTATE:00";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[1]\ : label is "ZERO:01,TWO:10,ONE:11,iSTATE:00";
  attribute SOFT_HLUTNM of \data_p1[0]_i_2\ : label is "soft_lutpair1";
begin
  \data_p1_reg[0]_0\ <= \^data_p1_reg[0]_0\;
\FSM_sequential_state[0]_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"88F8FFFF"
    )
        port map (
      I0 => Q(0),
      I1 => ack_in_t_reg_0(0),
      I2 => \state__0\(0),
      I3 => in_stream_TVALID,
      I4 => \state__0\(1),
      O => \next__0\(0)
    );
\FSM_sequential_state[1]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFF07070F0F0F0F0"
    )
        port map (
      I0 => Q(0),
      I1 => ack_in_t_reg_0(0),
      I2 => \state__0\(1),
      I3 => ack_in_t_reg_n_0,
      I4 => in_stream_TVALID,
      I5 => \state__0\(0),
      O => \next__0\(1)
    );
\FSM_sequential_state_reg[0]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \next__0\(0),
      Q => \state__0\(0),
      S => SR(0)
    );
\FSM_sequential_state_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \next__0\(1),
      Q => \state__0\(1),
      R => SR(0)
    );
\ack_in_t_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"D5FFFFFF00FFC000"
    )
        port map (
      I0 => in_stream_TVALID,
      I1 => ack_in_t_reg_0(0),
      I2 => Q(0),
      I3 => \state__0\(1),
      I4 => \state__0\(0),
      I5 => ack_in_t_reg_n_0,
      O => \ack_in_t_i_1__0_n_0\
    );
ack_in_t_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \ack_in_t_i_1__0_n_0\,
      Q => ack_in_t_reg_n_0,
      R => SR(0)
    );
\data_p1[0]_i_1__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FB08FFFFFB080000"
    )
        port map (
      I0 => data_p2,
      I1 => \state__0\(1),
      I2 => \state__0\(0),
      I3 => in_stream_TLAST(0),
      I4 => load_p1,
      I5 => \^data_p1_reg[0]_0\,
      O => \data_p1[0]_i_1__1_n_0\
    );
\data_p1[0]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"8F008080"
    )
        port map (
      I0 => ack_in_t_reg_0(0),
      I1 => Q(0),
      I2 => \state__0\(1),
      I3 => in_stream_TVALID,
      I4 => \state__0\(0),
      O => load_p1
    );
\data_p1_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \data_p1[0]_i_1__1_n_0\,
      Q => \^data_p1_reg[0]_0\,
      R => '0'
    );
\data_p2[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"BF80"
    )
        port map (
      I0 => in_stream_TLAST(0),
      I1 => in_stream_TVALID,
      I2 => ack_in_t_reg_n_0,
      I3 => data_p2,
      O => \data_p2[0]_i_1_n_0\
    );
\data_p2_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \data_p2[0]_i_1_n_0\,
      Q => data_p2,
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_1_fir_filter_0_1_fir_filter_regslice_both__parameterized1_1\ is
  port (
    out_stream_TLAST : out STD_LOGIC_VECTOR ( 0 to 0 );
    SR : in STD_LOGIC_VECTOR ( 0 to 0 );
    ap_clk : in STD_LOGIC;
    out_stream_TREADY : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 0 to 0 );
    out_stream_TREADY_int_regslice : in STD_LOGIC;
    curr_pkt_last_reg_574 : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_1_fir_filter_0_1_fir_filter_regslice_both__parameterized1_1\ : entity is "fir_filter_regslice_both";
end \design_1_fir_filter_0_1_fir_filter_regslice_both__parameterized1_1\;

architecture STRUCTURE of \design_1_fir_filter_0_1_fir_filter_regslice_both__parameterized1_1\ is
  signal \ack_in_t_i_1__3_n_0\ : STD_LOGIC;
  signal ack_in_t_reg_n_0 : STD_LOGIC;
  signal \data_p1[0]_i_1__2_n_0\ : STD_LOGIC;
  signal data_p2 : STD_LOGIC;
  signal \data_p2[0]_i_1__0_n_0\ : STD_LOGIC;
  signal load_p1 : STD_LOGIC;
  signal \next__0\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \^out_stream_tlast\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \state__0\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_sequential_state[0]_i_1__3\ : label is "soft_lutpair3";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[0]\ : label is "ZERO:01,TWO:10,ONE:11,iSTATE:00";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[1]\ : label is "ZERO:01,TWO:10,ONE:11,iSTATE:00";
  attribute SOFT_HLUTNM of \data_p1[0]_i_2__0\ : label is "soft_lutpair3";
begin
  out_stream_TLAST(0) <= \^out_stream_tlast\(0);
\FSM_sequential_state[0]_i_1__3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFAAFFFF"
    )
        port map (
      I0 => out_stream_TREADY,
      I1 => Q(0),
      I2 => out_stream_TREADY_int_regslice,
      I3 => \state__0\(0),
      I4 => \state__0\(1),
      O => \next__0\(0)
    );
\FSM_sequential_state[1]_i_1__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FC444444CCCCCCCC"
    )
        port map (
      I0 => out_stream_TREADY,
      I1 => \state__0\(1),
      I2 => ack_in_t_reg_n_0,
      I3 => Q(0),
      I4 => out_stream_TREADY_int_regslice,
      I5 => \state__0\(0),
      O => \next__0\(1)
    );
\FSM_sequential_state_reg[0]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \next__0\(0),
      Q => \state__0\(0),
      S => SR(0)
    );
\FSM_sequential_state_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \next__0\(1),
      Q => \state__0\(1),
      R => SR(0)
    );
\ack_in_t_i_1__3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BFFFFFFF00FFAA00"
    )
        port map (
      I0 => out_stream_TREADY,
      I1 => out_stream_TREADY_int_regslice,
      I2 => Q(0),
      I3 => \state__0\(1),
      I4 => \state__0\(0),
      I5 => ack_in_t_reg_n_0,
      O => \ack_in_t_i_1__3_n_0\
    );
ack_in_t_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \ack_in_t_i_1__3_n_0\,
      Q => ack_in_t_reg_n_0,
      R => SR(0)
    );
\data_p1[0]_i_1__2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EF40FFFFEF400000"
    )
        port map (
      I0 => \state__0\(0),
      I1 => data_p2,
      I2 => \state__0\(1),
      I3 => curr_pkt_last_reg_574,
      I4 => load_p1,
      I5 => \^out_stream_tlast\(0),
      O => \data_p1[0]_i_1__2_n_0\
    );
\data_p1[0]_i_2__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B0008888"
    )
        port map (
      I0 => out_stream_TREADY,
      I1 => \state__0\(1),
      I2 => out_stream_TREADY_int_regslice,
      I3 => Q(0),
      I4 => \state__0\(0),
      O => load_p1
    );
\data_p1_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \data_p1[0]_i_1__2_n_0\,
      Q => \^out_stream_tlast\(0),
      R => '0'
    );
\data_p2[0]_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFF8000"
    )
        port map (
      I0 => curr_pkt_last_reg_574,
      I1 => out_stream_TREADY_int_regslice,
      I2 => Q(0),
      I3 => ack_in_t_reg_n_0,
      I4 => data_p2,
      O => \data_p2[0]_i_1__0_n_0\
    );
\data_p2_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \data_p2[0]_i_1__0_n_0\,
      Q => data_p2,
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_fir_filter_0_1_fir_filter_am_addmul_16s_16s_7ns_25_4_1 is
  port (
    PCOUT : out STD_LOGIC_VECTOR ( 47 downto 0 );
    Q : in STD_LOGIC_VECTOR ( 0 to 0 );
    grp_fu_533_ce : in STD_LOGIC;
    ap_clk : in STD_LOGIC;
    p_reg_reg : in STD_LOGIC_VECTOR ( 5 downto 0 );
    p_reg_reg_0 : in STD_LOGIC_VECTOR ( 5 downto 0 )
  );
end design_1_fir_filter_0_1_fir_filter_am_addmul_16s_16s_7ns_25_4_1;

architecture STRUCTURE of design_1_fir_filter_0_1_fir_filter_am_addmul_16s_16s_7ns_25_4_1 is
begin
fir_filter_am_addmul_16s_16s_7ns_25_4_1_DSP48_0_U: entity work.design_1_fir_filter_0_1_fir_filter_am_addmul_16s_16s_7ns_25_4_1_DSP48_0
     port map (
      PCOUT(47 downto 0) => PCOUT(47 downto 0),
      Q(0) => Q(0),
      ap_clk => ap_clk,
      grp_fu_533_ce => grp_fu_533_ce,
      p_reg_reg_0(5 downto 0) => p_reg_reg(5 downto 0),
      p_reg_reg_1(5 downto 0) => p_reg_reg_0(5 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_21s_25_4_1 is
  port (
    P : out STD_LOGIC_VECTOR ( 24 downto 0 );
    Q : in STD_LOGIC_VECTOR ( 1 downto 0 );
    ap_clk : in STD_LOGIC;
    p_reg_reg : in STD_LOGIC_VECTOR ( 5 downto 0 );
    p_reg_reg_0 : in STD_LOGIC_VECTOR ( 5 downto 0 );
    \p_reg_reg_i_4__0\ : in STD_LOGIC_VECTOR ( 5 downto 0 );
    \p_reg_reg_i_4__0_0\ : in STD_LOGIC_VECTOR ( 5 downto 0 )
  );
end design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_21s_25_4_1;

architecture STRUCTURE of design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_21s_25_4_1 is
begin
fir_filter_ama_addmuladd_16s_16s_7ns_21s_25_4_1_DSP48_0_U: entity work.design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_21s_25_4_1_DSP48_0
     port map (
      P(24 downto 0) => P(24 downto 0),
      Q(1 downto 0) => Q(1 downto 0),
      ap_clk => ap_clk,
      p_reg_reg_0(5 downto 0) => p_reg_reg(5 downto 0),
      p_reg_reg_1(5 downto 0) => p_reg_reg_0(5 downto 0),
      \p_reg_reg_i_4__0_0\(5 downto 0) => \p_reg_reg_i_4__0\(5 downto 0),
      \p_reg_reg_i_4__0_1\(5 downto 0) => \p_reg_reg_i_4__0_0\(5 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_25s_25_4_1 is
  port (
    D : out STD_LOGIC_VECTOR ( 24 downto 0 );
    Q : in STD_LOGIC_VECTOR ( 1 downto 0 );
    ap_clk : in STD_LOGIC;
    p_reg_reg : in STD_LOGIC_VECTOR ( 5 downto 0 );
    p_reg_reg_0 : in STD_LOGIC_VECTOR ( 5 downto 0 );
    PCOUT : in STD_LOGIC_VECTOR ( 47 downto 0 );
    \add_ln32_4_reg_634_reg[23]\ : in STD_LOGIC_VECTOR ( 10 downto 0 )
  );
end design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_25s_25_4_1;

architecture STRUCTURE of design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_25s_25_4_1 is
begin
fir_filter_ama_addmuladd_16s_16s_7ns_25s_25_4_1_DSP48_0_U: entity work.design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_25s_25_4_1_DSP48_0
     port map (
      D(24 downto 0) => D(24 downto 0),
      PCOUT(47 downto 0) => PCOUT(47 downto 0),
      Q(1 downto 0) => Q(1 downto 0),
      \add_ln32_4_reg_634_reg[23]\(10 downto 0) => \add_ln32_4_reg_634_reg[23]\(10 downto 0),
      ap_clk => ap_clk,
      p_reg_reg_0(5 downto 0) => p_reg_reg(5 downto 0),
      p_reg_reg_1(5 downto 0) => p_reg_reg_0(5 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_fir_filter_0_1_fir_filter_ama_addmuladd_17s_17s_8ns_25s_26_4_1 is
  port (
    p_reg_reg : out STD_LOGIC_VECTOR ( 26 downto 0 );
    grp_fu_563_ce : in STD_LOGIC;
    ap_clk : in STD_LOGIC;
    P : in STD_LOGIC_VECTOR ( 24 downto 0 );
    Q : in STD_LOGIC_VECTOR ( 24 downto 0 );
    p_reg_reg_0 : in STD_LOGIC_VECTOR ( 5 downto 0 );
    p_reg_reg_1 : in STD_LOGIC_VECTOR ( 5 downto 0 );
    p_reg_reg_2 : in STD_LOGIC_VECTOR ( 5 downto 0 );
    p_reg_reg_3 : in STD_LOGIC_VECTOR ( 5 downto 0 )
  );
end design_1_fir_filter_0_1_fir_filter_ama_addmuladd_17s_17s_8ns_25s_26_4_1;

architecture STRUCTURE of design_1_fir_filter_0_1_fir_filter_ama_addmuladd_17s_17s_8ns_25s_26_4_1 is
begin
fir_filter_ama_addmuladd_17s_17s_8ns_25s_26_4_1_DSP48_0_U: entity work.design_1_fir_filter_0_1_fir_filter_ama_addmuladd_17s_17s_8ns_25s_26_4_1_DSP48_0
     port map (
      P(24 downto 0) => P(24 downto 0),
      Q(24 downto 0) => Q(24 downto 0),
      ap_clk => ap_clk,
      grp_fu_563_ce => grp_fu_563_ce,
      p_reg_reg_0(26 downto 0) => p_reg_reg(26 downto 0),
      p_reg_reg_1(5 downto 0) => p_reg_reg_0(5 downto 0),
      p_reg_reg_2(5 downto 0) => p_reg_reg_1(5 downto 0),
      p_reg_reg_3(5 downto 0) => p_reg_reg_2(5 downto 0),
      p_reg_reg_4(5 downto 0) => p_reg_reg_3(5 downto 0)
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
    in_stream_TDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    in_stream_TVALID : in STD_LOGIC;
    in_stream_TREADY : out STD_LOGIC;
    in_stream_TKEEP : in STD_LOGIC_VECTOR ( 3 downto 0 );
    in_stream_TSTRB : in STD_LOGIC_VECTOR ( 3 downto 0 );
    in_stream_TLAST : in STD_LOGIC_VECTOR ( 0 to 0 );
    out_stream_TDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    out_stream_TVALID : out STD_LOGIC;
    out_stream_TREADY : in STD_LOGIC;
    out_stream_TKEEP : out STD_LOGIC_VECTOR ( 3 downto 0 );
    out_stream_TSTRB : out STD_LOGIC_VECTOR ( 3 downto 0 );
    out_stream_TLAST : out STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ap_ST_fsm_state1 : string;
  attribute ap_ST_fsm_state1 of design_1_fir_filter_0_1_fir_filter : entity is "7'b0000001";
  attribute ap_ST_fsm_state2 : string;
  attribute ap_ST_fsm_state2 of design_1_fir_filter_0_1_fir_filter : entity is "7'b0000010";
  attribute ap_ST_fsm_state3 : string;
  attribute ap_ST_fsm_state3 of design_1_fir_filter_0_1_fir_filter : entity is "7'b0000100";
  attribute ap_ST_fsm_state4 : string;
  attribute ap_ST_fsm_state4 of design_1_fir_filter_0_1_fir_filter : entity is "7'b0001000";
  attribute ap_ST_fsm_state5 : string;
  attribute ap_ST_fsm_state5 of design_1_fir_filter_0_1_fir_filter : entity is "7'b0010000";
  attribute ap_ST_fsm_state6 : string;
  attribute ap_ST_fsm_state6 of design_1_fir_filter_0_1_fir_filter : entity is "7'b0100000";
  attribute ap_ST_fsm_state7 : string;
  attribute ap_ST_fsm_state7 of design_1_fir_filter_0_1_fir_filter : entity is "7'b1000000";
  attribute hls_module : string;
  attribute hls_module of design_1_fir_filter_0_1_fir_filter : entity is "yes";
end design_1_fir_filter_0_1_fir_filter;

architecture STRUCTURE of design_1_fir_filter_0_1_fir_filter is
  signal add_ln32_3_fu_499_p2 : STD_LOGIC_VECTOR ( 22 downto 13 );
  signal \add_ln32_3_reg_624[12]_i_2_n_0\ : STD_LOGIC;
  signal \add_ln32_3_reg_624[12]_i_3_n_0\ : STD_LOGIC;
  signal \add_ln32_3_reg_624[12]_i_4_n_0\ : STD_LOGIC;
  signal \add_ln32_3_reg_624[12]_i_5_n_0\ : STD_LOGIC;
  signal \add_ln32_3_reg_624[12]_i_6_n_0\ : STD_LOGIC;
  signal \add_ln32_3_reg_624[12]_i_7_n_0\ : STD_LOGIC;
  signal \add_ln32_3_reg_624[12]_i_8_n_0\ : STD_LOGIC;
  signal \add_ln32_3_reg_624[18]_i_10_n_0\ : STD_LOGIC;
  signal \add_ln32_3_reg_624[18]_i_11_n_0\ : STD_LOGIC;
  signal \add_ln32_3_reg_624[18]_i_12_n_0\ : STD_LOGIC;
  signal \add_ln32_3_reg_624[18]_i_13_n_0\ : STD_LOGIC;
  signal \add_ln32_3_reg_624[18]_i_2_n_0\ : STD_LOGIC;
  signal \add_ln32_3_reg_624[18]_i_3_n_0\ : STD_LOGIC;
  signal \add_ln32_3_reg_624[18]_i_4_n_0\ : STD_LOGIC;
  signal \add_ln32_3_reg_624[18]_i_5_n_0\ : STD_LOGIC;
  signal \add_ln32_3_reg_624[18]_i_6_n_0\ : STD_LOGIC;
  signal \add_ln32_3_reg_624[18]_i_7_n_0\ : STD_LOGIC;
  signal \add_ln32_3_reg_624[18]_i_8_n_0\ : STD_LOGIC;
  signal \add_ln32_3_reg_624[18]_i_9_n_0\ : STD_LOGIC;
  signal \add_ln32_3_reg_624[22]_i_10_n_0\ : STD_LOGIC;
  signal \add_ln32_3_reg_624[22]_i_11_n_0\ : STD_LOGIC;
  signal \add_ln32_3_reg_624[22]_i_12_n_0\ : STD_LOGIC;
  signal \add_ln32_3_reg_624[22]_i_13_n_0\ : STD_LOGIC;
  signal \add_ln32_3_reg_624[22]_i_14_n_0\ : STD_LOGIC;
  signal \add_ln32_3_reg_624[22]_i_15_n_0\ : STD_LOGIC;
  signal \add_ln32_3_reg_624[22]_i_16_n_0\ : STD_LOGIC;
  signal \add_ln32_3_reg_624[22]_i_17_n_0\ : STD_LOGIC;
  signal \add_ln32_3_reg_624[22]_i_2_n_0\ : STD_LOGIC;
  signal \add_ln32_3_reg_624[22]_i_3_n_0\ : STD_LOGIC;
  signal \add_ln32_3_reg_624[22]_i_4_n_0\ : STD_LOGIC;
  signal \add_ln32_3_reg_624[22]_i_5_n_0\ : STD_LOGIC;
  signal \add_ln32_3_reg_624[22]_i_6_n_0\ : STD_LOGIC;
  signal \add_ln32_3_reg_624[22]_i_7_n_0\ : STD_LOGIC;
  signal \add_ln32_3_reg_624[22]_i_9_n_0\ : STD_LOGIC;
  signal \add_ln32_3_reg_624_reg[12]_i_1_n_0\ : STD_LOGIC;
  signal \add_ln32_3_reg_624_reg[12]_i_1_n_1\ : STD_LOGIC;
  signal \add_ln32_3_reg_624_reg[12]_i_1_n_2\ : STD_LOGIC;
  signal \add_ln32_3_reg_624_reg[12]_i_1_n_3\ : STD_LOGIC;
  signal \add_ln32_3_reg_624_reg[12]_i_1_n_4\ : STD_LOGIC;
  signal \add_ln32_3_reg_624_reg[12]_i_1_n_5\ : STD_LOGIC;
  signal \add_ln32_3_reg_624_reg[12]_i_1_n_6\ : STD_LOGIC;
  signal \add_ln32_3_reg_624_reg[12]_i_1_n_7\ : STD_LOGIC;
  signal \add_ln32_3_reg_624_reg[18]_i_1_n_0\ : STD_LOGIC;
  signal \add_ln32_3_reg_624_reg[18]_i_1_n_1\ : STD_LOGIC;
  signal \add_ln32_3_reg_624_reg[18]_i_1_n_2\ : STD_LOGIC;
  signal \add_ln32_3_reg_624_reg[18]_i_1_n_3\ : STD_LOGIC;
  signal \add_ln32_3_reg_624_reg[22]_i_1_n_1\ : STD_LOGIC;
  signal \add_ln32_3_reg_624_reg[22]_i_1_n_2\ : STD_LOGIC;
  signal \add_ln32_3_reg_624_reg[22]_i_1_n_3\ : STD_LOGIC;
  signal \add_ln32_3_reg_624_reg[22]_i_8_n_2\ : STD_LOGIC;
  signal \add_ln32_3_reg_624_reg[22]_i_8_n_3\ : STD_LOGIC;
  signal \add_ln32_3_reg_624_reg[22]_i_8_n_6\ : STD_LOGIC;
  signal \add_ln32_3_reg_624_reg[22]_i_8_n_7\ : STD_LOGIC;
  signal \add_ln32_3_reg_624_reg_n_0_[12]\ : STD_LOGIC;
  signal \add_ln32_3_reg_624_reg_n_0_[13]\ : STD_LOGIC;
  signal \add_ln32_3_reg_624_reg_n_0_[14]\ : STD_LOGIC;
  signal \add_ln32_3_reg_624_reg_n_0_[15]\ : STD_LOGIC;
  signal \add_ln32_3_reg_624_reg_n_0_[16]\ : STD_LOGIC;
  signal \add_ln32_3_reg_624_reg_n_0_[17]\ : STD_LOGIC;
  signal \add_ln32_3_reg_624_reg_n_0_[18]\ : STD_LOGIC;
  signal \add_ln32_3_reg_624_reg_n_0_[19]\ : STD_LOGIC;
  signal \add_ln32_3_reg_624_reg_n_0_[20]\ : STD_LOGIC;
  signal \add_ln32_3_reg_624_reg_n_0_[21]\ : STD_LOGIC;
  signal \add_ln32_3_reg_624_reg_n_0_[22]\ : STD_LOGIC;
  signal add_ln32_4_fu_511_p2 : STD_LOGIC_VECTOR ( 24 downto 12 );
  signal add_ln32_4_reg_634 : STD_LOGIC_VECTOR ( 24 downto 0 );
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_0 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_1 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_10 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_11 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_12 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_13 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_14 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_15 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_16 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_17 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_18 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_19 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_2 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_20 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_21 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_22 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_23 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_24 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_25 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_26 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_27 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_28 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_29 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_3 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_30 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_31 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_32 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_33 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_34 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_35 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_36 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_37 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_38 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_39 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_4 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_40 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_41 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_42 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_43 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_44 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_45 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_46 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_47 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_5 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_6 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_7 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_8 : STD_LOGIC;
  signal am_addmul_16s_16s_7ns_25_4_1_U1_n_9 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_0 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_1 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_10 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_11 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_12 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_13 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_14 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_15 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_16 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_17 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_18 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_19 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_2 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_20 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_21 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_22 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_23 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_24 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_3 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_4 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_5 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_6 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_7 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_8 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_9 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_13 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_14 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_15 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_16 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_17 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_18 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_19 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_20 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_21 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_22 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_23 : STD_LOGIC;
  signal ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_24 : STD_LOGIC;
  signal ap_CS_fsm_state1 : STD_LOGIC;
  signal ap_CS_fsm_state2 : STD_LOGIC;
  signal ap_CS_fsm_state3 : STD_LOGIC;
  signal ap_CS_fsm_state4 : STD_LOGIC;
  signal ap_CS_fsm_state5 : STD_LOGIC;
  signal ap_CS_fsm_state6 : STD_LOGIC;
  signal ap_CS_fsm_state7 : STD_LOGIC;
  signal ap_NS_fsm : STD_LOGIC_VECTOR ( 6 downto 0 );
  signal ap_rst_n_inv : STD_LOGIC;
  signal curr_pkt_last_reg_574 : STD_LOGIC;
  signal fir_filter_stream_stream_axis_0_shift_reg_1_reg : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal fir_filter_stream_stream_axis_0_shift_reg_2_reg : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal fir_filter_stream_stream_axis_0_shift_reg_3_reg : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal fir_filter_stream_stream_axis_0_shift_reg_4_load_reg_602_reg : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal fir_filter_stream_stream_axis_0_shift_reg_4_reg : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal fir_filter_stream_stream_axis_0_shift_reg_5_load_reg_590_reg : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal fir_filter_stream_stream_axis_0_shift_reg_5_reg : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal fir_filter_stream_stream_axis_0_shift_reg_6_reg : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal fir_filter_stream_stream_axis_0_shift_reg_7_reg : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal fir_filter_stream_stream_axis_0_shift_reg_8_reg : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal fir_filter_stream_stream_axis_0_shift_reg_9_reg : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal fir_filter_stream_stream_axis_0_shift_reg_reg : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal grp_fu_533_ce : STD_LOGIC;
  signal grp_fu_563_ce : STD_LOGIC;
  signal in_stream_TREADY_int_regslice : STD_LOGIC;
  signal in_stream_TVALID_int_regslice : STD_LOGIC;
  signal load_p2 : STD_LOGIC;
  signal \^out_stream_tdata\ : STD_LOGIC_VECTOR ( 30 downto 0 );
  signal out_stream_TDATA_int_regslice : STD_LOGIC_VECTOR ( 26 downto 0 );
  signal out_stream_TREADY_int_regslice : STD_LOGIC;
  signal \^out_stream_tstrb\ : STD_LOGIC_VECTOR ( 2 to 2 );
  signal p_0_in : STD_LOGIC_VECTOR ( 6 downto 0 );
  signal p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_10_fu_391_p1 : STD_LOGIC_VECTOR ( 15 downto 10 );
  signal p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_2_reg : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_3_reg : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_4_reg : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_8_reg_584_reg : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal p_shl24_fu_437_p10 : STD_LOGIC;
  signal p_shl27_fu_413_p10 : STD_LOGIC;
  signal regslice_both_in_stream_V_data_V_U_n_10 : STD_LOGIC;
  signal regslice_both_in_stream_V_data_V_U_n_5 : STD_LOGIC;
  signal regslice_both_in_stream_V_data_V_U_n_6 : STD_LOGIC;
  signal regslice_both_in_stream_V_data_V_U_n_7 : STD_LOGIC;
  signal regslice_both_in_stream_V_data_V_U_n_8 : STD_LOGIC;
  signal regslice_both_in_stream_V_data_V_U_n_9 : STD_LOGIC;
  signal regslice_both_in_stream_V_last_V_U_n_0 : STD_LOGIC;
  signal \tmp10_reg_608[13]_i_2_n_0\ : STD_LOGIC;
  signal \tmp10_reg_608[13]_i_3_n_0\ : STD_LOGIC;
  signal \tmp10_reg_608[13]_i_4_n_0\ : STD_LOGIC;
  signal \tmp10_reg_608[13]_i_5_n_0\ : STD_LOGIC;
  signal \tmp10_reg_608[13]_i_6_n_0\ : STD_LOGIC;
  signal \tmp10_reg_608[13]_i_7_n_0\ : STD_LOGIC;
  signal \tmp10_reg_608[13]_i_8_n_0\ : STD_LOGIC;
  signal \tmp10_reg_608[16]_i_2_n_0\ : STD_LOGIC;
  signal \tmp10_reg_608[16]_i_3_n_0\ : STD_LOGIC;
  signal \tmp10_reg_608[16]_i_4_n_0\ : STD_LOGIC;
  signal \tmp10_reg_608[16]_i_5_n_0\ : STD_LOGIC;
  signal \tmp10_reg_608[16]_i_6_n_0\ : STD_LOGIC;
  signal \tmp10_reg_608_reg[13]_i_1_n_0\ : STD_LOGIC;
  signal \tmp10_reg_608_reg[13]_i_1_n_1\ : STD_LOGIC;
  signal \tmp10_reg_608_reg[13]_i_1_n_2\ : STD_LOGIC;
  signal \tmp10_reg_608_reg[13]_i_1_n_3\ : STD_LOGIC;
  signal \tmp10_reg_608_reg[16]_i_1_n_2\ : STD_LOGIC;
  signal \tmp10_reg_608_reg[16]_i_1_n_3\ : STD_LOGIC;
  signal \tmp10_reg_608_reg_n_0_[10]\ : STD_LOGIC;
  signal \tmp10_reg_608_reg_n_0_[11]\ : STD_LOGIC;
  signal \tmp10_reg_608_reg_n_0_[12]\ : STD_LOGIC;
  signal \tmp10_reg_608_reg_n_0_[13]\ : STD_LOGIC;
  signal \tmp10_reg_608_reg_n_0_[14]\ : STD_LOGIC;
  signal \tmp10_reg_608_reg_n_0_[15]\ : STD_LOGIC;
  signal x_fu_337_p3 : STD_LOGIC_VECTOR ( 15 downto 10 );
  signal \NLW_add_ln32_3_reg_624_reg[22]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_add_ln32_3_reg_624_reg[22]_i_8_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_add_ln32_3_reg_624_reg[22]_i_8_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_tmp10_reg_608_reg[16]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_tmp10_reg_608_reg[16]_i_1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \add_ln32_3_reg_624[13]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \add_ln32_3_reg_624[14]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \add_ln32_3_reg_624[18]_i_10\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \add_ln32_3_reg_624[18]_i_12\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \add_ln32_3_reg_624[18]_i_13\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \add_ln32_3_reg_624[22]_i_10\ : label is "soft_lutpair6";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \add_ln32_3_reg_624_reg[12]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \add_ln32_3_reg_624_reg[22]_i_8\ : label is 35;
  attribute FSM_ENCODING : string;
  attribute FSM_ENCODING of \ap_CS_fsm_reg[0]\ : label is "none";
  attribute FSM_ENCODING of \ap_CS_fsm_reg[1]\ : label is "none";
  attribute FSM_ENCODING of \ap_CS_fsm_reg[2]\ : label is "none";
  attribute FSM_ENCODING of \ap_CS_fsm_reg[3]\ : label is "none";
  attribute FSM_ENCODING of \ap_CS_fsm_reg[4]\ : label is "none";
  attribute FSM_ENCODING of \ap_CS_fsm_reg[5]\ : label is "none";
  attribute FSM_ENCODING of \ap_CS_fsm_reg[6]\ : label is "none";
  attribute ADDER_THRESHOLD of \tmp10_reg_608_reg[13]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \tmp10_reg_608_reg[16]_i_1\ : label is 35;
begin
  out_stream_TDATA(31) <= \^out_stream_tdata\(30);
  out_stream_TDATA(30) <= \^out_stream_tdata\(30);
  out_stream_TDATA(29) <= \^out_stream_tdata\(30);
  out_stream_TDATA(28) <= \^out_stream_tdata\(30);
  out_stream_TDATA(27) <= \^out_stream_tdata\(30);
  out_stream_TDATA(26) <= \^out_stream_tdata\(30);
  out_stream_TDATA(25 downto 0) <= \^out_stream_tdata\(25 downto 0);
  out_stream_TKEEP(3) <= \^out_stream_tstrb\(2);
  out_stream_TKEEP(2) <= \^out_stream_tstrb\(2);
  out_stream_TKEEP(1) <= \^out_stream_tstrb\(2);
  out_stream_TKEEP(0) <= \^out_stream_tstrb\(2);
  out_stream_TSTRB(3) <= \^out_stream_tstrb\(2);
  out_stream_TSTRB(2) <= \^out_stream_tstrb\(2);
  out_stream_TSTRB(1) <= \^out_stream_tstrb\(2);
  out_stream_TSTRB(0) <= \^out_stream_tstrb\(2);
\add_ln32_3_reg_624[12]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg(2),
      I1 => fir_filter_stream_stream_axis_0_shift_reg_9_reg(2),
      O => \add_ln32_3_reg_624[12]_i_2_n_0\
    );
\add_ln32_3_reg_624[12]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg(1),
      I1 => fir_filter_stream_stream_axis_0_shift_reg_9_reg(1),
      O => \add_ln32_3_reg_624[12]_i_3_n_0\
    );
\add_ln32_3_reg_624[12]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg(0),
      I1 => fir_filter_stream_stream_axis_0_shift_reg_9_reg(0),
      O => \add_ln32_3_reg_624[12]_i_4_n_0\
    );
\add_ln32_3_reg_624[12]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8778"
    )
        port map (
      I0 => fir_filter_stream_stream_axis_0_shift_reg_9_reg(2),
      I1 => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg(2),
      I2 => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg(3),
      I3 => fir_filter_stream_stream_axis_0_shift_reg_9_reg(3),
      O => \add_ln32_3_reg_624[12]_i_5_n_0\
    );
\add_ln32_3_reg_624[12]_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8778"
    )
        port map (
      I0 => fir_filter_stream_stream_axis_0_shift_reg_9_reg(1),
      I1 => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg(1),
      I2 => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg(2),
      I3 => fir_filter_stream_stream_axis_0_shift_reg_9_reg(2),
      O => \add_ln32_3_reg_624[12]_i_6_n_0\
    );
\add_ln32_3_reg_624[12]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8778"
    )
        port map (
      I0 => fir_filter_stream_stream_axis_0_shift_reg_9_reg(0),
      I1 => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg(0),
      I2 => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg(1),
      I3 => fir_filter_stream_stream_axis_0_shift_reg_9_reg(1),
      O => \add_ln32_3_reg_624[12]_i_7_n_0\
    );
\add_ln32_3_reg_624[12]_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => fir_filter_stream_stream_axis_0_shift_reg_9_reg(0),
      I1 => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg(0),
      O => \add_ln32_3_reg_624[12]_i_8_n_0\
    );
\add_ln32_3_reg_624[13]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \tmp10_reg_608_reg_n_0_[10]\,
      I1 => \add_ln32_3_reg_624_reg[12]_i_1_n_6\,
      O => add_ln32_3_fu_499_p2(13)
    );
\add_ln32_3_reg_624[14]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"78878778"
    )
        port map (
      I0 => \tmp10_reg_608_reg_n_0_[10]\,
      I1 => \add_ln32_3_reg_624_reg[12]_i_1_n_6\,
      I2 => \tmp10_reg_608_reg_n_0_[11]\,
      I3 => \add_ln32_3_reg_624_reg[12]_i_1_n_5\,
      I4 => \add_ln32_3_reg_624_reg[12]_i_1_n_7\,
      O => add_ln32_3_fu_499_p2(14)
    );
\add_ln32_3_reg_624[18]_i_10\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \add_ln32_3_reg_624_reg[12]_i_1_n_4\,
      I1 => \add_ln32_3_reg_624_reg[22]_i_8_n_6\,
      I2 => \tmp10_reg_608_reg_n_0_[14]\,
      O => \add_ln32_3_reg_624[18]_i_10_n_0\
    );
\add_ln32_3_reg_624[18]_i_11\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \add_ln32_3_reg_624_reg[12]_i_1_n_6\,
      I1 => \add_ln32_3_reg_624_reg[12]_i_1_n_4\,
      I2 => \tmp10_reg_608_reg_n_0_[12]\,
      O => \add_ln32_3_reg_624[18]_i_11_n_0\
    );
\add_ln32_3_reg_624[18]_i_12\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \add_ln32_3_reg_624_reg[12]_i_1_n_4\,
      I1 => \add_ln32_3_reg_624_reg[22]_i_8_n_6\,
      I2 => \tmp10_reg_608_reg_n_0_[14]\,
      O => \add_ln32_3_reg_624[18]_i_12_n_0\
    );
\add_ln32_3_reg_624[18]_i_13\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \add_ln32_3_reg_624_reg[12]_i_1_n_5\,
      I1 => \add_ln32_3_reg_624_reg[22]_i_8_n_7\,
      I2 => \tmp10_reg_608_reg_n_0_[13]\,
      O => \add_ln32_3_reg_624[18]_i_13_n_0\
    );
\add_ln32_3_reg_624[18]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFE8E800"
    )
        port map (
      I0 => \add_ln32_3_reg_624_reg[22]_i_8_n_7\,
      I1 => \add_ln32_3_reg_624_reg[12]_i_1_n_5\,
      I2 => \tmp10_reg_608_reg_n_0_[13]\,
      I3 => \tmp10_reg_608_reg_n_0_[12]\,
      I4 => \add_ln32_3_reg_624[18]_i_10_n_0\,
      O => \add_ln32_3_reg_624[18]_i_2_n_0\
    );
\add_ln32_3_reg_624[18]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E800FFE8FFE8E800"
    )
        port map (
      I0 => \tmp10_reg_608_reg_n_0_[12]\,
      I1 => \add_ln32_3_reg_624_reg[12]_i_1_n_4\,
      I2 => \add_ln32_3_reg_624_reg[12]_i_1_n_6\,
      I3 => \tmp10_reg_608_reg_n_0_[11]\,
      I4 => \add_ln32_3_reg_624_reg[12]_i_1_n_5\,
      I5 => \add_ln32_3_reg_624[22]_i_10_n_0\,
      O => \add_ln32_3_reg_624[18]_i_3_n_0\
    );
\add_ln32_3_reg_624[18]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFE8E800"
    )
        port map (
      I0 => \tmp10_reg_608_reg_n_0_[11]\,
      I1 => \add_ln32_3_reg_624_reg[12]_i_1_n_5\,
      I2 => \add_ln32_3_reg_624_reg[12]_i_1_n_7\,
      I3 => \tmp10_reg_608_reg_n_0_[10]\,
      I4 => \add_ln32_3_reg_624[18]_i_11_n_0\,
      O => \add_ln32_3_reg_624[18]_i_4_n_0\
    );
\add_ln32_3_reg_624[18]_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"96000000"
    )
        port map (
      I0 => \tmp10_reg_608_reg_n_0_[11]\,
      I1 => \add_ln32_3_reg_624_reg[12]_i_1_n_5\,
      I2 => \add_ln32_3_reg_624_reg[12]_i_1_n_7\,
      I3 => \tmp10_reg_608_reg_n_0_[10]\,
      I4 => \add_ln32_3_reg_624_reg[12]_i_1_n_6\,
      O => \add_ln32_3_reg_624[18]_i_5_n_0\
    );
\add_ln32_3_reg_624[18]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6996966996696996"
    )
        port map (
      I0 => \add_ln32_3_reg_624[18]_i_2_n_0\,
      I1 => \tmp10_reg_608_reg_n_0_[15]\,
      I2 => p_shl24_fu_437_p10,
      I3 => \add_ln32_3_reg_624_reg[22]_i_8_n_7\,
      I4 => \tmp10_reg_608_reg_n_0_[13]\,
      I5 => \add_ln32_3_reg_624[18]_i_12_n_0\,
      O => \add_ln32_3_reg_624[18]_i_6_n_0\
    );
\add_ln32_3_reg_624[18]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \add_ln32_3_reg_624[18]_i_3_n_0\,
      I1 => \add_ln32_3_reg_624[18]_i_10_n_0\,
      I2 => \tmp10_reg_608_reg_n_0_[12]\,
      I3 => \tmp10_reg_608_reg_n_0_[13]\,
      I4 => \add_ln32_3_reg_624_reg[12]_i_1_n_5\,
      I5 => \add_ln32_3_reg_624_reg[22]_i_8_n_7\,
      O => \add_ln32_3_reg_624[18]_i_7_n_0\
    );
\add_ln32_3_reg_624[18]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \add_ln32_3_reg_624[18]_i_4_n_0\,
      I1 => \add_ln32_3_reg_624[18]_i_13_n_0\,
      I2 => \tmp10_reg_608_reg_n_0_[11]\,
      I3 => \add_ln32_3_reg_624_reg[12]_i_1_n_6\,
      I4 => \add_ln32_3_reg_624_reg[12]_i_1_n_4\,
      I5 => \tmp10_reg_608_reg_n_0_[12]\,
      O => \add_ln32_3_reg_624[18]_i_8_n_0\
    );
\add_ln32_3_reg_624[18]_i_9\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \add_ln32_3_reg_624[18]_i_5_n_0\,
      I1 => \add_ln32_3_reg_624[18]_i_11_n_0\,
      I2 => \tmp10_reg_608_reg_n_0_[10]\,
      I3 => \add_ln32_3_reg_624_reg[12]_i_1_n_7\,
      I4 => \add_ln32_3_reg_624_reg[12]_i_1_n_5\,
      I5 => \tmp10_reg_608_reg_n_0_[11]\,
      O => \add_ln32_3_reg_624[18]_i_9_n_0\
    );
\add_ln32_3_reg_624[22]_i_10\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \tmp10_reg_608_reg_n_0_[13]\,
      I1 => \add_ln32_3_reg_624_reg[22]_i_8_n_7\,
      O => \add_ln32_3_reg_624[22]_i_10_n_0\
    );
\add_ln32_3_reg_624[22]_i_11\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \add_ln32_3_reg_624_reg[22]_i_8_n_7\,
      I1 => \tmp10_reg_608_reg_n_0_[13]\,
      O => \add_ln32_3_reg_624[22]_i_11_n_0\
    );
\add_ln32_3_reg_624[22]_i_12\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"69"
    )
        port map (
      I0 => \tmp10_reg_608_reg_n_0_[14]\,
      I1 => p_shl27_fu_413_p10,
      I2 => \add_ln32_3_reg_624_reg[22]_i_8_n_6\,
      O => \add_ln32_3_reg_624[22]_i_12_n_0\
    );
\add_ln32_3_reg_624[22]_i_13\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg(4),
      I1 => fir_filter_stream_stream_axis_0_shift_reg_9_reg(4),
      O => \add_ln32_3_reg_624[22]_i_13_n_0\
    );
\add_ln32_3_reg_624[22]_i_14\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg(3),
      I1 => fir_filter_stream_stream_axis_0_shift_reg_9_reg(3),
      O => \add_ln32_3_reg_624[22]_i_14_n_0\
    );
\add_ln32_3_reg_624[22]_i_15\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg(5),
      I1 => fir_filter_stream_stream_axis_0_shift_reg_9_reg(5),
      O => \add_ln32_3_reg_624[22]_i_15_n_0\
    );
\add_ln32_3_reg_624[22]_i_16\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8778"
    )
        port map (
      I0 => fir_filter_stream_stream_axis_0_shift_reg_9_reg(4),
      I1 => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg(4),
      I2 => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg(5),
      I3 => fir_filter_stream_stream_axis_0_shift_reg_9_reg(5),
      O => \add_ln32_3_reg_624[22]_i_16_n_0\
    );
\add_ln32_3_reg_624[22]_i_17\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8778"
    )
        port map (
      I0 => fir_filter_stream_stream_axis_0_shift_reg_9_reg(3),
      I1 => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg(3),
      I2 => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg(4),
      I3 => fir_filter_stream_stream_axis_0_shift_reg_9_reg(4),
      O => \add_ln32_3_reg_624[22]_i_17_n_0\
    );
\add_ln32_3_reg_624[22]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"D400FFD4"
    )
        port map (
      I0 => p_shl27_fu_413_p10,
      I1 => \tmp10_reg_608_reg_n_0_[14]\,
      I2 => \add_ln32_3_reg_624_reg[22]_i_8_n_6\,
      I3 => \tmp10_reg_608_reg_n_0_[15]\,
      I4 => p_shl24_fu_437_p10,
      O => \add_ln32_3_reg_624[22]_i_2_n_0\
    );
\add_ln32_3_reg_624[22]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"80EAEA80EA8080EA"
    )
        port map (
      I0 => \add_ln32_3_reg_624[22]_i_9_n_0\,
      I1 => \add_ln32_3_reg_624_reg[22]_i_8_n_7\,
      I2 => \tmp10_reg_608_reg_n_0_[13]\,
      I3 => \tmp10_reg_608_reg_n_0_[14]\,
      I4 => p_shl27_fu_413_p10,
      I5 => \add_ln32_3_reg_624_reg[22]_i_8_n_6\,
      O => \add_ln32_3_reg_624[22]_i_3_n_0\
    );
\add_ln32_3_reg_624[22]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E800FFE8FFE8E800"
    )
        port map (
      I0 => \tmp10_reg_608_reg_n_0_[14]\,
      I1 => \add_ln32_3_reg_624_reg[22]_i_8_n_6\,
      I2 => \add_ln32_3_reg_624_reg[12]_i_1_n_4\,
      I3 => \add_ln32_3_reg_624[22]_i_10_n_0\,
      I4 => p_shl24_fu_437_p10,
      I5 => \tmp10_reg_608_reg_n_0_[15]\,
      O => \add_ln32_3_reg_624[22]_i_4_n_0\
    );
\add_ln32_3_reg_624[22]_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"D444222B"
    )
        port map (
      I0 => p_shl24_fu_437_p10,
      I1 => \tmp10_reg_608_reg_n_0_[15]\,
      I2 => \add_ln32_3_reg_624_reg[22]_i_8_n_6\,
      I3 => \tmp10_reg_608_reg_n_0_[14]\,
      I4 => p_shl27_fu_413_p10,
      O => \add_ln32_3_reg_624[22]_i_5_n_0\
    );
\add_ln32_3_reg_624[22]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9EC7389E389E6138"
    )
        port map (
      I0 => \add_ln32_3_reg_624[22]_i_11_n_0\,
      I1 => p_shl24_fu_437_p10,
      I2 => \tmp10_reg_608_reg_n_0_[15]\,
      I3 => p_shl27_fu_413_p10,
      I4 => \tmp10_reg_608_reg_n_0_[14]\,
      I5 => \add_ln32_3_reg_624_reg[22]_i_8_n_6\,
      O => \add_ln32_3_reg_624[22]_i_6_n_0\
    );
\add_ln32_3_reg_624[22]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6999966669996999"
    )
        port map (
      I0 => \add_ln32_3_reg_624[22]_i_4_n_0\,
      I1 => \add_ln32_3_reg_624[22]_i_12_n_0\,
      I2 => \tmp10_reg_608_reg_n_0_[13]\,
      I3 => \add_ln32_3_reg_624_reg[22]_i_8_n_7\,
      I4 => \tmp10_reg_608_reg_n_0_[15]\,
      I5 => p_shl24_fu_437_p10,
      O => \add_ln32_3_reg_624[22]_i_7_n_0\
    );
\add_ln32_3_reg_624[22]_i_9\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => \tmp10_reg_608_reg_n_0_[15]\,
      I1 => p_shl24_fu_437_p10,
      O => \add_ln32_3_reg_624[22]_i_9_n_0\
    );
\add_ln32_3_reg_624_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state4,
      D => \add_ln32_3_reg_624_reg[12]_i_1_n_7\,
      Q => \add_ln32_3_reg_624_reg_n_0_[12]\,
      R => '0'
    );
\add_ln32_3_reg_624_reg[12]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \add_ln32_3_reg_624_reg[12]_i_1_n_0\,
      CO(2) => \add_ln32_3_reg_624_reg[12]_i_1_n_1\,
      CO(1) => \add_ln32_3_reg_624_reg[12]_i_1_n_2\,
      CO(0) => \add_ln32_3_reg_624_reg[12]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => \add_ln32_3_reg_624[12]_i_2_n_0\,
      DI(2) => \add_ln32_3_reg_624[12]_i_3_n_0\,
      DI(1) => \add_ln32_3_reg_624[12]_i_4_n_0\,
      DI(0) => '0',
      O(3) => \add_ln32_3_reg_624_reg[12]_i_1_n_4\,
      O(2) => \add_ln32_3_reg_624_reg[12]_i_1_n_5\,
      O(1) => \add_ln32_3_reg_624_reg[12]_i_1_n_6\,
      O(0) => \add_ln32_3_reg_624_reg[12]_i_1_n_7\,
      S(3) => \add_ln32_3_reg_624[12]_i_5_n_0\,
      S(2) => \add_ln32_3_reg_624[12]_i_6_n_0\,
      S(1) => \add_ln32_3_reg_624[12]_i_7_n_0\,
      S(0) => \add_ln32_3_reg_624[12]_i_8_n_0\
    );
\add_ln32_3_reg_624_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state4,
      D => add_ln32_3_fu_499_p2(13),
      Q => \add_ln32_3_reg_624_reg_n_0_[13]\,
      R => '0'
    );
\add_ln32_3_reg_624_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state4,
      D => add_ln32_3_fu_499_p2(14),
      Q => \add_ln32_3_reg_624_reg_n_0_[14]\,
      R => '0'
    );
\add_ln32_3_reg_624_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state4,
      D => add_ln32_3_fu_499_p2(15),
      Q => \add_ln32_3_reg_624_reg_n_0_[15]\,
      R => '0'
    );
\add_ln32_3_reg_624_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state4,
      D => add_ln32_3_fu_499_p2(16),
      Q => \add_ln32_3_reg_624_reg_n_0_[16]\,
      R => '0'
    );
\add_ln32_3_reg_624_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state4,
      D => add_ln32_3_fu_499_p2(17),
      Q => \add_ln32_3_reg_624_reg_n_0_[17]\,
      R => '0'
    );
\add_ln32_3_reg_624_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state4,
      D => add_ln32_3_fu_499_p2(18),
      Q => \add_ln32_3_reg_624_reg_n_0_[18]\,
      R => '0'
    );
\add_ln32_3_reg_624_reg[18]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \add_ln32_3_reg_624_reg[18]_i_1_n_0\,
      CO(2) => \add_ln32_3_reg_624_reg[18]_i_1_n_1\,
      CO(1) => \add_ln32_3_reg_624_reg[18]_i_1_n_2\,
      CO(0) => \add_ln32_3_reg_624_reg[18]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => \add_ln32_3_reg_624[18]_i_2_n_0\,
      DI(2) => \add_ln32_3_reg_624[18]_i_3_n_0\,
      DI(1) => \add_ln32_3_reg_624[18]_i_4_n_0\,
      DI(0) => \add_ln32_3_reg_624[18]_i_5_n_0\,
      O(3 downto 0) => add_ln32_3_fu_499_p2(18 downto 15),
      S(3) => \add_ln32_3_reg_624[18]_i_6_n_0\,
      S(2) => \add_ln32_3_reg_624[18]_i_7_n_0\,
      S(1) => \add_ln32_3_reg_624[18]_i_8_n_0\,
      S(0) => \add_ln32_3_reg_624[18]_i_9_n_0\
    );
\add_ln32_3_reg_624_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state4,
      D => add_ln32_3_fu_499_p2(19),
      Q => \add_ln32_3_reg_624_reg_n_0_[19]\,
      R => '0'
    );
\add_ln32_3_reg_624_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state4,
      D => add_ln32_3_fu_499_p2(20),
      Q => \add_ln32_3_reg_624_reg_n_0_[20]\,
      R => '0'
    );
\add_ln32_3_reg_624_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state4,
      D => add_ln32_3_fu_499_p2(21),
      Q => \add_ln32_3_reg_624_reg_n_0_[21]\,
      R => '0'
    );
\add_ln32_3_reg_624_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state4,
      D => add_ln32_3_fu_499_p2(22),
      Q => \add_ln32_3_reg_624_reg_n_0_[22]\,
      R => '0'
    );
\add_ln32_3_reg_624_reg[22]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \add_ln32_3_reg_624_reg[18]_i_1_n_0\,
      CO(3) => \NLW_add_ln32_3_reg_624_reg[22]_i_1_CO_UNCONNECTED\(3),
      CO(2) => \add_ln32_3_reg_624_reg[22]_i_1_n_1\,
      CO(1) => \add_ln32_3_reg_624_reg[22]_i_1_n_2\,
      CO(0) => \add_ln32_3_reg_624_reg[22]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2) => \add_ln32_3_reg_624[22]_i_2_n_0\,
      DI(1) => \add_ln32_3_reg_624[22]_i_3_n_0\,
      DI(0) => \add_ln32_3_reg_624[22]_i_4_n_0\,
      O(3 downto 0) => add_ln32_3_fu_499_p2(22 downto 19),
      S(3) => '1',
      S(2) => \add_ln32_3_reg_624[22]_i_5_n_0\,
      S(1) => \add_ln32_3_reg_624[22]_i_6_n_0\,
      S(0) => \add_ln32_3_reg_624[22]_i_7_n_0\
    );
\add_ln32_3_reg_624_reg[22]_i_8\: unisim.vcomponents.CARRY4
     port map (
      CI => \add_ln32_3_reg_624_reg[12]_i_1_n_0\,
      CO(3 downto 2) => \NLW_add_ln32_3_reg_624_reg[22]_i_8_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \add_ln32_3_reg_624_reg[22]_i_8_n_2\,
      CO(0) => \add_ln32_3_reg_624_reg[22]_i_8_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1) => \add_ln32_3_reg_624[22]_i_13_n_0\,
      DI(0) => \add_ln32_3_reg_624[22]_i_14_n_0\,
      O(3) => \NLW_add_ln32_3_reg_624_reg[22]_i_8_O_UNCONNECTED\(3),
      O(2) => p_shl24_fu_437_p10,
      O(1) => \add_ln32_3_reg_624_reg[22]_i_8_n_6\,
      O(0) => \add_ln32_3_reg_624_reg[22]_i_8_n_7\,
      S(3) => '0',
      S(2) => \add_ln32_3_reg_624[22]_i_15_n_0\,
      S(1) => \add_ln32_3_reg_624[22]_i_16_n_0\,
      S(0) => \add_ln32_3_reg_624[22]_i_17_n_0\
    );
\add_ln32_4_reg_634_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state5,
      D => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_24,
      Q => add_ln32_4_reg_634(0),
      R => '0'
    );
\add_ln32_4_reg_634_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state5,
      D => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_14,
      Q => add_ln32_4_reg_634(10),
      R => '0'
    );
\add_ln32_4_reg_634_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state5,
      D => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_13,
      Q => add_ln32_4_reg_634(11),
      R => '0'
    );
\add_ln32_4_reg_634_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state5,
      D => add_ln32_4_fu_511_p2(12),
      Q => add_ln32_4_reg_634(12),
      R => '0'
    );
\add_ln32_4_reg_634_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state5,
      D => add_ln32_4_fu_511_p2(13),
      Q => add_ln32_4_reg_634(13),
      R => '0'
    );
\add_ln32_4_reg_634_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state5,
      D => add_ln32_4_fu_511_p2(14),
      Q => add_ln32_4_reg_634(14),
      R => '0'
    );
\add_ln32_4_reg_634_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state5,
      D => add_ln32_4_fu_511_p2(15),
      Q => add_ln32_4_reg_634(15),
      R => '0'
    );
\add_ln32_4_reg_634_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state5,
      D => add_ln32_4_fu_511_p2(16),
      Q => add_ln32_4_reg_634(16),
      R => '0'
    );
\add_ln32_4_reg_634_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state5,
      D => add_ln32_4_fu_511_p2(17),
      Q => add_ln32_4_reg_634(17),
      R => '0'
    );
\add_ln32_4_reg_634_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state5,
      D => add_ln32_4_fu_511_p2(18),
      Q => add_ln32_4_reg_634(18),
      R => '0'
    );
\add_ln32_4_reg_634_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state5,
      D => add_ln32_4_fu_511_p2(19),
      Q => add_ln32_4_reg_634(19),
      R => '0'
    );
\add_ln32_4_reg_634_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state5,
      D => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_23,
      Q => add_ln32_4_reg_634(1),
      R => '0'
    );
\add_ln32_4_reg_634_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state5,
      D => add_ln32_4_fu_511_p2(20),
      Q => add_ln32_4_reg_634(20),
      R => '0'
    );
\add_ln32_4_reg_634_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state5,
      D => add_ln32_4_fu_511_p2(21),
      Q => add_ln32_4_reg_634(21),
      R => '0'
    );
\add_ln32_4_reg_634_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state5,
      D => add_ln32_4_fu_511_p2(22),
      Q => add_ln32_4_reg_634(22),
      R => '0'
    );
\add_ln32_4_reg_634_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state5,
      D => add_ln32_4_fu_511_p2(23),
      Q => add_ln32_4_reg_634(23),
      R => '0'
    );
\add_ln32_4_reg_634_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state5,
      D => add_ln32_4_fu_511_p2(24),
      Q => add_ln32_4_reg_634(24),
      R => '0'
    );
\add_ln32_4_reg_634_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state5,
      D => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_22,
      Q => add_ln32_4_reg_634(2),
      R => '0'
    );
\add_ln32_4_reg_634_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state5,
      D => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_21,
      Q => add_ln32_4_reg_634(3),
      R => '0'
    );
\add_ln32_4_reg_634_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state5,
      D => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_20,
      Q => add_ln32_4_reg_634(4),
      R => '0'
    );
\add_ln32_4_reg_634_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state5,
      D => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_19,
      Q => add_ln32_4_reg_634(5),
      R => '0'
    );
\add_ln32_4_reg_634_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state5,
      D => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_18,
      Q => add_ln32_4_reg_634(6),
      R => '0'
    );
\add_ln32_4_reg_634_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state5,
      D => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_17,
      Q => add_ln32_4_reg_634(7),
      R => '0'
    );
\add_ln32_4_reg_634_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state5,
      D => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_16,
      Q => add_ln32_4_reg_634(8),
      R => '0'
    );
\add_ln32_4_reg_634_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state5,
      D => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_15,
      Q => add_ln32_4_reg_634(9),
      R => '0'
    );
am_addmul_16s_16s_7ns_25_4_1_U1: entity work.design_1_fir_filter_0_1_fir_filter_am_addmul_16s_16s_7ns_25_4_1
     port map (
      PCOUT(47) => am_addmul_16s_16s_7ns_25_4_1_U1_n_0,
      PCOUT(46) => am_addmul_16s_16s_7ns_25_4_1_U1_n_1,
      PCOUT(45) => am_addmul_16s_16s_7ns_25_4_1_U1_n_2,
      PCOUT(44) => am_addmul_16s_16s_7ns_25_4_1_U1_n_3,
      PCOUT(43) => am_addmul_16s_16s_7ns_25_4_1_U1_n_4,
      PCOUT(42) => am_addmul_16s_16s_7ns_25_4_1_U1_n_5,
      PCOUT(41) => am_addmul_16s_16s_7ns_25_4_1_U1_n_6,
      PCOUT(40) => am_addmul_16s_16s_7ns_25_4_1_U1_n_7,
      PCOUT(39) => am_addmul_16s_16s_7ns_25_4_1_U1_n_8,
      PCOUT(38) => am_addmul_16s_16s_7ns_25_4_1_U1_n_9,
      PCOUT(37) => am_addmul_16s_16s_7ns_25_4_1_U1_n_10,
      PCOUT(36) => am_addmul_16s_16s_7ns_25_4_1_U1_n_11,
      PCOUT(35) => am_addmul_16s_16s_7ns_25_4_1_U1_n_12,
      PCOUT(34) => am_addmul_16s_16s_7ns_25_4_1_U1_n_13,
      PCOUT(33) => am_addmul_16s_16s_7ns_25_4_1_U1_n_14,
      PCOUT(32) => am_addmul_16s_16s_7ns_25_4_1_U1_n_15,
      PCOUT(31) => am_addmul_16s_16s_7ns_25_4_1_U1_n_16,
      PCOUT(30) => am_addmul_16s_16s_7ns_25_4_1_U1_n_17,
      PCOUT(29) => am_addmul_16s_16s_7ns_25_4_1_U1_n_18,
      PCOUT(28) => am_addmul_16s_16s_7ns_25_4_1_U1_n_19,
      PCOUT(27) => am_addmul_16s_16s_7ns_25_4_1_U1_n_20,
      PCOUT(26) => am_addmul_16s_16s_7ns_25_4_1_U1_n_21,
      PCOUT(25) => am_addmul_16s_16s_7ns_25_4_1_U1_n_22,
      PCOUT(24) => am_addmul_16s_16s_7ns_25_4_1_U1_n_23,
      PCOUT(23) => am_addmul_16s_16s_7ns_25_4_1_U1_n_24,
      PCOUT(22) => am_addmul_16s_16s_7ns_25_4_1_U1_n_25,
      PCOUT(21) => am_addmul_16s_16s_7ns_25_4_1_U1_n_26,
      PCOUT(20) => am_addmul_16s_16s_7ns_25_4_1_U1_n_27,
      PCOUT(19) => am_addmul_16s_16s_7ns_25_4_1_U1_n_28,
      PCOUT(18) => am_addmul_16s_16s_7ns_25_4_1_U1_n_29,
      PCOUT(17) => am_addmul_16s_16s_7ns_25_4_1_U1_n_30,
      PCOUT(16) => am_addmul_16s_16s_7ns_25_4_1_U1_n_31,
      PCOUT(15) => am_addmul_16s_16s_7ns_25_4_1_U1_n_32,
      PCOUT(14) => am_addmul_16s_16s_7ns_25_4_1_U1_n_33,
      PCOUT(13) => am_addmul_16s_16s_7ns_25_4_1_U1_n_34,
      PCOUT(12) => am_addmul_16s_16s_7ns_25_4_1_U1_n_35,
      PCOUT(11) => am_addmul_16s_16s_7ns_25_4_1_U1_n_36,
      PCOUT(10) => am_addmul_16s_16s_7ns_25_4_1_U1_n_37,
      PCOUT(9) => am_addmul_16s_16s_7ns_25_4_1_U1_n_38,
      PCOUT(8) => am_addmul_16s_16s_7ns_25_4_1_U1_n_39,
      PCOUT(7) => am_addmul_16s_16s_7ns_25_4_1_U1_n_40,
      PCOUT(6) => am_addmul_16s_16s_7ns_25_4_1_U1_n_41,
      PCOUT(5) => am_addmul_16s_16s_7ns_25_4_1_U1_n_42,
      PCOUT(4) => am_addmul_16s_16s_7ns_25_4_1_U1_n_43,
      PCOUT(3) => am_addmul_16s_16s_7ns_25_4_1_U1_n_44,
      PCOUT(2) => am_addmul_16s_16s_7ns_25_4_1_U1_n_45,
      PCOUT(1) => am_addmul_16s_16s_7ns_25_4_1_U1_n_46,
      PCOUT(0) => am_addmul_16s_16s_7ns_25_4_1_U1_n_47,
      Q(0) => ap_CS_fsm_state2,
      ap_clk => ap_clk,
      grp_fu_533_ce => grp_fu_533_ce,
      p_reg_reg(5 downto 0) => fir_filter_stream_stream_axis_0_shift_reg_7_reg(5 downto 0),
      p_reg_reg_0(5 downto 0) => fir_filter_stream_stream_axis_0_shift_reg_reg(5 downto 0)
    );
ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2: entity work.design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_21s_25_4_1
     port map (
      P(24) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_0,
      P(23) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_1,
      P(22) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_2,
      P(21) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_3,
      P(20) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_4,
      P(19) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_5,
      P(18) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_6,
      P(17) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_7,
      P(16) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_8,
      P(15) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_9,
      P(14) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_10,
      P(13) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_11,
      P(12) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_12,
      P(11) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_13,
      P(10) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_14,
      P(9) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_15,
      P(8) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_16,
      P(7) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_17,
      P(6) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_18,
      P(5) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_19,
      P(4) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_20,
      P(3) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_21,
      P(2) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_22,
      P(1) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_23,
      P(0) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_24,
      Q(1) => ap_CS_fsm_state3,
      Q(0) => ap_CS_fsm_state1,
      ap_clk => ap_clk,
      p_reg_reg(5 downto 0) => fir_filter_stream_stream_axis_0_shift_reg_5_reg(5 downto 0),
      p_reg_reg_0(5 downto 0) => fir_filter_stream_stream_axis_0_shift_reg_1_reg(5 downto 0),
      \p_reg_reg_i_4__0\(5 downto 0) => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_10_fu_391_p1(15 downto 10),
      \p_reg_reg_i_4__0_0\(5 downto 0) => x_fu_337_p3(15 downto 10)
    );
ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3: entity work.design_1_fir_filter_0_1_fir_filter_ama_addmuladd_16s_16s_7ns_25s_25_4_1
     port map (
      D(24 downto 12) => add_ln32_4_fu_511_p2(24 downto 12),
      D(11) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_13,
      D(10) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_14,
      D(9) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_15,
      D(8) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_16,
      D(7) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_17,
      D(6) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_18,
      D(5) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_19,
      D(4) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_20,
      D(3) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_21,
      D(2) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_22,
      D(1) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_23,
      D(0) => ama_addmuladd_16s_16s_7ns_25s_25_4_1_U3_n_24,
      PCOUT(47) => am_addmul_16s_16s_7ns_25_4_1_U1_n_0,
      PCOUT(46) => am_addmul_16s_16s_7ns_25_4_1_U1_n_1,
      PCOUT(45) => am_addmul_16s_16s_7ns_25_4_1_U1_n_2,
      PCOUT(44) => am_addmul_16s_16s_7ns_25_4_1_U1_n_3,
      PCOUT(43) => am_addmul_16s_16s_7ns_25_4_1_U1_n_4,
      PCOUT(42) => am_addmul_16s_16s_7ns_25_4_1_U1_n_5,
      PCOUT(41) => am_addmul_16s_16s_7ns_25_4_1_U1_n_6,
      PCOUT(40) => am_addmul_16s_16s_7ns_25_4_1_U1_n_7,
      PCOUT(39) => am_addmul_16s_16s_7ns_25_4_1_U1_n_8,
      PCOUT(38) => am_addmul_16s_16s_7ns_25_4_1_U1_n_9,
      PCOUT(37) => am_addmul_16s_16s_7ns_25_4_1_U1_n_10,
      PCOUT(36) => am_addmul_16s_16s_7ns_25_4_1_U1_n_11,
      PCOUT(35) => am_addmul_16s_16s_7ns_25_4_1_U1_n_12,
      PCOUT(34) => am_addmul_16s_16s_7ns_25_4_1_U1_n_13,
      PCOUT(33) => am_addmul_16s_16s_7ns_25_4_1_U1_n_14,
      PCOUT(32) => am_addmul_16s_16s_7ns_25_4_1_U1_n_15,
      PCOUT(31) => am_addmul_16s_16s_7ns_25_4_1_U1_n_16,
      PCOUT(30) => am_addmul_16s_16s_7ns_25_4_1_U1_n_17,
      PCOUT(29) => am_addmul_16s_16s_7ns_25_4_1_U1_n_18,
      PCOUT(28) => am_addmul_16s_16s_7ns_25_4_1_U1_n_19,
      PCOUT(27) => am_addmul_16s_16s_7ns_25_4_1_U1_n_20,
      PCOUT(26) => am_addmul_16s_16s_7ns_25_4_1_U1_n_21,
      PCOUT(25) => am_addmul_16s_16s_7ns_25_4_1_U1_n_22,
      PCOUT(24) => am_addmul_16s_16s_7ns_25_4_1_U1_n_23,
      PCOUT(23) => am_addmul_16s_16s_7ns_25_4_1_U1_n_24,
      PCOUT(22) => am_addmul_16s_16s_7ns_25_4_1_U1_n_25,
      PCOUT(21) => am_addmul_16s_16s_7ns_25_4_1_U1_n_26,
      PCOUT(20) => am_addmul_16s_16s_7ns_25_4_1_U1_n_27,
      PCOUT(19) => am_addmul_16s_16s_7ns_25_4_1_U1_n_28,
      PCOUT(18) => am_addmul_16s_16s_7ns_25_4_1_U1_n_29,
      PCOUT(17) => am_addmul_16s_16s_7ns_25_4_1_U1_n_30,
      PCOUT(16) => am_addmul_16s_16s_7ns_25_4_1_U1_n_31,
      PCOUT(15) => am_addmul_16s_16s_7ns_25_4_1_U1_n_32,
      PCOUT(14) => am_addmul_16s_16s_7ns_25_4_1_U1_n_33,
      PCOUT(13) => am_addmul_16s_16s_7ns_25_4_1_U1_n_34,
      PCOUT(12) => am_addmul_16s_16s_7ns_25_4_1_U1_n_35,
      PCOUT(11) => am_addmul_16s_16s_7ns_25_4_1_U1_n_36,
      PCOUT(10) => am_addmul_16s_16s_7ns_25_4_1_U1_n_37,
      PCOUT(9) => am_addmul_16s_16s_7ns_25_4_1_U1_n_38,
      PCOUT(8) => am_addmul_16s_16s_7ns_25_4_1_U1_n_39,
      PCOUT(7) => am_addmul_16s_16s_7ns_25_4_1_U1_n_40,
      PCOUT(6) => am_addmul_16s_16s_7ns_25_4_1_U1_n_41,
      PCOUT(5) => am_addmul_16s_16s_7ns_25_4_1_U1_n_42,
      PCOUT(4) => am_addmul_16s_16s_7ns_25_4_1_U1_n_43,
      PCOUT(3) => am_addmul_16s_16s_7ns_25_4_1_U1_n_44,
      PCOUT(2) => am_addmul_16s_16s_7ns_25_4_1_U1_n_45,
      PCOUT(1) => am_addmul_16s_16s_7ns_25_4_1_U1_n_46,
      PCOUT(0) => am_addmul_16s_16s_7ns_25_4_1_U1_n_47,
      Q(1) => ap_CS_fsm_state3,
      Q(0) => ap_CS_fsm_state1,
      \add_ln32_4_reg_634_reg[23]\(10) => \add_ln32_3_reg_624_reg_n_0_[22]\,
      \add_ln32_4_reg_634_reg[23]\(9) => \add_ln32_3_reg_624_reg_n_0_[21]\,
      \add_ln32_4_reg_634_reg[23]\(8) => \add_ln32_3_reg_624_reg_n_0_[20]\,
      \add_ln32_4_reg_634_reg[23]\(7) => \add_ln32_3_reg_624_reg_n_0_[19]\,
      \add_ln32_4_reg_634_reg[23]\(6) => \add_ln32_3_reg_624_reg_n_0_[18]\,
      \add_ln32_4_reg_634_reg[23]\(5) => \add_ln32_3_reg_624_reg_n_0_[17]\,
      \add_ln32_4_reg_634_reg[23]\(4) => \add_ln32_3_reg_624_reg_n_0_[16]\,
      \add_ln32_4_reg_634_reg[23]\(3) => \add_ln32_3_reg_624_reg_n_0_[15]\,
      \add_ln32_4_reg_634_reg[23]\(2) => \add_ln32_3_reg_624_reg_n_0_[14]\,
      \add_ln32_4_reg_634_reg[23]\(1) => \add_ln32_3_reg_624_reg_n_0_[13]\,
      \add_ln32_4_reg_634_reg[23]\(0) => \add_ln32_3_reg_624_reg_n_0_[12]\,
      ap_clk => ap_clk,
      p_reg_reg(5 downto 0) => fir_filter_stream_stream_axis_0_shift_reg_8_reg(5 downto 0),
      p_reg_reg_0(5 downto 0) => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_3_reg(5 downto 0)
    );
ama_addmuladd_17s_17s_8ns_25s_26_4_1_U4: entity work.design_1_fir_filter_0_1_fir_filter_ama_addmuladd_17s_17s_8ns_25s_26_4_1
     port map (
      P(24) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_0,
      P(23) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_1,
      P(22) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_2,
      P(21) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_3,
      P(20) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_4,
      P(19) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_5,
      P(18) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_6,
      P(17) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_7,
      P(16) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_8,
      P(15) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_9,
      P(14) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_10,
      P(13) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_11,
      P(12) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_12,
      P(11) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_13,
      P(10) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_14,
      P(9) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_15,
      P(8) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_16,
      P(7) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_17,
      P(6) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_18,
      P(5) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_19,
      P(4) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_20,
      P(3) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_21,
      P(2) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_22,
      P(1) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_23,
      P(0) => ama_addmuladd_16s_16s_7ns_21s_25_4_1_U2_n_24,
      Q(24 downto 0) => add_ln32_4_reg_634(24 downto 0),
      ap_clk => ap_clk,
      grp_fu_563_ce => grp_fu_563_ce,
      p_reg_reg(26 downto 0) => out_stream_TDATA_int_regslice(26 downto 0),
      p_reg_reg_0(5 downto 0) => fir_filter_stream_stream_axis_0_shift_reg_3_reg(5 downto 0),
      p_reg_reg_1(5 downto 0) => fir_filter_stream_stream_axis_0_shift_reg_4_load_reg_602_reg(5 downto 0),
      p_reg_reg_2(5 downto 0) => fir_filter_stream_stream_axis_0_shift_reg_2_reg(5 downto 0),
      p_reg_reg_3(5 downto 0) => fir_filter_stream_stream_axis_0_shift_reg_1_reg(5 downto 0)
    );
\ap_CS_fsm_reg[0]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => ap_NS_fsm(0),
      Q => ap_CS_fsm_state1,
      S => ap_rst_n_inv
    );
\ap_CS_fsm_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => ap_NS_fsm(1),
      Q => ap_CS_fsm_state2,
      R => ap_rst_n_inv
    );
\ap_CS_fsm_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => ap_CS_fsm_state2,
      Q => ap_CS_fsm_state3,
      R => ap_rst_n_inv
    );
\ap_CS_fsm_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => ap_CS_fsm_state3,
      Q => ap_CS_fsm_state4,
      R => ap_rst_n_inv
    );
\ap_CS_fsm_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => ap_CS_fsm_state4,
      Q => ap_CS_fsm_state5,
      R => ap_rst_n_inv
    );
\ap_CS_fsm_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => ap_NS_fsm(5),
      Q => ap_CS_fsm_state6,
      R => ap_rst_n_inv
    );
\ap_CS_fsm_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => ap_NS_fsm(6),
      Q => ap_CS_fsm_state7,
      R => ap_rst_n_inv
    );
\curr_pkt_last_reg_574_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state1,
      D => regslice_both_in_stream_V_last_V_U_n_0,
      Q => curr_pkt_last_reg_574,
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_1_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state3,
      D => fir_filter_stream_stream_axis_0_shift_reg_2_reg(0),
      Q => fir_filter_stream_stream_axis_0_shift_reg_1_reg(0),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_1_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state3,
      D => fir_filter_stream_stream_axis_0_shift_reg_2_reg(1),
      Q => fir_filter_stream_stream_axis_0_shift_reg_1_reg(1),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_1_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state3,
      D => fir_filter_stream_stream_axis_0_shift_reg_2_reg(2),
      Q => fir_filter_stream_stream_axis_0_shift_reg_1_reg(2),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_1_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state3,
      D => fir_filter_stream_stream_axis_0_shift_reg_2_reg(3),
      Q => fir_filter_stream_stream_axis_0_shift_reg_1_reg(3),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_1_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state3,
      D => fir_filter_stream_stream_axis_0_shift_reg_2_reg(4),
      Q => fir_filter_stream_stream_axis_0_shift_reg_1_reg(4),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_1_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state3,
      D => fir_filter_stream_stream_axis_0_shift_reg_2_reg(5),
      Q => fir_filter_stream_stream_axis_0_shift_reg_1_reg(5),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_2_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state3,
      D => fir_filter_stream_stream_axis_0_shift_reg_3_reg(0),
      Q => fir_filter_stream_stream_axis_0_shift_reg_2_reg(0),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_2_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state3,
      D => fir_filter_stream_stream_axis_0_shift_reg_3_reg(1),
      Q => fir_filter_stream_stream_axis_0_shift_reg_2_reg(1),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_2_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state3,
      D => fir_filter_stream_stream_axis_0_shift_reg_3_reg(2),
      Q => fir_filter_stream_stream_axis_0_shift_reg_2_reg(2),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_2_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state3,
      D => fir_filter_stream_stream_axis_0_shift_reg_3_reg(3),
      Q => fir_filter_stream_stream_axis_0_shift_reg_2_reg(3),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_2_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state3,
      D => fir_filter_stream_stream_axis_0_shift_reg_3_reg(4),
      Q => fir_filter_stream_stream_axis_0_shift_reg_2_reg(4),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_2_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state3,
      D => fir_filter_stream_stream_axis_0_shift_reg_3_reg(5),
      Q => fir_filter_stream_stream_axis_0_shift_reg_2_reg(5),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_3_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state3,
      D => fir_filter_stream_stream_axis_0_shift_reg_4_load_reg_602_reg(0),
      Q => fir_filter_stream_stream_axis_0_shift_reg_3_reg(0),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_3_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state3,
      D => fir_filter_stream_stream_axis_0_shift_reg_4_load_reg_602_reg(1),
      Q => fir_filter_stream_stream_axis_0_shift_reg_3_reg(1),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_3_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state3,
      D => fir_filter_stream_stream_axis_0_shift_reg_4_load_reg_602_reg(2),
      Q => fir_filter_stream_stream_axis_0_shift_reg_3_reg(2),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_3_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state3,
      D => fir_filter_stream_stream_axis_0_shift_reg_4_load_reg_602_reg(3),
      Q => fir_filter_stream_stream_axis_0_shift_reg_3_reg(3),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_3_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state3,
      D => fir_filter_stream_stream_axis_0_shift_reg_4_load_reg_602_reg(4),
      Q => fir_filter_stream_stream_axis_0_shift_reg_3_reg(4),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_3_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state3,
      D => fir_filter_stream_stream_axis_0_shift_reg_4_load_reg_602_reg(5),
      Q => fir_filter_stream_stream_axis_0_shift_reg_3_reg(5),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_4_load_reg_602_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state2,
      D => fir_filter_stream_stream_axis_0_shift_reg_4_reg(0),
      Q => fir_filter_stream_stream_axis_0_shift_reg_4_load_reg_602_reg(0),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_4_load_reg_602_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state2,
      D => fir_filter_stream_stream_axis_0_shift_reg_4_reg(1),
      Q => fir_filter_stream_stream_axis_0_shift_reg_4_load_reg_602_reg(1),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_4_load_reg_602_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state2,
      D => fir_filter_stream_stream_axis_0_shift_reg_4_reg(2),
      Q => fir_filter_stream_stream_axis_0_shift_reg_4_load_reg_602_reg(2),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_4_load_reg_602_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state2,
      D => fir_filter_stream_stream_axis_0_shift_reg_4_reg(3),
      Q => fir_filter_stream_stream_axis_0_shift_reg_4_load_reg_602_reg(3),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_4_load_reg_602_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state2,
      D => fir_filter_stream_stream_axis_0_shift_reg_4_reg(4),
      Q => fir_filter_stream_stream_axis_0_shift_reg_4_load_reg_602_reg(4),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_4_load_reg_602_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state2,
      D => fir_filter_stream_stream_axis_0_shift_reg_4_reg(5),
      Q => fir_filter_stream_stream_axis_0_shift_reg_4_load_reg_602_reg(5),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_4_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state2,
      D => fir_filter_stream_stream_axis_0_shift_reg_5_load_reg_590_reg(0),
      Q => fir_filter_stream_stream_axis_0_shift_reg_4_reg(0),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_4_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state2,
      D => fir_filter_stream_stream_axis_0_shift_reg_5_load_reg_590_reg(1),
      Q => fir_filter_stream_stream_axis_0_shift_reg_4_reg(1),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_4_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state2,
      D => fir_filter_stream_stream_axis_0_shift_reg_5_load_reg_590_reg(2),
      Q => fir_filter_stream_stream_axis_0_shift_reg_4_reg(2),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_4_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state2,
      D => fir_filter_stream_stream_axis_0_shift_reg_5_load_reg_590_reg(3),
      Q => fir_filter_stream_stream_axis_0_shift_reg_4_reg(3),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_4_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state2,
      D => fir_filter_stream_stream_axis_0_shift_reg_5_load_reg_590_reg(4),
      Q => fir_filter_stream_stream_axis_0_shift_reg_4_reg(4),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_4_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state2,
      D => fir_filter_stream_stream_axis_0_shift_reg_5_load_reg_590_reg(5),
      Q => fir_filter_stream_stream_axis_0_shift_reg_4_reg(5),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_5_load_reg_590_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state1,
      D => fir_filter_stream_stream_axis_0_shift_reg_5_reg(0),
      Q => fir_filter_stream_stream_axis_0_shift_reg_5_load_reg_590_reg(0),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_5_load_reg_590_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state1,
      D => fir_filter_stream_stream_axis_0_shift_reg_5_reg(1),
      Q => fir_filter_stream_stream_axis_0_shift_reg_5_load_reg_590_reg(1),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_5_load_reg_590_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state1,
      D => fir_filter_stream_stream_axis_0_shift_reg_5_reg(2),
      Q => fir_filter_stream_stream_axis_0_shift_reg_5_load_reg_590_reg(2),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_5_load_reg_590_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state1,
      D => fir_filter_stream_stream_axis_0_shift_reg_5_reg(3),
      Q => fir_filter_stream_stream_axis_0_shift_reg_5_load_reg_590_reg(3),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_5_load_reg_590_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state1,
      D => fir_filter_stream_stream_axis_0_shift_reg_5_reg(4),
      Q => fir_filter_stream_stream_axis_0_shift_reg_5_load_reg_590_reg(4),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_5_load_reg_590_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state1,
      D => fir_filter_stream_stream_axis_0_shift_reg_5_reg(5),
      Q => fir_filter_stream_stream_axis_0_shift_reg_5_load_reg_590_reg(5),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_5_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => in_stream_TREADY_int_regslice,
      D => fir_filter_stream_stream_axis_0_shift_reg_6_reg(0),
      Q => fir_filter_stream_stream_axis_0_shift_reg_5_reg(0),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_5_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => in_stream_TREADY_int_regslice,
      D => fir_filter_stream_stream_axis_0_shift_reg_6_reg(1),
      Q => fir_filter_stream_stream_axis_0_shift_reg_5_reg(1),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_5_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => in_stream_TREADY_int_regslice,
      D => fir_filter_stream_stream_axis_0_shift_reg_6_reg(2),
      Q => fir_filter_stream_stream_axis_0_shift_reg_5_reg(2),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_5_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => in_stream_TREADY_int_regslice,
      D => fir_filter_stream_stream_axis_0_shift_reg_6_reg(3),
      Q => fir_filter_stream_stream_axis_0_shift_reg_5_reg(3),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_5_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => in_stream_TREADY_int_regslice,
      D => fir_filter_stream_stream_axis_0_shift_reg_6_reg(4),
      Q => fir_filter_stream_stream_axis_0_shift_reg_5_reg(4),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_5_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => in_stream_TREADY_int_regslice,
      D => fir_filter_stream_stream_axis_0_shift_reg_6_reg(5),
      Q => fir_filter_stream_stream_axis_0_shift_reg_5_reg(5),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_6_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state2,
      D => fir_filter_stream_stream_axis_0_shift_reg_7_reg(0),
      Q => fir_filter_stream_stream_axis_0_shift_reg_6_reg(0),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_6_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state2,
      D => fir_filter_stream_stream_axis_0_shift_reg_7_reg(1),
      Q => fir_filter_stream_stream_axis_0_shift_reg_6_reg(1),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_6_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state2,
      D => fir_filter_stream_stream_axis_0_shift_reg_7_reg(2),
      Q => fir_filter_stream_stream_axis_0_shift_reg_6_reg(2),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_6_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state2,
      D => fir_filter_stream_stream_axis_0_shift_reg_7_reg(3),
      Q => fir_filter_stream_stream_axis_0_shift_reg_6_reg(3),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_6_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state2,
      D => fir_filter_stream_stream_axis_0_shift_reg_7_reg(4),
      Q => fir_filter_stream_stream_axis_0_shift_reg_6_reg(4),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_6_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state2,
      D => fir_filter_stream_stream_axis_0_shift_reg_7_reg(5),
      Q => fir_filter_stream_stream_axis_0_shift_reg_6_reg(5),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_7_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state3,
      D => fir_filter_stream_stream_axis_0_shift_reg_8_reg(0),
      Q => fir_filter_stream_stream_axis_0_shift_reg_7_reg(0),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_7_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state3,
      D => fir_filter_stream_stream_axis_0_shift_reg_8_reg(1),
      Q => fir_filter_stream_stream_axis_0_shift_reg_7_reg(1),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_7_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state3,
      D => fir_filter_stream_stream_axis_0_shift_reg_8_reg(2),
      Q => fir_filter_stream_stream_axis_0_shift_reg_7_reg(2),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_7_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state3,
      D => fir_filter_stream_stream_axis_0_shift_reg_8_reg(3),
      Q => fir_filter_stream_stream_axis_0_shift_reg_7_reg(3),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_7_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state3,
      D => fir_filter_stream_stream_axis_0_shift_reg_8_reg(4),
      Q => fir_filter_stream_stream_axis_0_shift_reg_7_reg(4),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_7_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state3,
      D => fir_filter_stream_stream_axis_0_shift_reg_8_reg(5),
      Q => fir_filter_stream_stream_axis_0_shift_reg_7_reg(5),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_8_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state4,
      D => fir_filter_stream_stream_axis_0_shift_reg_9_reg(0),
      Q => fir_filter_stream_stream_axis_0_shift_reg_8_reg(0),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_8_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state4,
      D => fir_filter_stream_stream_axis_0_shift_reg_9_reg(1),
      Q => fir_filter_stream_stream_axis_0_shift_reg_8_reg(1),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_8_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state4,
      D => fir_filter_stream_stream_axis_0_shift_reg_9_reg(2),
      Q => fir_filter_stream_stream_axis_0_shift_reg_8_reg(2),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_8_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state4,
      D => fir_filter_stream_stream_axis_0_shift_reg_9_reg(3),
      Q => fir_filter_stream_stream_axis_0_shift_reg_8_reg(3),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_8_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state4,
      D => fir_filter_stream_stream_axis_0_shift_reg_9_reg(4),
      Q => fir_filter_stream_stream_axis_0_shift_reg_8_reg(4),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_8_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state4,
      D => fir_filter_stream_stream_axis_0_shift_reg_9_reg(5),
      Q => fir_filter_stream_stream_axis_0_shift_reg_8_reg(5),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_9_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state4,
      D => x_fu_337_p3(10),
      Q => fir_filter_stream_stream_axis_0_shift_reg_9_reg(0),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_9_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state4,
      D => x_fu_337_p3(11),
      Q => fir_filter_stream_stream_axis_0_shift_reg_9_reg(1),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_9_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state4,
      D => x_fu_337_p3(12),
      Q => fir_filter_stream_stream_axis_0_shift_reg_9_reg(2),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_9_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state4,
      D => x_fu_337_p3(13),
      Q => fir_filter_stream_stream_axis_0_shift_reg_9_reg(3),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_9_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state4,
      D => x_fu_337_p3(14),
      Q => fir_filter_stream_stream_axis_0_shift_reg_9_reg(4),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_9_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state4,
      D => x_fu_337_p3(15),
      Q => fir_filter_stream_stream_axis_0_shift_reg_9_reg(5),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state3,
      D => fir_filter_stream_stream_axis_0_shift_reg_1_reg(0),
      Q => fir_filter_stream_stream_axis_0_shift_reg_reg(0),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state3,
      D => fir_filter_stream_stream_axis_0_shift_reg_1_reg(1),
      Q => fir_filter_stream_stream_axis_0_shift_reg_reg(1),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state3,
      D => fir_filter_stream_stream_axis_0_shift_reg_1_reg(2),
      Q => fir_filter_stream_stream_axis_0_shift_reg_reg(2),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state3,
      D => fir_filter_stream_stream_axis_0_shift_reg_1_reg(3),
      Q => fir_filter_stream_stream_axis_0_shift_reg_reg(3),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state3,
      D => fir_filter_stream_stream_axis_0_shift_reg_1_reg(4),
      Q => fir_filter_stream_stream_axis_0_shift_reg_reg(4),
      R => '0'
    );
\fir_filter_stream_stream_axis_0_shift_reg_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state3,
      D => fir_filter_stream_stream_axis_0_shift_reg_1_reg(5),
      Q => fir_filter_stream_stream_axis_0_shift_reg_reg(5),
      R => '0'
    );
\p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state4,
      D => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg(0),
      Q => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg(0),
      R => '0'
    );
\p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state4,
      D => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg(1),
      Q => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg(1),
      R => '0'
    );
\p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state4,
      D => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg(2),
      Q => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg(2),
      R => '0'
    );
\p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state4,
      D => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg(3),
      Q => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg(3),
      R => '0'
    );
\p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state4,
      D => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg(4),
      Q => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg(4),
      R => '0'
    );
\p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state4,
      D => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg(5),
      Q => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg(5),
      R => '0'
    );
\p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_2_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state2,
      D => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_8_reg_584_reg(0),
      Q => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_2_reg(0),
      R => '0'
    );
\p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_2_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state2,
      D => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_8_reg_584_reg(1),
      Q => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_2_reg(1),
      R => '0'
    );
\p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_2_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state2,
      D => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_8_reg_584_reg(2),
      Q => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_2_reg(2),
      R => '0'
    );
\p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_2_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state2,
      D => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_8_reg_584_reg(3),
      Q => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_2_reg(3),
      R => '0'
    );
\p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_2_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state2,
      D => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_8_reg_584_reg(4),
      Q => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_2_reg(4),
      R => '0'
    );
\p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_2_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state2,
      D => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_8_reg_584_reg(5),
      Q => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_2_reg(5),
      R => '0'
    );
\p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_3_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => in_stream_TREADY_int_regslice,
      D => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_4_reg(0),
      Q => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_3_reg(0),
      R => '0'
    );
\p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_3_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => in_stream_TREADY_int_regslice,
      D => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_4_reg(1),
      Q => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_3_reg(1),
      R => '0'
    );
\p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_3_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => in_stream_TREADY_int_regslice,
      D => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_4_reg(2),
      Q => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_3_reg(2),
      R => '0'
    );
\p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_3_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => in_stream_TREADY_int_regslice,
      D => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_4_reg(3),
      Q => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_3_reg(3),
      R => '0'
    );
\p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_3_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => in_stream_TREADY_int_regslice,
      D => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_4_reg(4),
      Q => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_3_reg(4),
      R => '0'
    );
\p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_3_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => in_stream_TREADY_int_regslice,
      D => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_4_reg(5),
      Q => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_3_reg(5),
      R => '0'
    );
\p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_4_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state2,
      D => fir_filter_stream_stream_axis_0_shift_reg_reg(0),
      Q => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_4_reg(0),
      R => '0'
    );
\p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_4_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state2,
      D => fir_filter_stream_stream_axis_0_shift_reg_reg(1),
      Q => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_4_reg(1),
      R => '0'
    );
\p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_4_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state2,
      D => fir_filter_stream_stream_axis_0_shift_reg_reg(2),
      Q => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_4_reg(2),
      R => '0'
    );
\p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_4_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state2,
      D => fir_filter_stream_stream_axis_0_shift_reg_reg(3),
      Q => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_4_reg(3),
      R => '0'
    );
\p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_4_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state2,
      D => fir_filter_stream_stream_axis_0_shift_reg_reg(4),
      Q => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_4_reg(4),
      R => '0'
    );
\p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_4_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state2,
      D => fir_filter_stream_stream_axis_0_shift_reg_reg(5),
      Q => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_4_reg(5),
      R => '0'
    );
\p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state2,
      D => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_2_reg(0),
      Q => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg(0),
      R => '0'
    );
\p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state2,
      D => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_2_reg(1),
      Q => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg(1),
      R => '0'
    );
\p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state2,
      D => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_2_reg(2),
      Q => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg(2),
      R => '0'
    );
\p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state2,
      D => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_2_reg(3),
      Q => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg(3),
      R => '0'
    );
\p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state2,
      D => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_2_reg(4),
      Q => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg(4),
      R => '0'
    );
\p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state2,
      D => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_2_reg(5),
      Q => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg(5),
      R => '0'
    );
\p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_8_reg_584_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state1,
      D => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_3_reg(0),
      Q => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_8_reg_584_reg(0),
      R => '0'
    );
\p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_8_reg_584_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state1,
      D => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_3_reg(1),
      Q => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_8_reg_584_reg(1),
      R => '0'
    );
\p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_8_reg_584_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state1,
      D => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_3_reg(2),
      Q => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_8_reg_584_reg(2),
      R => '0'
    );
\p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_8_reg_584_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state1,
      D => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_3_reg(3),
      Q => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_8_reg_584_reg(3),
      R => '0'
    );
\p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_8_reg_584_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state1,
      D => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_3_reg(4),
      Q => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_8_reg_584_reg(4),
      R => '0'
    );
\p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_8_reg_584_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state1,
      D => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_3_reg(5),
      Q => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_8_reg_584_reg(5),
      R => '0'
    );
\p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state4,
      D => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg(0),
      Q => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_10_fu_391_p1(10),
      R => '0'
    );
\p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state4,
      D => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg(1),
      Q => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_10_fu_391_p1(11),
      R => '0'
    );
\p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state4,
      D => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg(2),
      Q => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_10_fu_391_p1(12),
      R => '0'
    );
\p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state4,
      D => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg(3),
      Q => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_10_fu_391_p1(13),
      R => '0'
    );
\p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state4,
      D => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg(4),
      Q => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_10_fu_391_p1(14),
      R => '0'
    );
\p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_CS_fsm_state4,
      D => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_1_reg(5),
      Q => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_10_fu_391_p1(15),
      R => '0'
    );
regslice_both_in_stream_V_data_V_U: entity work.design_1_fir_filter_0_1_fir_filter_regslice_both
     port map (
      D(0) => ap_NS_fsm(1),
      E(0) => in_stream_TREADY_int_regslice,
      Q(0) => in_stream_TVALID_int_regslice,
      SR(0) => ap_rst_n_inv,
      ack_in_t_reg_0 => in_stream_TREADY,
      \ap_CS_fsm_reg[1]\(6) => ap_CS_fsm_state7,
      \ap_CS_fsm_reg[1]\(5) => ap_CS_fsm_state6,
      \ap_CS_fsm_reg[1]\(4) => ap_CS_fsm_state5,
      \ap_CS_fsm_reg[1]\(3) => ap_CS_fsm_state4,
      \ap_CS_fsm_reg[1]\(2) => ap_CS_fsm_state3,
      \ap_CS_fsm_reg[1]\(1) => ap_CS_fsm_state2,
      \ap_CS_fsm_reg[1]\(0) => ap_CS_fsm_state1,
      ap_clk => ap_clk,
      \data_p1_reg[5]_0\(5) => regslice_both_in_stream_V_data_V_U_n_5,
      \data_p1_reg[5]_0\(4) => regslice_both_in_stream_V_data_V_U_n_6,
      \data_p1_reg[5]_0\(3) => regslice_both_in_stream_V_data_V_U_n_7,
      \data_p1_reg[5]_0\(2) => regslice_both_in_stream_V_data_V_U_n_8,
      \data_p1_reg[5]_0\(1) => regslice_both_in_stream_V_data_V_U_n_9,
      \data_p1_reg[5]_0\(0) => regslice_both_in_stream_V_data_V_U_n_10,
      grp_fu_533_ce => grp_fu_533_ce,
      in_stream_TDATA(5 downto 0) => in_stream_TDATA(5 downto 0),
      in_stream_TVALID => in_stream_TVALID
    );
regslice_both_in_stream_V_last_V_U: entity work.\design_1_fir_filter_0_1_fir_filter_regslice_both__parameterized1\
     port map (
      Q(0) => in_stream_TVALID_int_regslice,
      SR(0) => ap_rst_n_inv,
      ack_in_t_reg_0(0) => ap_CS_fsm_state1,
      ap_clk => ap_clk,
      \data_p1_reg[0]_0\ => regslice_both_in_stream_V_last_V_U_n_0,
      in_stream_TLAST(0) => in_stream_TLAST(0),
      in_stream_TVALID => in_stream_TVALID
    );
regslice_both_out_stream_V_data_V_U: entity work.design_1_fir_filter_0_1_fir_filter_regslice_both_0
     port map (
      D(2 downto 1) => ap_NS_fsm(6 downto 5),
      D(0) => ap_NS_fsm(0),
      E(0) => load_p2,
      Q(5) => ap_CS_fsm_state7,
      Q(4) => ap_CS_fsm_state6,
      Q(3) => ap_CS_fsm_state5,
      Q(2) => ap_CS_fsm_state4,
      Q(1) => ap_CS_fsm_state3,
      Q(0) => ap_CS_fsm_state1,
      SR(0) => ap_rst_n_inv,
      \ap_CS_fsm_reg[0]\(0) => in_stream_TVALID_int_regslice,
      ap_clk => ap_clk,
      ap_rst_n => ap_rst_n,
      \data_p2_reg[26]_0\(26 downto 0) => out_stream_TDATA_int_regslice(26 downto 0),
      grp_fu_563_ce => grp_fu_563_ce,
      out_stream_TDATA(26) => \^out_stream_tdata\(30),
      out_stream_TDATA(25 downto 0) => \^out_stream_tdata\(25 downto 0),
      out_stream_TREADY => out_stream_TREADY,
      out_stream_TREADY_int_regslice => out_stream_TREADY_int_regslice,
      out_stream_TVALID => out_stream_TVALID
    );
regslice_both_out_stream_V_keep_V_U: entity work.\design_1_fir_filter_0_1_fir_filter_regslice_both__parameterized0\
     port map (
      E(0) => load_p2,
      Q(0) => ap_CS_fsm_state6,
      SR(0) => ap_rst_n_inv,
      ap_clk => ap_clk,
      out_stream_TREADY => out_stream_TREADY,
      out_stream_TREADY_int_regslice => out_stream_TREADY_int_regslice,
      out_stream_TSTRB(0) => \^out_stream_tstrb\(2)
    );
regslice_both_out_stream_V_last_V_U: entity work.\design_1_fir_filter_0_1_fir_filter_regslice_both__parameterized1_1\
     port map (
      Q(0) => ap_CS_fsm_state6,
      SR(0) => ap_rst_n_inv,
      ap_clk => ap_clk,
      curr_pkt_last_reg_574 => curr_pkt_last_reg_574,
      out_stream_TLAST(0) => out_stream_TLAST(0),
      out_stream_TREADY => out_stream_TREADY,
      out_stream_TREADY_int_regslice => out_stream_TREADY_int_regslice
    );
\tmp10_reg_608[13]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg(2),
      I1 => fir_filter_stream_stream_axis_0_shift_reg_8_reg(2),
      O => \tmp10_reg_608[13]_i_2_n_0\
    );
\tmp10_reg_608[13]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg(1),
      I1 => fir_filter_stream_stream_axis_0_shift_reg_8_reg(1),
      O => \tmp10_reg_608[13]_i_3_n_0\
    );
\tmp10_reg_608[13]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => fir_filter_stream_stream_axis_0_shift_reg_8_reg(0),
      I1 => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg(0),
      O => \tmp10_reg_608[13]_i_4_n_0\
    );
\tmp10_reg_608[13]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8778"
    )
        port map (
      I0 => fir_filter_stream_stream_axis_0_shift_reg_8_reg(2),
      I1 => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg(2),
      I2 => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg(3),
      I3 => fir_filter_stream_stream_axis_0_shift_reg_8_reg(3),
      O => \tmp10_reg_608[13]_i_5_n_0\
    );
\tmp10_reg_608[13]_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8778"
    )
        port map (
      I0 => fir_filter_stream_stream_axis_0_shift_reg_8_reg(1),
      I1 => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg(1),
      I2 => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg(2),
      I3 => fir_filter_stream_stream_axis_0_shift_reg_8_reg(2),
      O => \tmp10_reg_608[13]_i_6_n_0\
    );
\tmp10_reg_608[13]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8778"
    )
        port map (
      I0 => fir_filter_stream_stream_axis_0_shift_reg_8_reg(0),
      I1 => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg(0),
      I2 => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg(1),
      I3 => fir_filter_stream_stream_axis_0_shift_reg_8_reg(1),
      O => \tmp10_reg_608[13]_i_7_n_0\
    );
\tmp10_reg_608[13]_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => fir_filter_stream_stream_axis_0_shift_reg_8_reg(0),
      I1 => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg(0),
      O => \tmp10_reg_608[13]_i_8_n_0\
    );
\tmp10_reg_608[16]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg(4),
      I1 => fir_filter_stream_stream_axis_0_shift_reg_8_reg(4),
      O => \tmp10_reg_608[16]_i_2_n_0\
    );
\tmp10_reg_608[16]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg(3),
      I1 => fir_filter_stream_stream_axis_0_shift_reg_8_reg(3),
      O => \tmp10_reg_608[16]_i_3_n_0\
    );
\tmp10_reg_608[16]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg(5),
      I1 => fir_filter_stream_stream_axis_0_shift_reg_8_reg(5),
      O => \tmp10_reg_608[16]_i_4_n_0\
    );
\tmp10_reg_608[16]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8778"
    )
        port map (
      I0 => fir_filter_stream_stream_axis_0_shift_reg_8_reg(4),
      I1 => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg(4),
      I2 => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg(5),
      I3 => fir_filter_stream_stream_axis_0_shift_reg_8_reg(5),
      O => \tmp10_reg_608[16]_i_5_n_0\
    );
\tmp10_reg_608[16]_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8778"
    )
        port map (
      I0 => fir_filter_stream_stream_axis_0_shift_reg_8_reg(3),
      I1 => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg(3),
      I2 => p_ZZ10fir_filterRN3hls6streamINS_4axisI6ap_intILi32EELm0ELm0ELm0ELh56ELb0EEELi0EE_7_reg_596_reg(4),
      I3 => fir_filter_stream_stream_axis_0_shift_reg_8_reg(4),
      O => \tmp10_reg_608[16]_i_6_n_0\
    );
\tmp10_reg_608_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state3,
      D => p_0_in(0),
      Q => \tmp10_reg_608_reg_n_0_[10]\,
      R => '0'
    );
\tmp10_reg_608_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state3,
      D => p_0_in(1),
      Q => \tmp10_reg_608_reg_n_0_[11]\,
      R => '0'
    );
\tmp10_reg_608_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state3,
      D => p_0_in(2),
      Q => \tmp10_reg_608_reg_n_0_[12]\,
      R => '0'
    );
\tmp10_reg_608_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state3,
      D => p_0_in(3),
      Q => \tmp10_reg_608_reg_n_0_[13]\,
      R => '0'
    );
\tmp10_reg_608_reg[13]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \tmp10_reg_608_reg[13]_i_1_n_0\,
      CO(2) => \tmp10_reg_608_reg[13]_i_1_n_1\,
      CO(1) => \tmp10_reg_608_reg[13]_i_1_n_2\,
      CO(0) => \tmp10_reg_608_reg[13]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => \tmp10_reg_608[13]_i_2_n_0\,
      DI(2) => \tmp10_reg_608[13]_i_3_n_0\,
      DI(1) => \tmp10_reg_608[13]_i_4_n_0\,
      DI(0) => '0',
      O(3 downto 0) => p_0_in(3 downto 0),
      S(3) => \tmp10_reg_608[13]_i_5_n_0\,
      S(2) => \tmp10_reg_608[13]_i_6_n_0\,
      S(1) => \tmp10_reg_608[13]_i_7_n_0\,
      S(0) => \tmp10_reg_608[13]_i_8_n_0\
    );
\tmp10_reg_608_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state3,
      D => p_0_in(4),
      Q => \tmp10_reg_608_reg_n_0_[14]\,
      R => '0'
    );
\tmp10_reg_608_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state3,
      D => p_0_in(5),
      Q => \tmp10_reg_608_reg_n_0_[15]\,
      R => '0'
    );
\tmp10_reg_608_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state3,
      D => p_0_in(6),
      Q => p_shl27_fu_413_p10,
      R => '0'
    );
\tmp10_reg_608_reg[16]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \tmp10_reg_608_reg[13]_i_1_n_0\,
      CO(3 downto 2) => \NLW_tmp10_reg_608_reg[16]_i_1_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \tmp10_reg_608_reg[16]_i_1_n_2\,
      CO(0) => \tmp10_reg_608_reg[16]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1) => \tmp10_reg_608[16]_i_2_n_0\,
      DI(0) => \tmp10_reg_608[16]_i_3_n_0\,
      O(3) => \NLW_tmp10_reg_608_reg[16]_i_1_O_UNCONNECTED\(3),
      O(2 downto 0) => p_0_in(6 downto 4),
      S(3) => '0',
      S(2) => \tmp10_reg_608[16]_i_4_n_0\,
      S(1) => \tmp10_reg_608[16]_i_5_n_0\,
      S(0) => \tmp10_reg_608[16]_i_6_n_0\
    );
\trunc_ln18_reg_579_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state1,
      D => regslice_both_in_stream_V_data_V_U_n_10,
      Q => x_fu_337_p3(10),
      R => '0'
    );
\trunc_ln18_reg_579_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state1,
      D => regslice_both_in_stream_V_data_V_U_n_9,
      Q => x_fu_337_p3(11),
      R => '0'
    );
\trunc_ln18_reg_579_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state1,
      D => regslice_both_in_stream_V_data_V_U_n_8,
      Q => x_fu_337_p3(12),
      R => '0'
    );
\trunc_ln18_reg_579_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state1,
      D => regslice_both_in_stream_V_data_V_U_n_7,
      Q => x_fu_337_p3(13),
      R => '0'
    );
\trunc_ln18_reg_579_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state1,
      D => regslice_both_in_stream_V_data_V_U_n_6,
      Q => x_fu_337_p3(14),
      R => '0'
    );
\trunc_ln18_reg_579_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_CS_fsm_state1,
      D => regslice_both_in_stream_V_data_V_U_n_5,
      Q => x_fu_337_p3(15),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_fir_filter_0_1 is
  port (
    ap_clk : in STD_LOGIC;
    ap_rst_n : in STD_LOGIC;
    in_stream_TDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    in_stream_TKEEP : in STD_LOGIC_VECTOR ( 3 downto 0 );
    in_stream_TLAST : in STD_LOGIC_VECTOR ( 0 to 0 );
    in_stream_TREADY : out STD_LOGIC;
    in_stream_TSTRB : in STD_LOGIC_VECTOR ( 3 downto 0 );
    in_stream_TVALID : in STD_LOGIC;
    out_stream_TDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    out_stream_TKEEP : out STD_LOGIC_VECTOR ( 3 downto 0 );
    out_stream_TLAST : out STD_LOGIC_VECTOR ( 0 to 0 );
    out_stream_TREADY : in STD_LOGIC;
    out_stream_TSTRB : out STD_LOGIC_VECTOR ( 3 downto 0 );
    out_stream_TVALID : out STD_LOGIC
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
  attribute SDX_KERNEL : string;
  attribute SDX_KERNEL of inst : label is "true";
  attribute SDX_KERNEL_SYNTH_INST : string;
  attribute SDX_KERNEL_SYNTH_INST of inst : label is "inst";
  attribute SDX_KERNEL_TYPE : string;
  attribute SDX_KERNEL_TYPE of inst : label is "hls";
  attribute ap_ST_fsm_state1 : string;
  attribute ap_ST_fsm_state1 of inst : label is "7'b0000001";
  attribute ap_ST_fsm_state2 : string;
  attribute ap_ST_fsm_state2 of inst : label is "7'b0000010";
  attribute ap_ST_fsm_state3 : string;
  attribute ap_ST_fsm_state3 of inst : label is "7'b0000100";
  attribute ap_ST_fsm_state4 : string;
  attribute ap_ST_fsm_state4 of inst : label is "7'b0001000";
  attribute ap_ST_fsm_state5 : string;
  attribute ap_ST_fsm_state5 of inst : label is "7'b0010000";
  attribute ap_ST_fsm_state6 : string;
  attribute ap_ST_fsm_state6 of inst : label is "7'b0100000";
  attribute ap_ST_fsm_state7 : string;
  attribute ap_ST_fsm_state7 of inst : label is "7'b1000000";
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of ap_clk : signal is "xilinx.com:signal:clock:1.0 ap_clk CLK";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of ap_clk : signal is "slave";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of ap_clk : signal is "XIL_INTERFACENAME ap_clk, ASSOCIATED_BUSIF in_stream:out_stream, ASSOCIATED_RESET ap_rst_n, FREQ_HZ 81247969, FREQ_TOLERANCE_HZ 0, PHASE 0, CLK_DOMAIN design_1_mig_7series_0_0_ui_clk, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of ap_rst_n : signal is "xilinx.com:signal:reset:1.0 ap_rst_n RST";
  attribute X_INTERFACE_MODE of ap_rst_n : signal is "slave";
  attribute X_INTERFACE_PARAMETER of ap_rst_n : signal is "XIL_INTERFACENAME ap_rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of in_stream_TREADY : signal is "xilinx.com:interface:axis:1.0 in_stream TREADY";
  attribute X_INTERFACE_INFO of in_stream_TVALID : signal is "xilinx.com:interface:axis:1.0 in_stream TVALID";
  attribute X_INTERFACE_INFO of out_stream_TREADY : signal is "xilinx.com:interface:axis:1.0 out_stream TREADY";
  attribute X_INTERFACE_INFO of out_stream_TVALID : signal is "xilinx.com:interface:axis:1.0 out_stream TVALID";
  attribute X_INTERFACE_INFO of in_stream_TDATA : signal is "xilinx.com:interface:axis:1.0 in_stream TDATA";
  attribute X_INTERFACE_MODE of in_stream_TDATA : signal is "slave";
  attribute X_INTERFACE_PARAMETER of in_stream_TDATA : signal is "XIL_INTERFACENAME in_stream, TUSER_WIDTH 0, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 1, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 81247969, PHASE 0, CLK_DOMAIN design_1_mig_7series_0_0_ui_clk, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of in_stream_TKEEP : signal is "xilinx.com:interface:axis:1.0 in_stream TKEEP";
  attribute X_INTERFACE_INFO of in_stream_TLAST : signal is "xilinx.com:interface:axis:1.0 in_stream TLAST";
  attribute X_INTERFACE_INFO of in_stream_TSTRB : signal is "xilinx.com:interface:axis:1.0 in_stream TSTRB";
  attribute X_INTERFACE_INFO of out_stream_TDATA : signal is "xilinx.com:interface:axis:1.0 out_stream TDATA";
  attribute X_INTERFACE_MODE of out_stream_TDATA : signal is "master";
  attribute X_INTERFACE_PARAMETER of out_stream_TDATA : signal is "XIL_INTERFACENAME out_stream, TUSER_WIDTH 0, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 1, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 81247969, PHASE 0, CLK_DOMAIN design_1_mig_7series_0_0_ui_clk, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of out_stream_TKEEP : signal is "xilinx.com:interface:axis:1.0 out_stream TKEEP";
  attribute X_INTERFACE_INFO of out_stream_TLAST : signal is "xilinx.com:interface:axis:1.0 out_stream TLAST";
  attribute X_INTERFACE_INFO of out_stream_TSTRB : signal is "xilinx.com:interface:axis:1.0 out_stream TSTRB";
begin
inst: entity work.design_1_fir_filter_0_1_fir_filter
     port map (
      ap_clk => ap_clk,
      ap_rst_n => ap_rst_n,
      in_stream_TDATA(31 downto 6) => B"00000000000000000000000000",
      in_stream_TDATA(5 downto 0) => in_stream_TDATA(5 downto 0),
      in_stream_TKEEP(3 downto 0) => B"0000",
      in_stream_TLAST(0) => in_stream_TLAST(0),
      in_stream_TREADY => in_stream_TREADY,
      in_stream_TSTRB(3 downto 0) => B"0000",
      in_stream_TVALID => in_stream_TVALID,
      out_stream_TDATA(31 downto 0) => out_stream_TDATA(31 downto 0),
      out_stream_TKEEP(3 downto 0) => out_stream_TKEEP(3 downto 0),
      out_stream_TLAST(0) => out_stream_TLAST(0),
      out_stream_TREADY => out_stream_TREADY,
      out_stream_TSTRB(3 downto 0) => out_stream_TSTRB(3 downto 0),
      out_stream_TVALID => out_stream_TVALID
    );
end STRUCTURE;
