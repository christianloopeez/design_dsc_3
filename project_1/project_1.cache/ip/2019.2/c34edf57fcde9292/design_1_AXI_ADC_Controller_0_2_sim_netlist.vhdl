-- Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
-- Date        : Tue Dec 16 20:28:31 2025
-- Host        : LAPTOP-E5BAQ96U running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_1_AXI_ADC_Controller_0_2_sim_netlist.vhdl
-- Design      : design_1_AXI_ADC_Controller_0_2
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z010clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_FSM is
  port (
    CS_reg_0 : out STD_LOGIC;
    DRDY_reg_0 : out STD_LOGIC;
    \FSM_sequential_state_reg[0]_0\ : out STD_LOGIC;
    E : out STD_LOGIC_VECTOR ( 0 to 0 );
    en_Shift_reg_0 : out STD_LOGIC_VECTOR ( 0 to 0 );
    \FSM_sequential_state_reg[1]_0\ : out STD_LOGIC;
    \FSM_sequential_state_reg[1]_1\ : out STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    DRDY_reg_1 : in STD_LOGIC;
    state : in STD_LOGIC_VECTOR ( 1 downto 0 );
    sample_tick : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 0 to 0 );
    p_0_in : in STD_LOGIC;
    \FSM_sequential_state_reg[0]_1\ : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_FSM;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_FSM is
  signal CS_i_1_n_0 : STD_LOGIC;
  signal \^cs_reg_0\ : STD_LOGIC;
  signal DRDY_i_1_n_0 : STD_LOGIC;
  signal \^drdy_reg_0\ : STD_LOGIC;
  signal \FSM_sequential_state[0]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[1]_i_1_n_0\ : STD_LOGIC;
  signal en_Shift : STD_LOGIC;
  signal en_Shift_i_1_n_0 : STD_LOGIC;
  signal \state__0\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of DRDY_i_1 : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \FSM_sequential_state[0]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \FSM_sequential_state[0]_i_1__0\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \FSM_sequential_state[1]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \FSM_sequential_state[1]_i_1__0\ : label is "soft_lutpair1";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[0]\ : label is "start_conv:01,shifting:10,idle:00,done:11";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[1]\ : label is "start_conv:01,shifting:10,idle:00,done:11";
  attribute SOFT_HLUTNM of \bit_count[4]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of en_Shift_i_1 : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \s_reg[13]_i_1\ : label is "soft_lutpair3";
begin
  CS_reg_0 <= \^cs_reg_0\;
  DRDY_reg_0 <= \^drdy_reg_0\;
CS_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \state__0\(1),
      O => CS_i_1_n_0
    );
CS_reg: unisim.vcomponents.FDPE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => CS_i_1_n_0,
      PRE => DRDY_reg_1,
      Q => \^cs_reg_0\
    );
DRDY_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \state__0\(1),
      O => DRDY_i_1_n_0
    );
DRDY_reg: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => DRDY_reg_1,
      D => DRDY_i_1_n_0,
      Q => \^drdy_reg_0\
    );
\FSM_sequential_state[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00B83330"
    )
        port map (
      I0 => p_0_in,
      I1 => \state__0\(1),
      I2 => \FSM_sequential_state_reg[0]_1\,
      I3 => \state__0\(0),
      I4 => sample_tick,
      O => \FSM_sequential_state[0]_i_1_n_0\
    );
\FSM_sequential_state[0]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B510"
    )
        port map (
      I0 => state(1),
      I1 => \^drdy_reg_0\,
      I2 => state(0),
      I3 => Q(0),
      O => \FSM_sequential_state_reg[1]_1\
    );
\FSM_sequential_state[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"62"
    )
        port map (
      I0 => \state__0\(1),
      I1 => \state__0\(0),
      I2 => sample_tick,
      O => \FSM_sequential_state[1]_i_1_n_0\
    );
\FSM_sequential_state[1]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EA40"
    )
        port map (
      I0 => state(1),
      I1 => \^drdy_reg_0\,
      I2 => state(0),
      I3 => Q(0),
      O => \FSM_sequential_state_reg[1]_0\
    );
\FSM_sequential_state_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => DRDY_reg_1,
      D => \FSM_sequential_state[0]_i_1_n_0\,
      Q => \state__0\(0)
    );
\FSM_sequential_state_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => DRDY_reg_1,
      D => \FSM_sequential_state[1]_i_1_n_0\,
      Q => \state__0\(1)
    );
\bit_count[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \^cs_reg_0\,
      I1 => en_Shift,
      O => E(0)
    );
en_Shift_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"40"
    )
        port map (
      I0 => \state__0\(0),
      I1 => sample_tick,
      I2 => \state__0\(1),
      O => en_Shift_i_1_n_0
    );
en_Shift_reg: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => DRDY_reg_1,
      D => en_Shift_i_1_n_0,
      Q => en_Shift
    );
internal_start_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => state(0),
      I1 => \^drdy_reg_0\,
      O => \FSM_sequential_state_reg[0]_0\
    );
\s_reg[13]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => en_Shift,
      I1 => \^cs_reg_0\,
      O => en_Shift_reg_0(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_MovingAverage is
  port (
    s00_axi_aresetn_0 : out STD_LOGIC;
    \data_out_reg[11]_0\ : out STD_LOGIC_VECTOR ( 11 downto 0 );
    s00_axi_aresetn : in STD_LOGIC;
    E : in STD_LOGIC_VECTOR ( 0 to 0 );
    \pipe_regs_reg[0][11]_0\ : in STD_LOGIC_VECTOR ( 11 downto 0 );
    s00_axi_aclk : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_MovingAverage;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_MovingAverage is
  signal \data_out[11]_i_100_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_101_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_10_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_14_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_19_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_20_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_21_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_22_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_23_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_24_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_25_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_26_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_27_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_28_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_29_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_2_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_30_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_31_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_32_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_33_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_34_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_35_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_36_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_37_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_38_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_39_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_3_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_40_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_41_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_42_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_43_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_44_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_45_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_46_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_47_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_48_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_49_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_4_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_50_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_51_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_52_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_53_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_54_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_55_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_56_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_57_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_58_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_59_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_5_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_60_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_61_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_68_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_69_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_6_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_70_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_71_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_72_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_73_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_74_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_75_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_76_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_77_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_78_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_79_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_7_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_80_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_81_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_82_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_83_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_84_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_85_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_86_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_87_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_88_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_89_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_8_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_90_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_91_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_92_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_93_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_94_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_95_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_96_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_97_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_98_n_0\ : STD_LOGIC;
  signal \data_out[11]_i_99_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_10_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_11_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_12_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_13_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_15_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_16_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_17_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_18_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_19_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_20_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_21_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_25_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_26_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_27_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_28_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_29_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_30_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_31_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_32_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_33_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_34_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_35_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_36_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_37_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_38_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_39_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_3_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_40_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_41_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_42_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_43_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_44_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_45_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_46_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_47_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_48_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_49_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_4_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_50_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_51_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_52_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_53_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_54_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_5_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_6_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_7_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_8_n_0\ : STD_LOGIC;
  signal \data_out[3]_i_9_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_10_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_11_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_12_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_17_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_18_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_19_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_20_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_21_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_22_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_23_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_24_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_25_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_26_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_27_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_28_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_29_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_2_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_30_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_31_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_32_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_33_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_34_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_35_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_36_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_37_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_38_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_39_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_3_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_40_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_41_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_42_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_43_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_44_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_45_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_46_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_47_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_48_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_49_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_4_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_52_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_53_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_54_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_55_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_56_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_57_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_58_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_59_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_5_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_60_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_61_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_62_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_63_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_64_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_65_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_6_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_7_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_8_n_0\ : STD_LOGIC;
  signal \data_out[7]_i_9_n_0\ : STD_LOGIC;
  signal \data_out_reg[11]_i_11_n_2\ : STD_LOGIC;
  signal \data_out_reg[11]_i_11_n_7\ : STD_LOGIC;
  signal \data_out_reg[11]_i_12_n_2\ : STD_LOGIC;
  signal \data_out_reg[11]_i_12_n_7\ : STD_LOGIC;
  signal \data_out_reg[11]_i_13_n_0\ : STD_LOGIC;
  signal \data_out_reg[11]_i_13_n_2\ : STD_LOGIC;
  signal \data_out_reg[11]_i_13_n_3\ : STD_LOGIC;
  signal \data_out_reg[11]_i_13_n_5\ : STD_LOGIC;
  signal \data_out_reg[11]_i_13_n_6\ : STD_LOGIC;
  signal \data_out_reg[11]_i_13_n_7\ : STD_LOGIC;
  signal \data_out_reg[11]_i_15_n_0\ : STD_LOGIC;
  signal \data_out_reg[11]_i_15_n_1\ : STD_LOGIC;
  signal \data_out_reg[11]_i_15_n_2\ : STD_LOGIC;
  signal \data_out_reg[11]_i_15_n_3\ : STD_LOGIC;
  signal \data_out_reg[11]_i_15_n_4\ : STD_LOGIC;
  signal \data_out_reg[11]_i_15_n_5\ : STD_LOGIC;
  signal \data_out_reg[11]_i_15_n_6\ : STD_LOGIC;
  signal \data_out_reg[11]_i_15_n_7\ : STD_LOGIC;
  signal \data_out_reg[11]_i_16_n_0\ : STD_LOGIC;
  signal \data_out_reg[11]_i_16_n_1\ : STD_LOGIC;
  signal \data_out_reg[11]_i_16_n_2\ : STD_LOGIC;
  signal \data_out_reg[11]_i_16_n_3\ : STD_LOGIC;
  signal \data_out_reg[11]_i_16_n_4\ : STD_LOGIC;
  signal \data_out_reg[11]_i_16_n_5\ : STD_LOGIC;
  signal \data_out_reg[11]_i_16_n_6\ : STD_LOGIC;
  signal \data_out_reg[11]_i_16_n_7\ : STD_LOGIC;
  signal \data_out_reg[11]_i_17_n_0\ : STD_LOGIC;
  signal \data_out_reg[11]_i_17_n_1\ : STD_LOGIC;
  signal \data_out_reg[11]_i_17_n_2\ : STD_LOGIC;
  signal \data_out_reg[11]_i_17_n_3\ : STD_LOGIC;
  signal \data_out_reg[11]_i_17_n_4\ : STD_LOGIC;
  signal \data_out_reg[11]_i_17_n_5\ : STD_LOGIC;
  signal \data_out_reg[11]_i_17_n_6\ : STD_LOGIC;
  signal \data_out_reg[11]_i_17_n_7\ : STD_LOGIC;
  signal \data_out_reg[11]_i_18_n_0\ : STD_LOGIC;
  signal \data_out_reg[11]_i_18_n_1\ : STD_LOGIC;
  signal \data_out_reg[11]_i_18_n_2\ : STD_LOGIC;
  signal \data_out_reg[11]_i_18_n_3\ : STD_LOGIC;
  signal \data_out_reg[11]_i_18_n_4\ : STD_LOGIC;
  signal \data_out_reg[11]_i_18_n_5\ : STD_LOGIC;
  signal \data_out_reg[11]_i_18_n_6\ : STD_LOGIC;
  signal \data_out_reg[11]_i_18_n_7\ : STD_LOGIC;
  signal \data_out_reg[11]_i_1_n_1\ : STD_LOGIC;
  signal \data_out_reg[11]_i_1_n_2\ : STD_LOGIC;
  signal \data_out_reg[11]_i_1_n_3\ : STD_LOGIC;
  signal \data_out_reg[11]_i_62_n_2\ : STD_LOGIC;
  signal \data_out_reg[11]_i_62_n_7\ : STD_LOGIC;
  signal \data_out_reg[11]_i_63_n_2\ : STD_LOGIC;
  signal \data_out_reg[11]_i_63_n_7\ : STD_LOGIC;
  signal \data_out_reg[11]_i_64_n_0\ : STD_LOGIC;
  signal \data_out_reg[11]_i_64_n_1\ : STD_LOGIC;
  signal \data_out_reg[11]_i_64_n_2\ : STD_LOGIC;
  signal \data_out_reg[11]_i_64_n_3\ : STD_LOGIC;
  signal \data_out_reg[11]_i_64_n_4\ : STD_LOGIC;
  signal \data_out_reg[11]_i_64_n_5\ : STD_LOGIC;
  signal \data_out_reg[11]_i_64_n_6\ : STD_LOGIC;
  signal \data_out_reg[11]_i_64_n_7\ : STD_LOGIC;
  signal \data_out_reg[11]_i_65_n_0\ : STD_LOGIC;
  signal \data_out_reg[11]_i_65_n_1\ : STD_LOGIC;
  signal \data_out_reg[11]_i_65_n_2\ : STD_LOGIC;
  signal \data_out_reg[11]_i_65_n_3\ : STD_LOGIC;
  signal \data_out_reg[11]_i_65_n_4\ : STD_LOGIC;
  signal \data_out_reg[11]_i_65_n_5\ : STD_LOGIC;
  signal \data_out_reg[11]_i_65_n_6\ : STD_LOGIC;
  signal \data_out_reg[11]_i_65_n_7\ : STD_LOGIC;
  signal \data_out_reg[11]_i_66_n_0\ : STD_LOGIC;
  signal \data_out_reg[11]_i_66_n_1\ : STD_LOGIC;
  signal \data_out_reg[11]_i_66_n_2\ : STD_LOGIC;
  signal \data_out_reg[11]_i_66_n_3\ : STD_LOGIC;
  signal \data_out_reg[11]_i_66_n_4\ : STD_LOGIC;
  signal \data_out_reg[11]_i_66_n_5\ : STD_LOGIC;
  signal \data_out_reg[11]_i_66_n_6\ : STD_LOGIC;
  signal \data_out_reg[11]_i_66_n_7\ : STD_LOGIC;
  signal \data_out_reg[11]_i_67_n_0\ : STD_LOGIC;
  signal \data_out_reg[11]_i_67_n_1\ : STD_LOGIC;
  signal \data_out_reg[11]_i_67_n_2\ : STD_LOGIC;
  signal \data_out_reg[11]_i_67_n_3\ : STD_LOGIC;
  signal \data_out_reg[11]_i_67_n_4\ : STD_LOGIC;
  signal \data_out_reg[11]_i_67_n_5\ : STD_LOGIC;
  signal \data_out_reg[11]_i_67_n_6\ : STD_LOGIC;
  signal \data_out_reg[11]_i_67_n_7\ : STD_LOGIC;
  signal \data_out_reg[11]_i_9_n_2\ : STD_LOGIC;
  signal \data_out_reg[11]_i_9_n_7\ : STD_LOGIC;
  signal \data_out_reg[3]_i_14_n_0\ : STD_LOGIC;
  signal \data_out_reg[3]_i_14_n_1\ : STD_LOGIC;
  signal \data_out_reg[3]_i_14_n_2\ : STD_LOGIC;
  signal \data_out_reg[3]_i_14_n_3\ : STD_LOGIC;
  signal \data_out_reg[3]_i_14_n_4\ : STD_LOGIC;
  signal \data_out_reg[3]_i_14_n_5\ : STD_LOGIC;
  signal \data_out_reg[3]_i_14_n_6\ : STD_LOGIC;
  signal \data_out_reg[3]_i_14_n_7\ : STD_LOGIC;
  signal \data_out_reg[3]_i_1_n_0\ : STD_LOGIC;
  signal \data_out_reg[3]_i_1_n_1\ : STD_LOGIC;
  signal \data_out_reg[3]_i_1_n_2\ : STD_LOGIC;
  signal \data_out_reg[3]_i_1_n_3\ : STD_LOGIC;
  signal \data_out_reg[3]_i_22_n_0\ : STD_LOGIC;
  signal \data_out_reg[3]_i_22_n_1\ : STD_LOGIC;
  signal \data_out_reg[3]_i_22_n_2\ : STD_LOGIC;
  signal \data_out_reg[3]_i_22_n_3\ : STD_LOGIC;
  signal \data_out_reg[3]_i_22_n_4\ : STD_LOGIC;
  signal \data_out_reg[3]_i_22_n_5\ : STD_LOGIC;
  signal \data_out_reg[3]_i_22_n_6\ : STD_LOGIC;
  signal \data_out_reg[3]_i_22_n_7\ : STD_LOGIC;
  signal \data_out_reg[3]_i_23_n_0\ : STD_LOGIC;
  signal \data_out_reg[3]_i_23_n_1\ : STD_LOGIC;
  signal \data_out_reg[3]_i_23_n_2\ : STD_LOGIC;
  signal \data_out_reg[3]_i_23_n_3\ : STD_LOGIC;
  signal \data_out_reg[3]_i_23_n_4\ : STD_LOGIC;
  signal \data_out_reg[3]_i_23_n_5\ : STD_LOGIC;
  signal \data_out_reg[3]_i_23_n_6\ : STD_LOGIC;
  signal \data_out_reg[3]_i_23_n_7\ : STD_LOGIC;
  signal \data_out_reg[3]_i_24_n_0\ : STD_LOGIC;
  signal \data_out_reg[3]_i_24_n_1\ : STD_LOGIC;
  signal \data_out_reg[3]_i_24_n_2\ : STD_LOGIC;
  signal \data_out_reg[3]_i_24_n_3\ : STD_LOGIC;
  signal \data_out_reg[3]_i_24_n_4\ : STD_LOGIC;
  signal \data_out_reg[3]_i_24_n_5\ : STD_LOGIC;
  signal \data_out_reg[3]_i_24_n_6\ : STD_LOGIC;
  signal \data_out_reg[3]_i_24_n_7\ : STD_LOGIC;
  signal \data_out_reg[3]_i_2_n_0\ : STD_LOGIC;
  signal \data_out_reg[3]_i_2_n_1\ : STD_LOGIC;
  signal \data_out_reg[3]_i_2_n_2\ : STD_LOGIC;
  signal \data_out_reg[3]_i_2_n_3\ : STD_LOGIC;
  signal \data_out_reg[7]_i_13_n_0\ : STD_LOGIC;
  signal \data_out_reg[7]_i_13_n_1\ : STD_LOGIC;
  signal \data_out_reg[7]_i_13_n_2\ : STD_LOGIC;
  signal \data_out_reg[7]_i_13_n_3\ : STD_LOGIC;
  signal \data_out_reg[7]_i_13_n_4\ : STD_LOGIC;
  signal \data_out_reg[7]_i_13_n_5\ : STD_LOGIC;
  signal \data_out_reg[7]_i_13_n_6\ : STD_LOGIC;
  signal \data_out_reg[7]_i_13_n_7\ : STD_LOGIC;
  signal \data_out_reg[7]_i_14_n_0\ : STD_LOGIC;
  signal \data_out_reg[7]_i_14_n_1\ : STD_LOGIC;
  signal \data_out_reg[7]_i_14_n_2\ : STD_LOGIC;
  signal \data_out_reg[7]_i_14_n_3\ : STD_LOGIC;
  signal \data_out_reg[7]_i_14_n_4\ : STD_LOGIC;
  signal \data_out_reg[7]_i_14_n_5\ : STD_LOGIC;
  signal \data_out_reg[7]_i_14_n_6\ : STD_LOGIC;
  signal \data_out_reg[7]_i_14_n_7\ : STD_LOGIC;
  signal \data_out_reg[7]_i_15_n_0\ : STD_LOGIC;
  signal \data_out_reg[7]_i_15_n_1\ : STD_LOGIC;
  signal \data_out_reg[7]_i_15_n_2\ : STD_LOGIC;
  signal \data_out_reg[7]_i_15_n_3\ : STD_LOGIC;
  signal \data_out_reg[7]_i_15_n_4\ : STD_LOGIC;
  signal \data_out_reg[7]_i_15_n_5\ : STD_LOGIC;
  signal \data_out_reg[7]_i_15_n_6\ : STD_LOGIC;
  signal \data_out_reg[7]_i_15_n_7\ : STD_LOGIC;
  signal \data_out_reg[7]_i_16_n_0\ : STD_LOGIC;
  signal \data_out_reg[7]_i_16_n_1\ : STD_LOGIC;
  signal \data_out_reg[7]_i_16_n_2\ : STD_LOGIC;
  signal \data_out_reg[7]_i_16_n_3\ : STD_LOGIC;
  signal \data_out_reg[7]_i_16_n_4\ : STD_LOGIC;
  signal \data_out_reg[7]_i_16_n_5\ : STD_LOGIC;
  signal \data_out_reg[7]_i_16_n_6\ : STD_LOGIC;
  signal \data_out_reg[7]_i_16_n_7\ : STD_LOGIC;
  signal \data_out_reg[7]_i_1_n_0\ : STD_LOGIC;
  signal \data_out_reg[7]_i_1_n_1\ : STD_LOGIC;
  signal \data_out_reg[7]_i_1_n_2\ : STD_LOGIC;
  signal \data_out_reg[7]_i_1_n_3\ : STD_LOGIC;
  signal \data_out_reg[7]_i_50_n_0\ : STD_LOGIC;
  signal \data_out_reg[7]_i_50_n_1\ : STD_LOGIC;
  signal \data_out_reg[7]_i_50_n_2\ : STD_LOGIC;
  signal \data_out_reg[7]_i_50_n_3\ : STD_LOGIC;
  signal \data_out_reg[7]_i_50_n_4\ : STD_LOGIC;
  signal \data_out_reg[7]_i_50_n_5\ : STD_LOGIC;
  signal \data_out_reg[7]_i_50_n_6\ : STD_LOGIC;
  signal \data_out_reg[7]_i_50_n_7\ : STD_LOGIC;
  signal \data_out_reg[7]_i_51_n_0\ : STD_LOGIC;
  signal \data_out_reg[7]_i_51_n_1\ : STD_LOGIC;
  signal \data_out_reg[7]_i_51_n_2\ : STD_LOGIC;
  signal \data_out_reg[7]_i_51_n_3\ : STD_LOGIC;
  signal \data_out_reg[7]_i_51_n_4\ : STD_LOGIC;
  signal \data_out_reg[7]_i_51_n_5\ : STD_LOGIC;
  signal \data_out_reg[7]_i_51_n_6\ : STD_LOGIC;
  signal \data_out_reg[7]_i_51_n_7\ : STD_LOGIC;
  signal p_0_in : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal \pipe_regs_reg[0]\ : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal \pipe_regs_reg[10]\ : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal \pipe_regs_reg[11]\ : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal \pipe_regs_reg[12]\ : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal \pipe_regs_reg[13]\ : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal \pipe_regs_reg[14]\ : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal \pipe_regs_reg[15]\ : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal \pipe_regs_reg[1]\ : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal \pipe_regs_reg[2]\ : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal \pipe_regs_reg[3]\ : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal \pipe_regs_reg[4]\ : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal \pipe_regs_reg[5]\ : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal \pipe_regs_reg[6]\ : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal \pipe_regs_reg[7]\ : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal \pipe_regs_reg[8]\ : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal \pipe_regs_reg[9]\ : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal \^s00_axi_aresetn_0\ : STD_LOGIC;
  signal \NLW_data_out_reg[11]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_data_out_reg[11]_i_11_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_data_out_reg[11]_i_11_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_data_out_reg[11]_i_12_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_data_out_reg[11]_i_12_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_data_out_reg[11]_i_13_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 2 to 2 );
  signal \NLW_data_out_reg[11]_i_13_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_data_out_reg[11]_i_62_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_data_out_reg[11]_i_62_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_data_out_reg[11]_i_63_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_data_out_reg[11]_i_63_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_data_out_reg[11]_i_9_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_data_out_reg[11]_i_9_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_data_out_reg[3]_i_2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  attribute HLUTNM : string;
  attribute HLUTNM of \data_out[11]_i_100\ : label is "lutpair5";
  attribute HLUTNM of \data_out[11]_i_101\ : label is "lutpair4";
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \data_out[11]_i_14\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \data_out[11]_i_20\ : label is "soft_lutpair4";
  attribute HLUTNM of \data_out[11]_i_30\ : label is "lutpair43";
  attribute HLUTNM of \data_out[11]_i_31\ : label is "lutpair42";
  attribute HLUTNM of \data_out[11]_i_32\ : label is "lutpair41";
  attribute HLUTNM of \data_out[11]_i_33\ : label is "lutpair40";
  attribute HLUTNM of \data_out[11]_i_35\ : label is "lutpair43";
  attribute HLUTNM of \data_out[11]_i_36\ : label is "lutpair42";
  attribute HLUTNM of \data_out[11]_i_37\ : label is "lutpair41";
  attribute HLUTNM of \data_out[11]_i_38\ : label is "lutpair54";
  attribute HLUTNM of \data_out[11]_i_39\ : label is "lutpair53";
  attribute HLUTNM of \data_out[11]_i_40\ : label is "lutpair52";
  attribute HLUTNM of \data_out[11]_i_41\ : label is "lutpair51";
  attribute HLUTNM of \data_out[11]_i_43\ : label is "lutpair54";
  attribute HLUTNM of \data_out[11]_i_44\ : label is "lutpair53";
  attribute HLUTNM of \data_out[11]_i_45\ : label is "lutpair52";
  attribute HLUTNM of \data_out[11]_i_46\ : label is "lutpair65";
  attribute HLUTNM of \data_out[11]_i_47\ : label is "lutpair64";
  attribute HLUTNM of \data_out[11]_i_48\ : label is "lutpair63";
  attribute HLUTNM of \data_out[11]_i_49\ : label is "lutpair62";
  attribute HLUTNM of \data_out[11]_i_51\ : label is "lutpair65";
  attribute HLUTNM of \data_out[11]_i_52\ : label is "lutpair64";
  attribute HLUTNM of \data_out[11]_i_53\ : label is "lutpair63";
  attribute HLUTNM of \data_out[11]_i_54\ : label is "lutpair32";
  attribute HLUTNM of \data_out[11]_i_55\ : label is "lutpair31";
  attribute HLUTNM of \data_out[11]_i_56\ : label is "lutpair30";
  attribute HLUTNM of \data_out[11]_i_57\ : label is "lutpair29";
  attribute HLUTNM of \data_out[11]_i_59\ : label is "lutpair32";
  attribute HLUTNM of \data_out[11]_i_60\ : label is "lutpair31";
  attribute HLUTNM of \data_out[11]_i_61\ : label is "lutpair30";
  attribute HLUTNM of \data_out[11]_i_70\ : label is "lutpair21";
  attribute HLUTNM of \data_out[11]_i_71\ : label is "lutpair20";
  attribute HLUTNM of \data_out[11]_i_72\ : label is "lutpair19";
  attribute HLUTNM of \data_out[11]_i_73\ : label is "lutpair18";
  attribute HLUTNM of \data_out[11]_i_75\ : label is "lutpair21";
  attribute HLUTNM of \data_out[11]_i_76\ : label is "lutpair20";
  attribute HLUTNM of \data_out[11]_i_77\ : label is "lutpair19";
  attribute HLUTNM of \data_out[11]_i_78\ : label is "lutpair10";
  attribute HLUTNM of \data_out[11]_i_79\ : label is "lutpair9";
  attribute HLUTNM of \data_out[11]_i_80\ : label is "lutpair8";
  attribute HLUTNM of \data_out[11]_i_81\ : label is "lutpair7";
  attribute HLUTNM of \data_out[11]_i_83\ : label is "lutpair10";
  attribute HLUTNM of \data_out[11]_i_84\ : label is "lutpair9";
  attribute HLUTNM of \data_out[11]_i_85\ : label is "lutpair8";
  attribute HLUTNM of \data_out[11]_i_86\ : label is "lutpair17";
  attribute HLUTNM of \data_out[11]_i_87\ : label is "lutpair16";
  attribute HLUTNM of \data_out[11]_i_88\ : label is "lutpair15";
  attribute HLUTNM of \data_out[11]_i_89\ : label is "lutpair14";
  attribute HLUTNM of \data_out[11]_i_90\ : label is "lutpair18";
  attribute HLUTNM of \data_out[11]_i_91\ : label is "lutpair17";
  attribute HLUTNM of \data_out[11]_i_92\ : label is "lutpair16";
  attribute HLUTNM of \data_out[11]_i_93\ : label is "lutpair15";
  attribute HLUTNM of \data_out[11]_i_94\ : label is "lutpair6";
  attribute HLUTNM of \data_out[11]_i_95\ : label is "lutpair5";
  attribute HLUTNM of \data_out[11]_i_96\ : label is "lutpair4";
  attribute HLUTNM of \data_out[11]_i_97\ : label is "lutpair3";
  attribute HLUTNM of \data_out[11]_i_98\ : label is "lutpair7";
  attribute HLUTNM of \data_out[11]_i_99\ : label is "lutpair6";
  attribute HLUTNM of \data_out[3]_i_27\ : label is "lutpair24";
  attribute HLUTNM of \data_out[3]_i_28\ : label is "lutpair23";
  attribute HLUTNM of \data_out[3]_i_29\ : label is "lutpair22";
  attribute HLUTNM of \data_out[3]_i_30\ : label is "lutpair25";
  attribute HLUTNM of \data_out[3]_i_31\ : label is "lutpair24";
  attribute HLUTNM of \data_out[3]_i_32\ : label is "lutpair23";
  attribute HLUTNM of \data_out[3]_i_33\ : label is "lutpair22";
  attribute HLUTNM of \data_out[3]_i_34\ : label is "lutpair35";
  attribute HLUTNM of \data_out[3]_i_35\ : label is "lutpair34";
  attribute HLUTNM of \data_out[3]_i_36\ : label is "lutpair33";
  attribute HLUTNM of \data_out[3]_i_37\ : label is "lutpair36";
  attribute HLUTNM of \data_out[3]_i_38\ : label is "lutpair35";
  attribute HLUTNM of \data_out[3]_i_39\ : label is "lutpair34";
  attribute HLUTNM of \data_out[3]_i_40\ : label is "lutpair33";
  attribute HLUTNM of \data_out[3]_i_41\ : label is "lutpair46";
  attribute HLUTNM of \data_out[3]_i_42\ : label is "lutpair45";
  attribute HLUTNM of \data_out[3]_i_43\ : label is "lutpair44";
  attribute HLUTNM of \data_out[3]_i_44\ : label is "lutpair47";
  attribute HLUTNM of \data_out[3]_i_45\ : label is "lutpair46";
  attribute HLUTNM of \data_out[3]_i_46\ : label is "lutpair45";
  attribute HLUTNM of \data_out[3]_i_47\ : label is "lutpair44";
  attribute HLUTNM of \data_out[3]_i_48\ : label is "lutpair57";
  attribute HLUTNM of \data_out[3]_i_49\ : label is "lutpair56";
  attribute HLUTNM of \data_out[3]_i_50\ : label is "lutpair55";
  attribute HLUTNM of \data_out[3]_i_51\ : label is "lutpair58";
  attribute HLUTNM of \data_out[3]_i_52\ : label is "lutpair57";
  attribute HLUTNM of \data_out[3]_i_53\ : label is "lutpair56";
  attribute HLUTNM of \data_out[3]_i_54\ : label is "lutpair55";
  attribute HLUTNM of \data_out[7]_i_18\ : label is "lutpair39";
  attribute HLUTNM of \data_out[7]_i_19\ : label is "lutpair38";
  attribute HLUTNM of \data_out[7]_i_20\ : label is "lutpair37";
  attribute HLUTNM of \data_out[7]_i_21\ : label is "lutpair36";
  attribute HLUTNM of \data_out[7]_i_22\ : label is "lutpair40";
  attribute HLUTNM of \data_out[7]_i_23\ : label is "lutpair39";
  attribute HLUTNM of \data_out[7]_i_24\ : label is "lutpair38";
  attribute HLUTNM of \data_out[7]_i_25\ : label is "lutpair37";
  attribute HLUTNM of \data_out[7]_i_26\ : label is "lutpair50";
  attribute HLUTNM of \data_out[7]_i_27\ : label is "lutpair49";
  attribute HLUTNM of \data_out[7]_i_28\ : label is "lutpair48";
  attribute HLUTNM of \data_out[7]_i_29\ : label is "lutpair47";
  attribute HLUTNM of \data_out[7]_i_30\ : label is "lutpair51";
  attribute HLUTNM of \data_out[7]_i_31\ : label is "lutpair50";
  attribute HLUTNM of \data_out[7]_i_32\ : label is "lutpair49";
  attribute HLUTNM of \data_out[7]_i_33\ : label is "lutpair48";
  attribute HLUTNM of \data_out[7]_i_34\ : label is "lutpair61";
  attribute HLUTNM of \data_out[7]_i_35\ : label is "lutpair60";
  attribute HLUTNM of \data_out[7]_i_36\ : label is "lutpair59";
  attribute HLUTNM of \data_out[7]_i_37\ : label is "lutpair58";
  attribute HLUTNM of \data_out[7]_i_38\ : label is "lutpair62";
  attribute HLUTNM of \data_out[7]_i_39\ : label is "lutpair61";
  attribute HLUTNM of \data_out[7]_i_40\ : label is "lutpair60";
  attribute HLUTNM of \data_out[7]_i_41\ : label is "lutpair59";
  attribute HLUTNM of \data_out[7]_i_42\ : label is "lutpair28";
  attribute HLUTNM of \data_out[7]_i_43\ : label is "lutpair27";
  attribute HLUTNM of \data_out[7]_i_44\ : label is "lutpair26";
  attribute HLUTNM of \data_out[7]_i_45\ : label is "lutpair25";
  attribute HLUTNM of \data_out[7]_i_46\ : label is "lutpair29";
  attribute HLUTNM of \data_out[7]_i_47\ : label is "lutpair28";
  attribute HLUTNM of \data_out[7]_i_48\ : label is "lutpair27";
  attribute HLUTNM of \data_out[7]_i_49\ : label is "lutpair26";
  attribute HLUTNM of \data_out[7]_i_52\ : label is "lutpair13";
  attribute HLUTNM of \data_out[7]_i_53\ : label is "lutpair12";
  attribute HLUTNM of \data_out[7]_i_54\ : label is "lutpair11";
  attribute HLUTNM of \data_out[7]_i_55\ : label is "lutpair14";
  attribute HLUTNM of \data_out[7]_i_56\ : label is "lutpair13";
  attribute HLUTNM of \data_out[7]_i_57\ : label is "lutpair12";
  attribute HLUTNM of \data_out[7]_i_58\ : label is "lutpair11";
  attribute HLUTNM of \data_out[7]_i_59\ : label is "lutpair2";
  attribute HLUTNM of \data_out[7]_i_60\ : label is "lutpair1";
  attribute HLUTNM of \data_out[7]_i_61\ : label is "lutpair0";
  attribute HLUTNM of \data_out[7]_i_62\ : label is "lutpair3";
  attribute HLUTNM of \data_out[7]_i_63\ : label is "lutpair2";
  attribute HLUTNM of \data_out[7]_i_64\ : label is "lutpair1";
  attribute HLUTNM of \data_out[7]_i_65\ : label is "lutpair0";
begin
  s00_axi_aresetn_0 <= \^s00_axi_aresetn_0\;
clk_reg_i_2: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => s00_axi_aresetn,
      O => \^s00_axi_aresetn_0\
    );
\data_out[11]_i_10\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \data_out_reg[11]_i_11_n_2\,
      I1 => \data_out_reg[11]_i_13_n_6\,
      I2 => \data_out_reg[11]_i_12_n_2\,
      O => \data_out[11]_i_10_n_0\
    );
\data_out[11]_i_100\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[14]\(5),
      I1 => \pipe_regs_reg[15]\(5),
      I2 => \pipe_regs_reg[0]\(5),
      I3 => \data_out[11]_i_96_n_0\,
      O => \data_out[11]_i_100_n_0\
    );
\data_out[11]_i_101\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[14]\(4),
      I1 => \pipe_regs_reg[15]\(4),
      I2 => \pipe_regs_reg[0]\(4),
      I3 => \data_out[11]_i_97_n_0\,
      O => \data_out[11]_i_101_n_0\
    );
\data_out[11]_i_14\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \data_out_reg[11]_i_11_n_7\,
      I1 => \data_out_reg[11]_i_13_n_7\,
      I2 => \data_out_reg[11]_i_12_n_7\,
      O => \data_out[11]_i_14_n_0\
    );
\data_out[11]_i_19\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \data_out_reg[11]_i_15_n_4\,
      I1 => \data_out_reg[11]_i_17_n_4\,
      I2 => \data_out_reg[11]_i_16_n_4\,
      O => \data_out[11]_i_19_n_0\
    );
\data_out[11]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EEE8E888"
    )
        port map (
      I0 => \data_out_reg[11]_i_9_n_2\,
      I1 => \data_out[11]_i_10_n_0\,
      I2 => \data_out_reg[11]_i_11_n_7\,
      I3 => \data_out_reg[11]_i_12_n_7\,
      I4 => \data_out_reg[11]_i_13_n_7\,
      O => \data_out[11]_i_2_n_0\
    );
\data_out[11]_i_20\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \data_out_reg[11]_i_13_n_7\,
      I1 => \data_out_reg[11]_i_12_n_7\,
      I2 => \data_out_reg[11]_i_11_n_7\,
      O => \data_out[11]_i_20_n_0\
    );
\data_out[11]_i_21\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[8]\(11),
      I1 => \pipe_regs_reg[9]\(11),
      I2 => \pipe_regs_reg[10]\(11),
      O => \data_out[11]_i_21_n_0\
    );
\data_out[11]_i_22\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[5]\(11),
      I1 => \pipe_regs_reg[6]\(11),
      I2 => \pipe_regs_reg[7]\(11),
      O => \data_out[11]_i_22_n_0\
    );
\data_out[11]_i_23\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[2]\(11),
      I1 => \pipe_regs_reg[3]\(11),
      I2 => \pipe_regs_reg[4]\(11),
      O => \data_out[11]_i_23_n_0\
    );
\data_out[11]_i_24\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \data_out_reg[11]_i_62_n_2\,
      I1 => \data_out_reg[11]_i_63_n_2\,
      O => \data_out[11]_i_24_n_0\
    );
\data_out[11]_i_25\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \data_out_reg[11]_i_62_n_7\,
      I1 => \data_out_reg[11]_i_63_n_7\,
      O => \data_out[11]_i_25_n_0\
    );
\data_out[11]_i_26\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \data_out_reg[11]_i_64_n_4\,
      I1 => \data_out_reg[11]_i_65_n_4\,
      I2 => \pipe_regs_reg[1]\(11),
      O => \data_out[11]_i_26_n_0\
    );
\data_out[11]_i_27\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \data_out_reg[11]_i_62_n_2\,
      I1 => \data_out_reg[11]_i_63_n_2\,
      O => \data_out[11]_i_27_n_0\
    );
\data_out[11]_i_28\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8778"
    )
        port map (
      I0 => \data_out_reg[11]_i_63_n_7\,
      I1 => \data_out_reg[11]_i_62_n_7\,
      I2 => \data_out_reg[11]_i_62_n_2\,
      I3 => \data_out_reg[11]_i_63_n_2\,
      O => \data_out[11]_i_28_n_0\
    );
\data_out[11]_i_29\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"E81717E8"
    )
        port map (
      I0 => \pipe_regs_reg[1]\(11),
      I1 => \data_out_reg[11]_i_65_n_4\,
      I2 => \data_out_reg[11]_i_64_n_4\,
      I3 => \data_out_reg[11]_i_62_n_7\,
      I4 => \data_out_reg[11]_i_63_n_7\,
      O => \data_out[11]_i_29_n_0\
    );
\data_out[11]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EEE8E888"
    )
        port map (
      I0 => \data_out_reg[11]_i_9_n_7\,
      I1 => \data_out[11]_i_14_n_0\,
      I2 => \data_out_reg[11]_i_15_n_4\,
      I3 => \data_out_reg[11]_i_16_n_4\,
      I4 => \data_out_reg[11]_i_17_n_4\,
      O => \data_out[11]_i_3_n_0\
    );
\data_out[11]_i_30\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[5]\(10),
      I1 => \pipe_regs_reg[6]\(10),
      I2 => \pipe_regs_reg[7]\(10),
      O => \data_out[11]_i_30_n_0\
    );
\data_out[11]_i_31\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[5]\(9),
      I1 => \pipe_regs_reg[6]\(9),
      I2 => \pipe_regs_reg[7]\(9),
      O => \data_out[11]_i_31_n_0\
    );
\data_out[11]_i_32\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[5]\(8),
      I1 => \pipe_regs_reg[6]\(8),
      I2 => \pipe_regs_reg[7]\(8),
      O => \data_out[11]_i_32_n_0\
    );
\data_out[11]_i_33\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[5]\(7),
      I1 => \pipe_regs_reg[6]\(7),
      I2 => \pipe_regs_reg[7]\(7),
      O => \data_out[11]_i_33_n_0\
    );
\data_out[11]_i_34\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \data_out[11]_i_30_n_0\,
      I1 => \pipe_regs_reg[6]\(11),
      I2 => \pipe_regs_reg[5]\(11),
      I3 => \pipe_regs_reg[7]\(11),
      O => \data_out[11]_i_34_n_0\
    );
\data_out[11]_i_35\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[5]\(10),
      I1 => \pipe_regs_reg[6]\(10),
      I2 => \pipe_regs_reg[7]\(10),
      I3 => \data_out[11]_i_31_n_0\,
      O => \data_out[11]_i_35_n_0\
    );
\data_out[11]_i_36\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[5]\(9),
      I1 => \pipe_regs_reg[6]\(9),
      I2 => \pipe_regs_reg[7]\(9),
      I3 => \data_out[11]_i_32_n_0\,
      O => \data_out[11]_i_36_n_0\
    );
\data_out[11]_i_37\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[5]\(8),
      I1 => \pipe_regs_reg[6]\(8),
      I2 => \pipe_regs_reg[7]\(8),
      I3 => \data_out[11]_i_33_n_0\,
      O => \data_out[11]_i_37_n_0\
    );
\data_out[11]_i_38\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[2]\(10),
      I1 => \pipe_regs_reg[3]\(10),
      I2 => \pipe_regs_reg[4]\(10),
      O => \data_out[11]_i_38_n_0\
    );
\data_out[11]_i_39\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[2]\(9),
      I1 => \pipe_regs_reg[3]\(9),
      I2 => \pipe_regs_reg[4]\(9),
      O => \data_out[11]_i_39_n_0\
    );
\data_out[11]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EEE8E888"
    )
        port map (
      I0 => \data_out_reg[11]_i_18_n_4\,
      I1 => \data_out[11]_i_19_n_0\,
      I2 => \data_out_reg[11]_i_15_n_5\,
      I3 => \data_out_reg[11]_i_16_n_5\,
      I4 => \data_out_reg[11]_i_17_n_5\,
      O => \data_out[11]_i_4_n_0\
    );
\data_out[11]_i_40\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[2]\(8),
      I1 => \pipe_regs_reg[3]\(8),
      I2 => \pipe_regs_reg[4]\(8),
      O => \data_out[11]_i_40_n_0\
    );
\data_out[11]_i_41\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[2]\(7),
      I1 => \pipe_regs_reg[3]\(7),
      I2 => \pipe_regs_reg[4]\(7),
      O => \data_out[11]_i_41_n_0\
    );
\data_out[11]_i_42\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \data_out[11]_i_38_n_0\,
      I1 => \pipe_regs_reg[3]\(11),
      I2 => \pipe_regs_reg[2]\(11),
      I3 => \pipe_regs_reg[4]\(11),
      O => \data_out[11]_i_42_n_0\
    );
\data_out[11]_i_43\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[2]\(10),
      I1 => \pipe_regs_reg[3]\(10),
      I2 => \pipe_regs_reg[4]\(10),
      I3 => \data_out[11]_i_39_n_0\,
      O => \data_out[11]_i_43_n_0\
    );
\data_out[11]_i_44\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[2]\(9),
      I1 => \pipe_regs_reg[3]\(9),
      I2 => \pipe_regs_reg[4]\(9),
      I3 => \data_out[11]_i_40_n_0\,
      O => \data_out[11]_i_44_n_0\
    );
\data_out[11]_i_45\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[2]\(8),
      I1 => \pipe_regs_reg[3]\(8),
      I2 => \pipe_regs_reg[4]\(8),
      I3 => \data_out[11]_i_41_n_0\,
      O => \data_out[11]_i_45_n_0\
    );
\data_out[11]_i_46\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \data_out_reg[11]_i_64_n_5\,
      I1 => \data_out_reg[11]_i_65_n_5\,
      I2 => \pipe_regs_reg[1]\(10),
      O => \data_out[11]_i_46_n_0\
    );
\data_out[11]_i_47\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \data_out_reg[11]_i_64_n_6\,
      I1 => \data_out_reg[11]_i_65_n_6\,
      I2 => \pipe_regs_reg[1]\(9),
      O => \data_out[11]_i_47_n_0\
    );
\data_out[11]_i_48\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \data_out_reg[11]_i_64_n_7\,
      I1 => \data_out_reg[11]_i_65_n_7\,
      I2 => \pipe_regs_reg[1]\(8),
      O => \data_out[11]_i_48_n_0\
    );
\data_out[11]_i_49\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \data_out_reg[11]_i_66_n_4\,
      I1 => \data_out_reg[11]_i_67_n_4\,
      I2 => \pipe_regs_reg[1]\(7),
      O => \data_out[11]_i_49_n_0\
    );
\data_out[11]_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"17FFE800"
    )
        port map (
      I0 => \data_out_reg[11]_i_13_n_6\,
      I1 => \data_out_reg[11]_i_12_n_2\,
      I2 => \data_out_reg[11]_i_11_n_2\,
      I3 => \data_out_reg[11]_i_13_n_5\,
      I4 => \data_out_reg[11]_i_13_n_0\,
      O => \data_out[11]_i_5_n_0\
    );
\data_out[11]_i_50\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \data_out[11]_i_46_n_0\,
      I1 => \data_out_reg[11]_i_65_n_4\,
      I2 => \data_out_reg[11]_i_64_n_4\,
      I3 => \pipe_regs_reg[1]\(11),
      O => \data_out[11]_i_50_n_0\
    );
\data_out[11]_i_51\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \data_out_reg[11]_i_64_n_5\,
      I1 => \data_out_reg[11]_i_65_n_5\,
      I2 => \pipe_regs_reg[1]\(10),
      I3 => \data_out[11]_i_47_n_0\,
      O => \data_out[11]_i_51_n_0\
    );
\data_out[11]_i_52\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \data_out_reg[11]_i_64_n_6\,
      I1 => \data_out_reg[11]_i_65_n_6\,
      I2 => \pipe_regs_reg[1]\(9),
      I3 => \data_out[11]_i_48_n_0\,
      O => \data_out[11]_i_52_n_0\
    );
\data_out[11]_i_53\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \data_out_reg[11]_i_64_n_7\,
      I1 => \data_out_reg[11]_i_65_n_7\,
      I2 => \pipe_regs_reg[1]\(8),
      I3 => \data_out[11]_i_49_n_0\,
      O => \data_out[11]_i_53_n_0\
    );
\data_out[11]_i_54\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[8]\(10),
      I1 => \pipe_regs_reg[9]\(10),
      I2 => \pipe_regs_reg[10]\(10),
      O => \data_out[11]_i_54_n_0\
    );
\data_out[11]_i_55\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[8]\(9),
      I1 => \pipe_regs_reg[9]\(9),
      I2 => \pipe_regs_reg[10]\(9),
      O => \data_out[11]_i_55_n_0\
    );
\data_out[11]_i_56\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[8]\(8),
      I1 => \pipe_regs_reg[9]\(8),
      I2 => \pipe_regs_reg[10]\(8),
      O => \data_out[11]_i_56_n_0\
    );
\data_out[11]_i_57\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[8]\(7),
      I1 => \pipe_regs_reg[9]\(7),
      I2 => \pipe_regs_reg[10]\(7),
      O => \data_out[11]_i_57_n_0\
    );
\data_out[11]_i_58\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \data_out[11]_i_54_n_0\,
      I1 => \pipe_regs_reg[9]\(11),
      I2 => \pipe_regs_reg[8]\(11),
      I3 => \pipe_regs_reg[10]\(11),
      O => \data_out[11]_i_58_n_0\
    );
\data_out[11]_i_59\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[8]\(10),
      I1 => \pipe_regs_reg[9]\(10),
      I2 => \pipe_regs_reg[10]\(10),
      I3 => \data_out[11]_i_55_n_0\,
      O => \data_out[11]_i_59_n_0\
    );
\data_out[11]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E187871E871E1E78"
    )
        port map (
      I0 => \data_out[11]_i_20_n_0\,
      I1 => \data_out_reg[11]_i_9_n_2\,
      I2 => \data_out_reg[11]_i_13_n_5\,
      I3 => \data_out_reg[11]_i_13_n_6\,
      I4 => \data_out_reg[11]_i_12_n_2\,
      I5 => \data_out_reg[11]_i_11_n_2\,
      O => \data_out[11]_i_6_n_0\
    );
\data_out[11]_i_60\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[8]\(9),
      I1 => \pipe_regs_reg[9]\(9),
      I2 => \pipe_regs_reg[10]\(9),
      I3 => \data_out[11]_i_56_n_0\,
      O => \data_out[11]_i_60_n_0\
    );
\data_out[11]_i_61\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[8]\(8),
      I1 => \pipe_regs_reg[9]\(8),
      I2 => \pipe_regs_reg[10]\(8),
      I3 => \data_out[11]_i_57_n_0\,
      O => \data_out[11]_i_61_n_0\
    );
\data_out[11]_i_68\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[11]\(11),
      I1 => \pipe_regs_reg[12]\(11),
      I2 => \pipe_regs_reg[13]\(11),
      O => \data_out[11]_i_68_n_0\
    );
\data_out[11]_i_69\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[14]\(11),
      I1 => \pipe_regs_reg[15]\(11),
      I2 => \pipe_regs_reg[0]\(11),
      O => \data_out[11]_i_69_n_0\
    );
\data_out[11]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \data_out[11]_i_3_n_0\,
      I1 => \data_out[11]_i_10_n_0\,
      I2 => \data_out_reg[11]_i_9_n_2\,
      I3 => \data_out_reg[11]_i_13_n_7\,
      I4 => \data_out_reg[11]_i_12_n_7\,
      I5 => \data_out_reg[11]_i_11_n_7\,
      O => \data_out[11]_i_7_n_0\
    );
\data_out[11]_i_70\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[11]\(10),
      I1 => \pipe_regs_reg[12]\(10),
      I2 => \pipe_regs_reg[13]\(10),
      O => \data_out[11]_i_70_n_0\
    );
\data_out[11]_i_71\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[11]\(9),
      I1 => \pipe_regs_reg[12]\(9),
      I2 => \pipe_regs_reg[13]\(9),
      O => \data_out[11]_i_71_n_0\
    );
\data_out[11]_i_72\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[11]\(8),
      I1 => \pipe_regs_reg[12]\(8),
      I2 => \pipe_regs_reg[13]\(8),
      O => \data_out[11]_i_72_n_0\
    );
\data_out[11]_i_73\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[11]\(7),
      I1 => \pipe_regs_reg[12]\(7),
      I2 => \pipe_regs_reg[13]\(7),
      O => \data_out[11]_i_73_n_0\
    );
\data_out[11]_i_74\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \data_out[11]_i_70_n_0\,
      I1 => \pipe_regs_reg[12]\(11),
      I2 => \pipe_regs_reg[11]\(11),
      I3 => \pipe_regs_reg[13]\(11),
      O => \data_out[11]_i_74_n_0\
    );
\data_out[11]_i_75\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[11]\(10),
      I1 => \pipe_regs_reg[12]\(10),
      I2 => \pipe_regs_reg[13]\(10),
      I3 => \data_out[11]_i_71_n_0\,
      O => \data_out[11]_i_75_n_0\
    );
\data_out[11]_i_76\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[11]\(9),
      I1 => \pipe_regs_reg[12]\(9),
      I2 => \pipe_regs_reg[13]\(9),
      I3 => \data_out[11]_i_72_n_0\,
      O => \data_out[11]_i_76_n_0\
    );
\data_out[11]_i_77\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[11]\(8),
      I1 => \pipe_regs_reg[12]\(8),
      I2 => \pipe_regs_reg[13]\(8),
      I3 => \data_out[11]_i_73_n_0\,
      O => \data_out[11]_i_77_n_0\
    );
\data_out[11]_i_78\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[14]\(10),
      I1 => \pipe_regs_reg[15]\(10),
      I2 => \pipe_regs_reg[0]\(10),
      O => \data_out[11]_i_78_n_0\
    );
\data_out[11]_i_79\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[14]\(9),
      I1 => \pipe_regs_reg[15]\(9),
      I2 => \pipe_regs_reg[0]\(9),
      O => \data_out[11]_i_79_n_0\
    );
\data_out[11]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \data_out[11]_i_4_n_0\,
      I1 => \data_out[11]_i_14_n_0\,
      I2 => \data_out_reg[11]_i_9_n_7\,
      I3 => \data_out_reg[11]_i_17_n_4\,
      I4 => \data_out_reg[11]_i_16_n_4\,
      I5 => \data_out_reg[11]_i_15_n_4\,
      O => \data_out[11]_i_8_n_0\
    );
\data_out[11]_i_80\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[14]\(8),
      I1 => \pipe_regs_reg[15]\(8),
      I2 => \pipe_regs_reg[0]\(8),
      O => \data_out[11]_i_80_n_0\
    );
\data_out[11]_i_81\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[14]\(7),
      I1 => \pipe_regs_reg[15]\(7),
      I2 => \pipe_regs_reg[0]\(7),
      O => \data_out[11]_i_81_n_0\
    );
\data_out[11]_i_82\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \data_out[11]_i_78_n_0\,
      I1 => \pipe_regs_reg[15]\(11),
      I2 => \pipe_regs_reg[14]\(11),
      I3 => \pipe_regs_reg[0]\(11),
      O => \data_out[11]_i_82_n_0\
    );
\data_out[11]_i_83\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[14]\(10),
      I1 => \pipe_regs_reg[15]\(10),
      I2 => \pipe_regs_reg[0]\(10),
      I3 => \data_out[11]_i_79_n_0\,
      O => \data_out[11]_i_83_n_0\
    );
\data_out[11]_i_84\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[14]\(9),
      I1 => \pipe_regs_reg[15]\(9),
      I2 => \pipe_regs_reg[0]\(9),
      I3 => \data_out[11]_i_80_n_0\,
      O => \data_out[11]_i_84_n_0\
    );
\data_out[11]_i_85\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[14]\(8),
      I1 => \pipe_regs_reg[15]\(8),
      I2 => \pipe_regs_reg[0]\(8),
      I3 => \data_out[11]_i_81_n_0\,
      O => \data_out[11]_i_85_n_0\
    );
\data_out[11]_i_86\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[11]\(6),
      I1 => \pipe_regs_reg[12]\(6),
      I2 => \pipe_regs_reg[13]\(6),
      O => \data_out[11]_i_86_n_0\
    );
\data_out[11]_i_87\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[11]\(5),
      I1 => \pipe_regs_reg[12]\(5),
      I2 => \pipe_regs_reg[13]\(5),
      O => \data_out[11]_i_87_n_0\
    );
\data_out[11]_i_88\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[11]\(4),
      I1 => \pipe_regs_reg[12]\(4),
      I2 => \pipe_regs_reg[13]\(4),
      O => \data_out[11]_i_88_n_0\
    );
\data_out[11]_i_89\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[11]\(3),
      I1 => \pipe_regs_reg[12]\(3),
      I2 => \pipe_regs_reg[13]\(3),
      O => \data_out[11]_i_89_n_0\
    );
\data_out[11]_i_90\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[11]\(7),
      I1 => \pipe_regs_reg[12]\(7),
      I2 => \pipe_regs_reg[13]\(7),
      I3 => \data_out[11]_i_86_n_0\,
      O => \data_out[11]_i_90_n_0\
    );
\data_out[11]_i_91\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[11]\(6),
      I1 => \pipe_regs_reg[12]\(6),
      I2 => \pipe_regs_reg[13]\(6),
      I3 => \data_out[11]_i_87_n_0\,
      O => \data_out[11]_i_91_n_0\
    );
\data_out[11]_i_92\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[11]\(5),
      I1 => \pipe_regs_reg[12]\(5),
      I2 => \pipe_regs_reg[13]\(5),
      I3 => \data_out[11]_i_88_n_0\,
      O => \data_out[11]_i_92_n_0\
    );
\data_out[11]_i_93\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[11]\(4),
      I1 => \pipe_regs_reg[12]\(4),
      I2 => \pipe_regs_reg[13]\(4),
      I3 => \data_out[11]_i_89_n_0\,
      O => \data_out[11]_i_93_n_0\
    );
\data_out[11]_i_94\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[14]\(6),
      I1 => \pipe_regs_reg[15]\(6),
      I2 => \pipe_regs_reg[0]\(6),
      O => \data_out[11]_i_94_n_0\
    );
\data_out[11]_i_95\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[14]\(5),
      I1 => \pipe_regs_reg[15]\(5),
      I2 => \pipe_regs_reg[0]\(5),
      O => \data_out[11]_i_95_n_0\
    );
\data_out[11]_i_96\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[14]\(4),
      I1 => \pipe_regs_reg[15]\(4),
      I2 => \pipe_regs_reg[0]\(4),
      O => \data_out[11]_i_96_n_0\
    );
\data_out[11]_i_97\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[14]\(3),
      I1 => \pipe_regs_reg[15]\(3),
      I2 => \pipe_regs_reg[0]\(3),
      O => \data_out[11]_i_97_n_0\
    );
\data_out[11]_i_98\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[14]\(7),
      I1 => \pipe_regs_reg[15]\(7),
      I2 => \pipe_regs_reg[0]\(7),
      I3 => \data_out[11]_i_94_n_0\,
      O => \data_out[11]_i_98_n_0\
    );
\data_out[11]_i_99\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[14]\(6),
      I1 => \pipe_regs_reg[15]\(6),
      I2 => \pipe_regs_reg[0]\(6),
      I3 => \data_out[11]_i_95_n_0\,
      O => \data_out[11]_i_99_n_0\
    );
\data_out[3]_i_10\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \data_out[3]_i_6_n_0\,
      I1 => \data_out[3]_i_21_n_0\,
      I2 => \data_out_reg[7]_i_16_n_7\,
      I3 => \data_out_reg[3]_i_24_n_4\,
      I4 => \data_out_reg[3]_i_23_n_4\,
      I5 => \data_out_reg[3]_i_22_n_4\,
      O => \data_out[3]_i_10_n_0\
    );
\data_out[3]_i_11\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EEE8E888"
    )
        port map (
      I0 => \data_out_reg[3]_i_14_n_5\,
      I1 => \data_out[3]_i_26_n_0\,
      I2 => \data_out_reg[3]_i_22_n_6\,
      I3 => \data_out_reg[3]_i_23_n_6\,
      I4 => \data_out_reg[3]_i_24_n_6\,
      O => \data_out[3]_i_11_n_0\
    );
\data_out[3]_i_12\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"E81717E8"
    )
        port map (
      I0 => \data_out_reg[3]_i_22_n_6\,
      I1 => \data_out_reg[3]_i_23_n_6\,
      I2 => \data_out_reg[3]_i_24_n_6\,
      I3 => \data_out_reg[3]_i_14_n_5\,
      I4 => \data_out[3]_i_26_n_0\,
      O => \data_out[3]_i_12_n_0\
    );
\data_out[3]_i_13\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \data_out_reg[3]_i_23_n_6\,
      I1 => \data_out_reg[3]_i_24_n_6\,
      I2 => \data_out_reg[3]_i_22_n_6\,
      I3 => \data_out_reg[3]_i_14_n_6\,
      O => \data_out[3]_i_13_n_0\
    );
\data_out[3]_i_15\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \data_out[3]_i_11_n_0\,
      I1 => \data_out[3]_i_25_n_0\,
      I2 => \data_out_reg[3]_i_14_n_4\,
      I3 => \data_out_reg[3]_i_24_n_5\,
      I4 => \data_out_reg[3]_i_23_n_5\,
      I5 => \data_out_reg[3]_i_22_n_5\,
      O => \data_out[3]_i_15_n_0\
    );
\data_out[3]_i_16\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6999999699969666"
    )
        port map (
      I0 => \data_out[3]_i_26_n_0\,
      I1 => \data_out_reg[3]_i_14_n_5\,
      I2 => \data_out_reg[3]_i_22_n_6\,
      I3 => \data_out_reg[3]_i_24_n_6\,
      I4 => \data_out_reg[3]_i_23_n_6\,
      I5 => \data_out_reg[3]_i_14_n_6\,
      O => \data_out[3]_i_16_n_0\
    );
\data_out[3]_i_17\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"566A"
    )
        port map (
      I0 => \data_out[3]_i_13_n_0\,
      I1 => \data_out_reg[3]_i_22_n_7\,
      I2 => \data_out_reg[3]_i_23_n_7\,
      I3 => \data_out_reg[3]_i_24_n_7\,
      O => \data_out[3]_i_17_n_0\
    );
\data_out[3]_i_18\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \data_out_reg[3]_i_23_n_7\,
      I1 => \data_out_reg[3]_i_24_n_7\,
      I2 => \data_out_reg[3]_i_22_n_7\,
      I3 => \data_out_reg[3]_i_14_n_7\,
      O => \data_out[3]_i_18_n_0\
    );
\data_out[3]_i_19\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \data_out_reg[7]_i_13_n_5\,
      I1 => \data_out_reg[7]_i_15_n_5\,
      I2 => \data_out_reg[7]_i_14_n_5\,
      O => \data_out[3]_i_19_n_0\
    );
\data_out[3]_i_20\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \data_out_reg[7]_i_13_n_6\,
      I1 => \data_out_reg[7]_i_15_n_6\,
      I2 => \data_out_reg[7]_i_14_n_6\,
      O => \data_out[3]_i_20_n_0\
    );
\data_out[3]_i_21\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \data_out_reg[7]_i_13_n_7\,
      I1 => \data_out_reg[7]_i_15_n_7\,
      I2 => \data_out_reg[7]_i_14_n_7\,
      O => \data_out[3]_i_21_n_0\
    );
\data_out[3]_i_25\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \data_out_reg[3]_i_22_n_4\,
      I1 => \data_out_reg[3]_i_24_n_4\,
      I2 => \data_out_reg[3]_i_23_n_4\,
      O => \data_out[3]_i_25_n_0\
    );
\data_out[3]_i_26\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \data_out_reg[3]_i_22_n_5\,
      I1 => \data_out_reg[3]_i_24_n_5\,
      I2 => \data_out_reg[3]_i_23_n_5\,
      O => \data_out[3]_i_26_n_0\
    );
\data_out[3]_i_27\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[8]\(2),
      I1 => \pipe_regs_reg[9]\(2),
      I2 => \pipe_regs_reg[10]\(2),
      O => \data_out[3]_i_27_n_0\
    );
\data_out[3]_i_28\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[8]\(1),
      I1 => \pipe_regs_reg[9]\(1),
      I2 => \pipe_regs_reg[10]\(1),
      O => \data_out[3]_i_28_n_0\
    );
\data_out[3]_i_29\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[8]\(0),
      I1 => \pipe_regs_reg[9]\(0),
      I2 => \pipe_regs_reg[10]\(0),
      O => \data_out[3]_i_29_n_0\
    );
\data_out[3]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EEE8E888"
    )
        port map (
      I0 => \data_out_reg[7]_i_16_n_5\,
      I1 => \data_out[3]_i_19_n_0\,
      I2 => \data_out_reg[7]_i_13_n_6\,
      I3 => \data_out_reg[7]_i_14_n_6\,
      I4 => \data_out_reg[7]_i_15_n_6\,
      O => \data_out[3]_i_3_n_0\
    );
\data_out[3]_i_30\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[8]\(3),
      I1 => \pipe_regs_reg[9]\(3),
      I2 => \pipe_regs_reg[10]\(3),
      I3 => \data_out[3]_i_27_n_0\,
      O => \data_out[3]_i_30_n_0\
    );
\data_out[3]_i_31\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[8]\(2),
      I1 => \pipe_regs_reg[9]\(2),
      I2 => \pipe_regs_reg[10]\(2),
      I3 => \data_out[3]_i_28_n_0\,
      O => \data_out[3]_i_31_n_0\
    );
\data_out[3]_i_32\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[8]\(1),
      I1 => \pipe_regs_reg[9]\(1),
      I2 => \pipe_regs_reg[10]\(1),
      I3 => \data_out[3]_i_29_n_0\,
      O => \data_out[3]_i_32_n_0\
    );
\data_out[3]_i_33\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \pipe_regs_reg[8]\(0),
      I1 => \pipe_regs_reg[9]\(0),
      I2 => \pipe_regs_reg[10]\(0),
      O => \data_out[3]_i_33_n_0\
    );
\data_out[3]_i_34\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[5]\(2),
      I1 => \pipe_regs_reg[6]\(2),
      I2 => \pipe_regs_reg[7]\(2),
      O => \data_out[3]_i_34_n_0\
    );
\data_out[3]_i_35\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[5]\(1),
      I1 => \pipe_regs_reg[6]\(1),
      I2 => \pipe_regs_reg[7]\(1),
      O => \data_out[3]_i_35_n_0\
    );
\data_out[3]_i_36\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[5]\(0),
      I1 => \pipe_regs_reg[6]\(0),
      I2 => \pipe_regs_reg[7]\(0),
      O => \data_out[3]_i_36_n_0\
    );
\data_out[3]_i_37\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[5]\(3),
      I1 => \pipe_regs_reg[6]\(3),
      I2 => \pipe_regs_reg[7]\(3),
      I3 => \data_out[3]_i_34_n_0\,
      O => \data_out[3]_i_37_n_0\
    );
\data_out[3]_i_38\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[5]\(2),
      I1 => \pipe_regs_reg[6]\(2),
      I2 => \pipe_regs_reg[7]\(2),
      I3 => \data_out[3]_i_35_n_0\,
      O => \data_out[3]_i_38_n_0\
    );
\data_out[3]_i_39\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[5]\(1),
      I1 => \pipe_regs_reg[6]\(1),
      I2 => \pipe_regs_reg[7]\(1),
      I3 => \data_out[3]_i_36_n_0\,
      O => \data_out[3]_i_39_n_0\
    );
\data_out[3]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EEE8E888"
    )
        port map (
      I0 => \data_out_reg[7]_i_16_n_6\,
      I1 => \data_out[3]_i_20_n_0\,
      I2 => \data_out_reg[7]_i_13_n_7\,
      I3 => \data_out_reg[7]_i_14_n_7\,
      I4 => \data_out_reg[7]_i_15_n_7\,
      O => \data_out[3]_i_4_n_0\
    );
\data_out[3]_i_40\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \pipe_regs_reg[5]\(0),
      I1 => \pipe_regs_reg[6]\(0),
      I2 => \pipe_regs_reg[7]\(0),
      O => \data_out[3]_i_40_n_0\
    );
\data_out[3]_i_41\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[2]\(2),
      I1 => \pipe_regs_reg[3]\(2),
      I2 => \pipe_regs_reg[4]\(2),
      O => \data_out[3]_i_41_n_0\
    );
\data_out[3]_i_42\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[2]\(1),
      I1 => \pipe_regs_reg[3]\(1),
      I2 => \pipe_regs_reg[4]\(1),
      O => \data_out[3]_i_42_n_0\
    );
\data_out[3]_i_43\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[2]\(0),
      I1 => \pipe_regs_reg[3]\(0),
      I2 => \pipe_regs_reg[4]\(0),
      O => \data_out[3]_i_43_n_0\
    );
\data_out[3]_i_44\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[2]\(3),
      I1 => \pipe_regs_reg[3]\(3),
      I2 => \pipe_regs_reg[4]\(3),
      I3 => \data_out[3]_i_41_n_0\,
      O => \data_out[3]_i_44_n_0\
    );
\data_out[3]_i_45\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[2]\(2),
      I1 => \pipe_regs_reg[3]\(2),
      I2 => \pipe_regs_reg[4]\(2),
      I3 => \data_out[3]_i_42_n_0\,
      O => \data_out[3]_i_45_n_0\
    );
\data_out[3]_i_46\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[2]\(1),
      I1 => \pipe_regs_reg[3]\(1),
      I2 => \pipe_regs_reg[4]\(1),
      I3 => \data_out[3]_i_43_n_0\,
      O => \data_out[3]_i_46_n_0\
    );
\data_out[3]_i_47\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \pipe_regs_reg[2]\(0),
      I1 => \pipe_regs_reg[3]\(0),
      I2 => \pipe_regs_reg[4]\(0),
      O => \data_out[3]_i_47_n_0\
    );
\data_out[3]_i_48\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \data_out_reg[7]_i_50_n_5\,
      I1 => \data_out_reg[7]_i_51_n_5\,
      I2 => \pipe_regs_reg[1]\(2),
      O => \data_out[3]_i_48_n_0\
    );
\data_out[3]_i_49\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \data_out_reg[7]_i_50_n_6\,
      I1 => \data_out_reg[7]_i_51_n_6\,
      I2 => \pipe_regs_reg[1]\(1),
      O => \data_out[3]_i_49_n_0\
    );
\data_out[3]_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EEE8E888"
    )
        port map (
      I0 => \data_out_reg[7]_i_16_n_7\,
      I1 => \data_out[3]_i_21_n_0\,
      I2 => \data_out_reg[3]_i_22_n_4\,
      I3 => \data_out_reg[3]_i_23_n_4\,
      I4 => \data_out_reg[3]_i_24_n_4\,
      O => \data_out[3]_i_5_n_0\
    );
\data_out[3]_i_50\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \data_out_reg[7]_i_50_n_7\,
      I1 => \data_out_reg[7]_i_51_n_7\,
      I2 => \pipe_regs_reg[1]\(0),
      O => \data_out[3]_i_50_n_0\
    );
\data_out[3]_i_51\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \data_out_reg[7]_i_50_n_4\,
      I1 => \data_out_reg[7]_i_51_n_4\,
      I2 => \pipe_regs_reg[1]\(3),
      I3 => \data_out[3]_i_48_n_0\,
      O => \data_out[3]_i_51_n_0\
    );
\data_out[3]_i_52\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \data_out_reg[7]_i_50_n_5\,
      I1 => \data_out_reg[7]_i_51_n_5\,
      I2 => \pipe_regs_reg[1]\(2),
      I3 => \data_out[3]_i_49_n_0\,
      O => \data_out[3]_i_52_n_0\
    );
\data_out[3]_i_53\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \data_out_reg[7]_i_50_n_6\,
      I1 => \data_out_reg[7]_i_51_n_6\,
      I2 => \pipe_regs_reg[1]\(1),
      I3 => \data_out[3]_i_50_n_0\,
      O => \data_out[3]_i_53_n_0\
    );
\data_out[3]_i_54\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \data_out_reg[7]_i_50_n_7\,
      I1 => \data_out_reg[7]_i_51_n_7\,
      I2 => \pipe_regs_reg[1]\(0),
      O => \data_out[3]_i_54_n_0\
    );
\data_out[3]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EEE8E888"
    )
        port map (
      I0 => \data_out_reg[3]_i_14_n_4\,
      I1 => \data_out[3]_i_25_n_0\,
      I2 => \data_out_reg[3]_i_22_n_5\,
      I3 => \data_out_reg[3]_i_23_n_5\,
      I4 => \data_out_reg[3]_i_24_n_5\,
      O => \data_out[3]_i_6_n_0\
    );
\data_out[3]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \data_out[3]_i_3_n_0\,
      I1 => \data_out[7]_i_17_n_0\,
      I2 => \data_out_reg[7]_i_16_n_4\,
      I3 => \data_out_reg[7]_i_15_n_5\,
      I4 => \data_out_reg[7]_i_14_n_5\,
      I5 => \data_out_reg[7]_i_13_n_5\,
      O => \data_out[3]_i_7_n_0\
    );
\data_out[3]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \data_out[3]_i_4_n_0\,
      I1 => \data_out[3]_i_19_n_0\,
      I2 => \data_out_reg[7]_i_16_n_5\,
      I3 => \data_out_reg[7]_i_15_n_6\,
      I4 => \data_out_reg[7]_i_14_n_6\,
      I5 => \data_out_reg[7]_i_13_n_6\,
      O => \data_out[3]_i_8_n_0\
    );
\data_out[3]_i_9\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \data_out[3]_i_5_n_0\,
      I1 => \data_out[3]_i_20_n_0\,
      I2 => \data_out_reg[7]_i_16_n_6\,
      I3 => \data_out_reg[7]_i_15_n_7\,
      I4 => \data_out_reg[7]_i_14_n_7\,
      I5 => \data_out_reg[7]_i_13_n_7\,
      O => \data_out[3]_i_9_n_0\
    );
\data_out[7]_i_10\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \data_out_reg[11]_i_15_n_5\,
      I1 => \data_out_reg[11]_i_17_n_5\,
      I2 => \data_out_reg[11]_i_16_n_5\,
      O => \data_out[7]_i_10_n_0\
    );
\data_out[7]_i_11\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \data_out_reg[11]_i_15_n_6\,
      I1 => \data_out_reg[11]_i_17_n_6\,
      I2 => \data_out_reg[11]_i_16_n_6\,
      O => \data_out[7]_i_11_n_0\
    );
\data_out[7]_i_12\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \data_out_reg[11]_i_15_n_7\,
      I1 => \data_out_reg[11]_i_17_n_7\,
      I2 => \data_out_reg[11]_i_16_n_7\,
      O => \data_out[7]_i_12_n_0\
    );
\data_out[7]_i_17\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \data_out_reg[7]_i_13_n_4\,
      I1 => \data_out_reg[7]_i_15_n_4\,
      I2 => \data_out_reg[7]_i_14_n_4\,
      O => \data_out[7]_i_17_n_0\
    );
\data_out[7]_i_18\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[5]\(6),
      I1 => \pipe_regs_reg[6]\(6),
      I2 => \pipe_regs_reg[7]\(6),
      O => \data_out[7]_i_18_n_0\
    );
\data_out[7]_i_19\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[5]\(5),
      I1 => \pipe_regs_reg[6]\(5),
      I2 => \pipe_regs_reg[7]\(5),
      O => \data_out[7]_i_19_n_0\
    );
\data_out[7]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EEE8E888"
    )
        port map (
      I0 => \data_out_reg[11]_i_18_n_5\,
      I1 => \data_out[7]_i_10_n_0\,
      I2 => \data_out_reg[11]_i_15_n_6\,
      I3 => \data_out_reg[11]_i_16_n_6\,
      I4 => \data_out_reg[11]_i_17_n_6\,
      O => \data_out[7]_i_2_n_0\
    );
\data_out[7]_i_20\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[5]\(4),
      I1 => \pipe_regs_reg[6]\(4),
      I2 => \pipe_regs_reg[7]\(4),
      O => \data_out[7]_i_20_n_0\
    );
\data_out[7]_i_21\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[5]\(3),
      I1 => \pipe_regs_reg[6]\(3),
      I2 => \pipe_regs_reg[7]\(3),
      O => \data_out[7]_i_21_n_0\
    );
\data_out[7]_i_22\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[5]\(7),
      I1 => \pipe_regs_reg[6]\(7),
      I2 => \pipe_regs_reg[7]\(7),
      I3 => \data_out[7]_i_18_n_0\,
      O => \data_out[7]_i_22_n_0\
    );
\data_out[7]_i_23\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[5]\(6),
      I1 => \pipe_regs_reg[6]\(6),
      I2 => \pipe_regs_reg[7]\(6),
      I3 => \data_out[7]_i_19_n_0\,
      O => \data_out[7]_i_23_n_0\
    );
\data_out[7]_i_24\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[5]\(5),
      I1 => \pipe_regs_reg[6]\(5),
      I2 => \pipe_regs_reg[7]\(5),
      I3 => \data_out[7]_i_20_n_0\,
      O => \data_out[7]_i_24_n_0\
    );
\data_out[7]_i_25\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[5]\(4),
      I1 => \pipe_regs_reg[6]\(4),
      I2 => \pipe_regs_reg[7]\(4),
      I3 => \data_out[7]_i_21_n_0\,
      O => \data_out[7]_i_25_n_0\
    );
\data_out[7]_i_26\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[2]\(6),
      I1 => \pipe_regs_reg[3]\(6),
      I2 => \pipe_regs_reg[4]\(6),
      O => \data_out[7]_i_26_n_0\
    );
\data_out[7]_i_27\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[2]\(5),
      I1 => \pipe_regs_reg[3]\(5),
      I2 => \pipe_regs_reg[4]\(5),
      O => \data_out[7]_i_27_n_0\
    );
\data_out[7]_i_28\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[2]\(4),
      I1 => \pipe_regs_reg[3]\(4),
      I2 => \pipe_regs_reg[4]\(4),
      O => \data_out[7]_i_28_n_0\
    );
\data_out[7]_i_29\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[2]\(3),
      I1 => \pipe_regs_reg[3]\(3),
      I2 => \pipe_regs_reg[4]\(3),
      O => \data_out[7]_i_29_n_0\
    );
\data_out[7]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EEE8E888"
    )
        port map (
      I0 => \data_out_reg[11]_i_18_n_6\,
      I1 => \data_out[7]_i_11_n_0\,
      I2 => \data_out_reg[11]_i_15_n_7\,
      I3 => \data_out_reg[11]_i_16_n_7\,
      I4 => \data_out_reg[11]_i_17_n_7\,
      O => \data_out[7]_i_3_n_0\
    );
\data_out[7]_i_30\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[2]\(7),
      I1 => \pipe_regs_reg[3]\(7),
      I2 => \pipe_regs_reg[4]\(7),
      I3 => \data_out[7]_i_26_n_0\,
      O => \data_out[7]_i_30_n_0\
    );
\data_out[7]_i_31\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[2]\(6),
      I1 => \pipe_regs_reg[3]\(6),
      I2 => \pipe_regs_reg[4]\(6),
      I3 => \data_out[7]_i_27_n_0\,
      O => \data_out[7]_i_31_n_0\
    );
\data_out[7]_i_32\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[2]\(5),
      I1 => \pipe_regs_reg[3]\(5),
      I2 => \pipe_regs_reg[4]\(5),
      I3 => \data_out[7]_i_28_n_0\,
      O => \data_out[7]_i_32_n_0\
    );
\data_out[7]_i_33\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[2]\(4),
      I1 => \pipe_regs_reg[3]\(4),
      I2 => \pipe_regs_reg[4]\(4),
      I3 => \data_out[7]_i_29_n_0\,
      O => \data_out[7]_i_33_n_0\
    );
\data_out[7]_i_34\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \data_out_reg[11]_i_66_n_5\,
      I1 => \data_out_reg[11]_i_67_n_5\,
      I2 => \pipe_regs_reg[1]\(6),
      O => \data_out[7]_i_34_n_0\
    );
\data_out[7]_i_35\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \data_out_reg[11]_i_66_n_6\,
      I1 => \data_out_reg[11]_i_67_n_6\,
      I2 => \pipe_regs_reg[1]\(5),
      O => \data_out[7]_i_35_n_0\
    );
\data_out[7]_i_36\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \data_out_reg[11]_i_66_n_7\,
      I1 => \data_out_reg[11]_i_67_n_7\,
      I2 => \pipe_regs_reg[1]\(4),
      O => \data_out[7]_i_36_n_0\
    );
\data_out[7]_i_37\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \data_out_reg[7]_i_50_n_4\,
      I1 => \data_out_reg[7]_i_51_n_4\,
      I2 => \pipe_regs_reg[1]\(3),
      O => \data_out[7]_i_37_n_0\
    );
\data_out[7]_i_38\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \data_out_reg[11]_i_66_n_4\,
      I1 => \data_out_reg[11]_i_67_n_4\,
      I2 => \pipe_regs_reg[1]\(7),
      I3 => \data_out[7]_i_34_n_0\,
      O => \data_out[7]_i_38_n_0\
    );
\data_out[7]_i_39\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \data_out_reg[11]_i_66_n_5\,
      I1 => \data_out_reg[11]_i_67_n_5\,
      I2 => \pipe_regs_reg[1]\(6),
      I3 => \data_out[7]_i_35_n_0\,
      O => \data_out[7]_i_39_n_0\
    );
\data_out[7]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EEE8E888"
    )
        port map (
      I0 => \data_out_reg[11]_i_18_n_7\,
      I1 => \data_out[7]_i_12_n_0\,
      I2 => \data_out_reg[7]_i_13_n_4\,
      I3 => \data_out_reg[7]_i_14_n_4\,
      I4 => \data_out_reg[7]_i_15_n_4\,
      O => \data_out[7]_i_4_n_0\
    );
\data_out[7]_i_40\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \data_out_reg[11]_i_66_n_6\,
      I1 => \data_out_reg[11]_i_67_n_6\,
      I2 => \pipe_regs_reg[1]\(5),
      I3 => \data_out[7]_i_36_n_0\,
      O => \data_out[7]_i_40_n_0\
    );
\data_out[7]_i_41\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \data_out_reg[11]_i_66_n_7\,
      I1 => \data_out_reg[11]_i_67_n_7\,
      I2 => \pipe_regs_reg[1]\(4),
      I3 => \data_out[7]_i_37_n_0\,
      O => \data_out[7]_i_41_n_0\
    );
\data_out[7]_i_42\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[8]\(6),
      I1 => \pipe_regs_reg[9]\(6),
      I2 => \pipe_regs_reg[10]\(6),
      O => \data_out[7]_i_42_n_0\
    );
\data_out[7]_i_43\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[8]\(5),
      I1 => \pipe_regs_reg[9]\(5),
      I2 => \pipe_regs_reg[10]\(5),
      O => \data_out[7]_i_43_n_0\
    );
\data_out[7]_i_44\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[8]\(4),
      I1 => \pipe_regs_reg[9]\(4),
      I2 => \pipe_regs_reg[10]\(4),
      O => \data_out[7]_i_44_n_0\
    );
\data_out[7]_i_45\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[8]\(3),
      I1 => \pipe_regs_reg[9]\(3),
      I2 => \pipe_regs_reg[10]\(3),
      O => \data_out[7]_i_45_n_0\
    );
\data_out[7]_i_46\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[8]\(7),
      I1 => \pipe_regs_reg[9]\(7),
      I2 => \pipe_regs_reg[10]\(7),
      I3 => \data_out[7]_i_42_n_0\,
      O => \data_out[7]_i_46_n_0\
    );
\data_out[7]_i_47\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[8]\(6),
      I1 => \pipe_regs_reg[9]\(6),
      I2 => \pipe_regs_reg[10]\(6),
      I3 => \data_out[7]_i_43_n_0\,
      O => \data_out[7]_i_47_n_0\
    );
\data_out[7]_i_48\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[8]\(5),
      I1 => \pipe_regs_reg[9]\(5),
      I2 => \pipe_regs_reg[10]\(5),
      I3 => \data_out[7]_i_44_n_0\,
      O => \data_out[7]_i_48_n_0\
    );
\data_out[7]_i_49\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[8]\(4),
      I1 => \pipe_regs_reg[9]\(4),
      I2 => \pipe_regs_reg[10]\(4),
      I3 => \data_out[7]_i_45_n_0\,
      O => \data_out[7]_i_49_n_0\
    );
\data_out[7]_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EEE8E888"
    )
        port map (
      I0 => \data_out_reg[7]_i_16_n_4\,
      I1 => \data_out[7]_i_17_n_0\,
      I2 => \data_out_reg[7]_i_13_n_5\,
      I3 => \data_out_reg[7]_i_14_n_5\,
      I4 => \data_out_reg[7]_i_15_n_5\,
      O => \data_out[7]_i_5_n_0\
    );
\data_out[7]_i_52\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[11]\(2),
      I1 => \pipe_regs_reg[12]\(2),
      I2 => \pipe_regs_reg[13]\(2),
      O => \data_out[7]_i_52_n_0\
    );
\data_out[7]_i_53\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[11]\(1),
      I1 => \pipe_regs_reg[12]\(1),
      I2 => \pipe_regs_reg[13]\(1),
      O => \data_out[7]_i_53_n_0\
    );
\data_out[7]_i_54\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[11]\(0),
      I1 => \pipe_regs_reg[12]\(0),
      I2 => \pipe_regs_reg[13]\(0),
      O => \data_out[7]_i_54_n_0\
    );
\data_out[7]_i_55\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[11]\(3),
      I1 => \pipe_regs_reg[12]\(3),
      I2 => \pipe_regs_reg[13]\(3),
      I3 => \data_out[7]_i_52_n_0\,
      O => \data_out[7]_i_55_n_0\
    );
\data_out[7]_i_56\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[11]\(2),
      I1 => \pipe_regs_reg[12]\(2),
      I2 => \pipe_regs_reg[13]\(2),
      I3 => \data_out[7]_i_53_n_0\,
      O => \data_out[7]_i_56_n_0\
    );
\data_out[7]_i_57\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[11]\(1),
      I1 => \pipe_regs_reg[12]\(1),
      I2 => \pipe_regs_reg[13]\(1),
      I3 => \data_out[7]_i_54_n_0\,
      O => \data_out[7]_i_57_n_0\
    );
\data_out[7]_i_58\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \pipe_regs_reg[11]\(0),
      I1 => \pipe_regs_reg[12]\(0),
      I2 => \pipe_regs_reg[13]\(0),
      O => \data_out[7]_i_58_n_0\
    );
\data_out[7]_i_59\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[14]\(2),
      I1 => \pipe_regs_reg[15]\(2),
      I2 => \pipe_regs_reg[0]\(2),
      O => \data_out[7]_i_59_n_0\
    );
\data_out[7]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \data_out[7]_i_2_n_0\,
      I1 => \data_out[11]_i_19_n_0\,
      I2 => \data_out_reg[11]_i_18_n_4\,
      I3 => \data_out_reg[11]_i_17_n_5\,
      I4 => \data_out_reg[11]_i_16_n_5\,
      I5 => \data_out_reg[11]_i_15_n_5\,
      O => \data_out[7]_i_6_n_0\
    );
\data_out[7]_i_60\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[14]\(1),
      I1 => \pipe_regs_reg[15]\(1),
      I2 => \pipe_regs_reg[0]\(1),
      O => \data_out[7]_i_60_n_0\
    );
\data_out[7]_i_61\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \pipe_regs_reg[14]\(0),
      I1 => \pipe_regs_reg[15]\(0),
      I2 => \pipe_regs_reg[0]\(0),
      O => \data_out[7]_i_61_n_0\
    );
\data_out[7]_i_62\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[14]\(3),
      I1 => \pipe_regs_reg[15]\(3),
      I2 => \pipe_regs_reg[0]\(3),
      I3 => \data_out[7]_i_59_n_0\,
      O => \data_out[7]_i_62_n_0\
    );
\data_out[7]_i_63\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[14]\(2),
      I1 => \pipe_regs_reg[15]\(2),
      I2 => \pipe_regs_reg[0]\(2),
      I3 => \data_out[7]_i_60_n_0\,
      O => \data_out[7]_i_63_n_0\
    );
\data_out[7]_i_64\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \pipe_regs_reg[14]\(1),
      I1 => \pipe_regs_reg[15]\(1),
      I2 => \pipe_regs_reg[0]\(1),
      I3 => \data_out[7]_i_61_n_0\,
      O => \data_out[7]_i_64_n_0\
    );
\data_out[7]_i_65\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \pipe_regs_reg[14]\(0),
      I1 => \pipe_regs_reg[15]\(0),
      I2 => \pipe_regs_reg[0]\(0),
      O => \data_out[7]_i_65_n_0\
    );
\data_out[7]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \data_out[7]_i_3_n_0\,
      I1 => \data_out[7]_i_10_n_0\,
      I2 => \data_out_reg[11]_i_18_n_5\,
      I3 => \data_out_reg[11]_i_17_n_6\,
      I4 => \data_out_reg[11]_i_16_n_6\,
      I5 => \data_out_reg[11]_i_15_n_6\,
      O => \data_out[7]_i_7_n_0\
    );
\data_out[7]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \data_out[7]_i_4_n_0\,
      I1 => \data_out[7]_i_11_n_0\,
      I2 => \data_out_reg[11]_i_18_n_6\,
      I3 => \data_out_reg[11]_i_17_n_7\,
      I4 => \data_out_reg[11]_i_16_n_7\,
      I5 => \data_out_reg[11]_i_15_n_7\,
      O => \data_out[7]_i_8_n_0\
    );
\data_out[7]_i_9\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \data_out[7]_i_5_n_0\,
      I1 => \data_out[7]_i_12_n_0\,
      I2 => \data_out_reg[11]_i_18_n_7\,
      I3 => \data_out_reg[7]_i_15_n_4\,
      I4 => \data_out_reg[7]_i_14_n_4\,
      I5 => \data_out_reg[7]_i_13_n_4\,
      O => \data_out[7]_i_9_n_0\
    );
\data_out_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => p_0_in(0),
      Q => \data_out_reg[11]_0\(0)
    );
\data_out_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => p_0_in(10),
      Q => \data_out_reg[11]_0\(10)
    );
\data_out_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => p_0_in(11),
      Q => \data_out_reg[11]_0\(11)
    );
\data_out_reg[11]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \data_out_reg[7]_i_1_n_0\,
      CO(3) => \NLW_data_out_reg[11]_i_1_CO_UNCONNECTED\(3),
      CO(2) => \data_out_reg[11]_i_1_n_1\,
      CO(1) => \data_out_reg[11]_i_1_n_2\,
      CO(0) => \data_out_reg[11]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2) => \data_out[11]_i_2_n_0\,
      DI(1) => \data_out[11]_i_3_n_0\,
      DI(0) => \data_out[11]_i_4_n_0\,
      O(3 downto 0) => p_0_in(11 downto 8),
      S(3) => \data_out[11]_i_5_n_0\,
      S(2) => \data_out[11]_i_6_n_0\,
      S(1) => \data_out[11]_i_7_n_0\,
      S(0) => \data_out[11]_i_8_n_0\
    );
\data_out_reg[11]_i_11\: unisim.vcomponents.CARRY4
     port map (
      CI => \data_out_reg[11]_i_15_n_0\,
      CO(3 downto 2) => \NLW_data_out_reg[11]_i_11_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \data_out_reg[11]_i_11_n_2\,
      CO(0) => \NLW_data_out_reg[11]_i_11_CO_UNCONNECTED\(0),
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 1) => \NLW_data_out_reg[11]_i_11_O_UNCONNECTED\(3 downto 1),
      O(0) => \data_out_reg[11]_i_11_n_7\,
      S(3 downto 1) => B"001",
      S(0) => \data_out[11]_i_22_n_0\
    );
\data_out_reg[11]_i_12\: unisim.vcomponents.CARRY4
     port map (
      CI => \data_out_reg[11]_i_16_n_0\,
      CO(3 downto 2) => \NLW_data_out_reg[11]_i_12_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \data_out_reg[11]_i_12_n_2\,
      CO(0) => \NLW_data_out_reg[11]_i_12_CO_UNCONNECTED\(0),
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 1) => \NLW_data_out_reg[11]_i_12_O_UNCONNECTED\(3 downto 1),
      O(0) => \data_out_reg[11]_i_12_n_7\,
      S(3 downto 1) => B"001",
      S(0) => \data_out[11]_i_23_n_0\
    );
\data_out_reg[11]_i_13\: unisim.vcomponents.CARRY4
     port map (
      CI => \data_out_reg[11]_i_17_n_0\,
      CO(3) => \data_out_reg[11]_i_13_n_0\,
      CO(2) => \NLW_data_out_reg[11]_i_13_CO_UNCONNECTED\(2),
      CO(1) => \data_out_reg[11]_i_13_n_2\,
      CO(0) => \data_out_reg[11]_i_13_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2) => \data_out[11]_i_24_n_0\,
      DI(1) => \data_out[11]_i_25_n_0\,
      DI(0) => \data_out[11]_i_26_n_0\,
      O(3) => \NLW_data_out_reg[11]_i_13_O_UNCONNECTED\(3),
      O(2) => \data_out_reg[11]_i_13_n_5\,
      O(1) => \data_out_reg[11]_i_13_n_6\,
      O(0) => \data_out_reg[11]_i_13_n_7\,
      S(3) => '1',
      S(2) => \data_out[11]_i_27_n_0\,
      S(1) => \data_out[11]_i_28_n_0\,
      S(0) => \data_out[11]_i_29_n_0\
    );
\data_out_reg[11]_i_15\: unisim.vcomponents.CARRY4
     port map (
      CI => \data_out_reg[7]_i_13_n_0\,
      CO(3) => \data_out_reg[11]_i_15_n_0\,
      CO(2) => \data_out_reg[11]_i_15_n_1\,
      CO(1) => \data_out_reg[11]_i_15_n_2\,
      CO(0) => \data_out_reg[11]_i_15_n_3\,
      CYINIT => '0',
      DI(3) => \data_out[11]_i_30_n_0\,
      DI(2) => \data_out[11]_i_31_n_0\,
      DI(1) => \data_out[11]_i_32_n_0\,
      DI(0) => \data_out[11]_i_33_n_0\,
      O(3) => \data_out_reg[11]_i_15_n_4\,
      O(2) => \data_out_reg[11]_i_15_n_5\,
      O(1) => \data_out_reg[11]_i_15_n_6\,
      O(0) => \data_out_reg[11]_i_15_n_7\,
      S(3) => \data_out[11]_i_34_n_0\,
      S(2) => \data_out[11]_i_35_n_0\,
      S(1) => \data_out[11]_i_36_n_0\,
      S(0) => \data_out[11]_i_37_n_0\
    );
\data_out_reg[11]_i_16\: unisim.vcomponents.CARRY4
     port map (
      CI => \data_out_reg[7]_i_14_n_0\,
      CO(3) => \data_out_reg[11]_i_16_n_0\,
      CO(2) => \data_out_reg[11]_i_16_n_1\,
      CO(1) => \data_out_reg[11]_i_16_n_2\,
      CO(0) => \data_out_reg[11]_i_16_n_3\,
      CYINIT => '0',
      DI(3) => \data_out[11]_i_38_n_0\,
      DI(2) => \data_out[11]_i_39_n_0\,
      DI(1) => \data_out[11]_i_40_n_0\,
      DI(0) => \data_out[11]_i_41_n_0\,
      O(3) => \data_out_reg[11]_i_16_n_4\,
      O(2) => \data_out_reg[11]_i_16_n_5\,
      O(1) => \data_out_reg[11]_i_16_n_6\,
      O(0) => \data_out_reg[11]_i_16_n_7\,
      S(3) => \data_out[11]_i_42_n_0\,
      S(2) => \data_out[11]_i_43_n_0\,
      S(1) => \data_out[11]_i_44_n_0\,
      S(0) => \data_out[11]_i_45_n_0\
    );
\data_out_reg[11]_i_17\: unisim.vcomponents.CARRY4
     port map (
      CI => \data_out_reg[7]_i_15_n_0\,
      CO(3) => \data_out_reg[11]_i_17_n_0\,
      CO(2) => \data_out_reg[11]_i_17_n_1\,
      CO(1) => \data_out_reg[11]_i_17_n_2\,
      CO(0) => \data_out_reg[11]_i_17_n_3\,
      CYINIT => '0',
      DI(3) => \data_out[11]_i_46_n_0\,
      DI(2) => \data_out[11]_i_47_n_0\,
      DI(1) => \data_out[11]_i_48_n_0\,
      DI(0) => \data_out[11]_i_49_n_0\,
      O(3) => \data_out_reg[11]_i_17_n_4\,
      O(2) => \data_out_reg[11]_i_17_n_5\,
      O(1) => \data_out_reg[11]_i_17_n_6\,
      O(0) => \data_out_reg[11]_i_17_n_7\,
      S(3) => \data_out[11]_i_50_n_0\,
      S(2) => \data_out[11]_i_51_n_0\,
      S(1) => \data_out[11]_i_52_n_0\,
      S(0) => \data_out[11]_i_53_n_0\
    );
\data_out_reg[11]_i_18\: unisim.vcomponents.CARRY4
     port map (
      CI => \data_out_reg[7]_i_16_n_0\,
      CO(3) => \data_out_reg[11]_i_18_n_0\,
      CO(2) => \data_out_reg[11]_i_18_n_1\,
      CO(1) => \data_out_reg[11]_i_18_n_2\,
      CO(0) => \data_out_reg[11]_i_18_n_3\,
      CYINIT => '0',
      DI(3) => \data_out[11]_i_54_n_0\,
      DI(2) => \data_out[11]_i_55_n_0\,
      DI(1) => \data_out[11]_i_56_n_0\,
      DI(0) => \data_out[11]_i_57_n_0\,
      O(3) => \data_out_reg[11]_i_18_n_4\,
      O(2) => \data_out_reg[11]_i_18_n_5\,
      O(1) => \data_out_reg[11]_i_18_n_6\,
      O(0) => \data_out_reg[11]_i_18_n_7\,
      S(3) => \data_out[11]_i_58_n_0\,
      S(2) => \data_out[11]_i_59_n_0\,
      S(1) => \data_out[11]_i_60_n_0\,
      S(0) => \data_out[11]_i_61_n_0\
    );
\data_out_reg[11]_i_62\: unisim.vcomponents.CARRY4
     port map (
      CI => \data_out_reg[11]_i_64_n_0\,
      CO(3 downto 2) => \NLW_data_out_reg[11]_i_62_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \data_out_reg[11]_i_62_n_2\,
      CO(0) => \NLW_data_out_reg[11]_i_62_CO_UNCONNECTED\(0),
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 1) => \NLW_data_out_reg[11]_i_62_O_UNCONNECTED\(3 downto 1),
      O(0) => \data_out_reg[11]_i_62_n_7\,
      S(3 downto 1) => B"001",
      S(0) => \data_out[11]_i_68_n_0\
    );
\data_out_reg[11]_i_63\: unisim.vcomponents.CARRY4
     port map (
      CI => \data_out_reg[11]_i_65_n_0\,
      CO(3 downto 2) => \NLW_data_out_reg[11]_i_63_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \data_out_reg[11]_i_63_n_2\,
      CO(0) => \NLW_data_out_reg[11]_i_63_CO_UNCONNECTED\(0),
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 1) => \NLW_data_out_reg[11]_i_63_O_UNCONNECTED\(3 downto 1),
      O(0) => \data_out_reg[11]_i_63_n_7\,
      S(3 downto 1) => B"001",
      S(0) => \data_out[11]_i_69_n_0\
    );
\data_out_reg[11]_i_64\: unisim.vcomponents.CARRY4
     port map (
      CI => \data_out_reg[11]_i_66_n_0\,
      CO(3) => \data_out_reg[11]_i_64_n_0\,
      CO(2) => \data_out_reg[11]_i_64_n_1\,
      CO(1) => \data_out_reg[11]_i_64_n_2\,
      CO(0) => \data_out_reg[11]_i_64_n_3\,
      CYINIT => '0',
      DI(3) => \data_out[11]_i_70_n_0\,
      DI(2) => \data_out[11]_i_71_n_0\,
      DI(1) => \data_out[11]_i_72_n_0\,
      DI(0) => \data_out[11]_i_73_n_0\,
      O(3) => \data_out_reg[11]_i_64_n_4\,
      O(2) => \data_out_reg[11]_i_64_n_5\,
      O(1) => \data_out_reg[11]_i_64_n_6\,
      O(0) => \data_out_reg[11]_i_64_n_7\,
      S(3) => \data_out[11]_i_74_n_0\,
      S(2) => \data_out[11]_i_75_n_0\,
      S(1) => \data_out[11]_i_76_n_0\,
      S(0) => \data_out[11]_i_77_n_0\
    );
\data_out_reg[11]_i_65\: unisim.vcomponents.CARRY4
     port map (
      CI => \data_out_reg[11]_i_67_n_0\,
      CO(3) => \data_out_reg[11]_i_65_n_0\,
      CO(2) => \data_out_reg[11]_i_65_n_1\,
      CO(1) => \data_out_reg[11]_i_65_n_2\,
      CO(0) => \data_out_reg[11]_i_65_n_3\,
      CYINIT => '0',
      DI(3) => \data_out[11]_i_78_n_0\,
      DI(2) => \data_out[11]_i_79_n_0\,
      DI(1) => \data_out[11]_i_80_n_0\,
      DI(0) => \data_out[11]_i_81_n_0\,
      O(3) => \data_out_reg[11]_i_65_n_4\,
      O(2) => \data_out_reg[11]_i_65_n_5\,
      O(1) => \data_out_reg[11]_i_65_n_6\,
      O(0) => \data_out_reg[11]_i_65_n_7\,
      S(3) => \data_out[11]_i_82_n_0\,
      S(2) => \data_out[11]_i_83_n_0\,
      S(1) => \data_out[11]_i_84_n_0\,
      S(0) => \data_out[11]_i_85_n_0\
    );
\data_out_reg[11]_i_66\: unisim.vcomponents.CARRY4
     port map (
      CI => \data_out_reg[7]_i_50_n_0\,
      CO(3) => \data_out_reg[11]_i_66_n_0\,
      CO(2) => \data_out_reg[11]_i_66_n_1\,
      CO(1) => \data_out_reg[11]_i_66_n_2\,
      CO(0) => \data_out_reg[11]_i_66_n_3\,
      CYINIT => '0',
      DI(3) => \data_out[11]_i_86_n_0\,
      DI(2) => \data_out[11]_i_87_n_0\,
      DI(1) => \data_out[11]_i_88_n_0\,
      DI(0) => \data_out[11]_i_89_n_0\,
      O(3) => \data_out_reg[11]_i_66_n_4\,
      O(2) => \data_out_reg[11]_i_66_n_5\,
      O(1) => \data_out_reg[11]_i_66_n_6\,
      O(0) => \data_out_reg[11]_i_66_n_7\,
      S(3) => \data_out[11]_i_90_n_0\,
      S(2) => \data_out[11]_i_91_n_0\,
      S(1) => \data_out[11]_i_92_n_0\,
      S(0) => \data_out[11]_i_93_n_0\
    );
\data_out_reg[11]_i_67\: unisim.vcomponents.CARRY4
     port map (
      CI => \data_out_reg[7]_i_51_n_0\,
      CO(3) => \data_out_reg[11]_i_67_n_0\,
      CO(2) => \data_out_reg[11]_i_67_n_1\,
      CO(1) => \data_out_reg[11]_i_67_n_2\,
      CO(0) => \data_out_reg[11]_i_67_n_3\,
      CYINIT => '0',
      DI(3) => \data_out[11]_i_94_n_0\,
      DI(2) => \data_out[11]_i_95_n_0\,
      DI(1) => \data_out[11]_i_96_n_0\,
      DI(0) => \data_out[11]_i_97_n_0\,
      O(3) => \data_out_reg[11]_i_67_n_4\,
      O(2) => \data_out_reg[11]_i_67_n_5\,
      O(1) => \data_out_reg[11]_i_67_n_6\,
      O(0) => \data_out_reg[11]_i_67_n_7\,
      S(3) => \data_out[11]_i_98_n_0\,
      S(2) => \data_out[11]_i_99_n_0\,
      S(1) => \data_out[11]_i_100_n_0\,
      S(0) => \data_out[11]_i_101_n_0\
    );
\data_out_reg[11]_i_9\: unisim.vcomponents.CARRY4
     port map (
      CI => \data_out_reg[11]_i_18_n_0\,
      CO(3 downto 2) => \NLW_data_out_reg[11]_i_9_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \data_out_reg[11]_i_9_n_2\,
      CO(0) => \NLW_data_out_reg[11]_i_9_CO_UNCONNECTED\(0),
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 1) => \NLW_data_out_reg[11]_i_9_O_UNCONNECTED\(3 downto 1),
      O(0) => \data_out_reg[11]_i_9_n_7\,
      S(3 downto 1) => B"001",
      S(0) => \data_out[11]_i_21_n_0\
    );
\data_out_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => p_0_in(1),
      Q => \data_out_reg[11]_0\(1)
    );
\data_out_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => p_0_in(2),
      Q => \data_out_reg[11]_0\(2)
    );
\data_out_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => p_0_in(3),
      Q => \data_out_reg[11]_0\(3)
    );
\data_out_reg[3]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \data_out_reg[3]_i_2_n_0\,
      CO(3) => \data_out_reg[3]_i_1_n_0\,
      CO(2) => \data_out_reg[3]_i_1_n_1\,
      CO(1) => \data_out_reg[3]_i_1_n_2\,
      CO(0) => \data_out_reg[3]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => \data_out[3]_i_3_n_0\,
      DI(2) => \data_out[3]_i_4_n_0\,
      DI(1) => \data_out[3]_i_5_n_0\,
      DI(0) => \data_out[3]_i_6_n_0\,
      O(3 downto 0) => p_0_in(3 downto 0),
      S(3) => \data_out[3]_i_7_n_0\,
      S(2) => \data_out[3]_i_8_n_0\,
      S(1) => \data_out[3]_i_9_n_0\,
      S(0) => \data_out[3]_i_10_n_0\
    );
\data_out_reg[3]_i_14\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \data_out_reg[3]_i_14_n_0\,
      CO(2) => \data_out_reg[3]_i_14_n_1\,
      CO(1) => \data_out_reg[3]_i_14_n_2\,
      CO(0) => \data_out_reg[3]_i_14_n_3\,
      CYINIT => '0',
      DI(3) => \data_out[3]_i_27_n_0\,
      DI(2) => \data_out[3]_i_28_n_0\,
      DI(1) => \data_out[3]_i_29_n_0\,
      DI(0) => '0',
      O(3) => \data_out_reg[3]_i_14_n_4\,
      O(2) => \data_out_reg[3]_i_14_n_5\,
      O(1) => \data_out_reg[3]_i_14_n_6\,
      O(0) => \data_out_reg[3]_i_14_n_7\,
      S(3) => \data_out[3]_i_30_n_0\,
      S(2) => \data_out[3]_i_31_n_0\,
      S(1) => \data_out[3]_i_32_n_0\,
      S(0) => \data_out[3]_i_33_n_0\
    );
\data_out_reg[3]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \data_out_reg[3]_i_2_n_0\,
      CO(2) => \data_out_reg[3]_i_2_n_1\,
      CO(1) => \data_out_reg[3]_i_2_n_2\,
      CO(0) => \data_out_reg[3]_i_2_n_3\,
      CYINIT => '0',
      DI(3) => \data_out[3]_i_11_n_0\,
      DI(2) => \data_out[3]_i_12_n_0\,
      DI(1) => \data_out[3]_i_13_n_0\,
      DI(0) => \data_out_reg[3]_i_14_n_7\,
      O(3 downto 0) => \NLW_data_out_reg[3]_i_2_O_UNCONNECTED\(3 downto 0),
      S(3) => \data_out[3]_i_15_n_0\,
      S(2) => \data_out[3]_i_16_n_0\,
      S(1) => \data_out[3]_i_17_n_0\,
      S(0) => \data_out[3]_i_18_n_0\
    );
\data_out_reg[3]_i_22\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \data_out_reg[3]_i_22_n_0\,
      CO(2) => \data_out_reg[3]_i_22_n_1\,
      CO(1) => \data_out_reg[3]_i_22_n_2\,
      CO(0) => \data_out_reg[3]_i_22_n_3\,
      CYINIT => '0',
      DI(3) => \data_out[3]_i_34_n_0\,
      DI(2) => \data_out[3]_i_35_n_0\,
      DI(1) => \data_out[3]_i_36_n_0\,
      DI(0) => '0',
      O(3) => \data_out_reg[3]_i_22_n_4\,
      O(2) => \data_out_reg[3]_i_22_n_5\,
      O(1) => \data_out_reg[3]_i_22_n_6\,
      O(0) => \data_out_reg[3]_i_22_n_7\,
      S(3) => \data_out[3]_i_37_n_0\,
      S(2) => \data_out[3]_i_38_n_0\,
      S(1) => \data_out[3]_i_39_n_0\,
      S(0) => \data_out[3]_i_40_n_0\
    );
\data_out_reg[3]_i_23\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \data_out_reg[3]_i_23_n_0\,
      CO(2) => \data_out_reg[3]_i_23_n_1\,
      CO(1) => \data_out_reg[3]_i_23_n_2\,
      CO(0) => \data_out_reg[3]_i_23_n_3\,
      CYINIT => '0',
      DI(3) => \data_out[3]_i_41_n_0\,
      DI(2) => \data_out[3]_i_42_n_0\,
      DI(1) => \data_out[3]_i_43_n_0\,
      DI(0) => '0',
      O(3) => \data_out_reg[3]_i_23_n_4\,
      O(2) => \data_out_reg[3]_i_23_n_5\,
      O(1) => \data_out_reg[3]_i_23_n_6\,
      O(0) => \data_out_reg[3]_i_23_n_7\,
      S(3) => \data_out[3]_i_44_n_0\,
      S(2) => \data_out[3]_i_45_n_0\,
      S(1) => \data_out[3]_i_46_n_0\,
      S(0) => \data_out[3]_i_47_n_0\
    );
\data_out_reg[3]_i_24\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \data_out_reg[3]_i_24_n_0\,
      CO(2) => \data_out_reg[3]_i_24_n_1\,
      CO(1) => \data_out_reg[3]_i_24_n_2\,
      CO(0) => \data_out_reg[3]_i_24_n_3\,
      CYINIT => '0',
      DI(3) => \data_out[3]_i_48_n_0\,
      DI(2) => \data_out[3]_i_49_n_0\,
      DI(1) => \data_out[3]_i_50_n_0\,
      DI(0) => '0',
      O(3) => \data_out_reg[3]_i_24_n_4\,
      O(2) => \data_out_reg[3]_i_24_n_5\,
      O(1) => \data_out_reg[3]_i_24_n_6\,
      O(0) => \data_out_reg[3]_i_24_n_7\,
      S(3) => \data_out[3]_i_51_n_0\,
      S(2) => \data_out[3]_i_52_n_0\,
      S(1) => \data_out[3]_i_53_n_0\,
      S(0) => \data_out[3]_i_54_n_0\
    );
\data_out_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => p_0_in(4),
      Q => \data_out_reg[11]_0\(4)
    );
\data_out_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => p_0_in(5),
      Q => \data_out_reg[11]_0\(5)
    );
\data_out_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => p_0_in(6),
      Q => \data_out_reg[11]_0\(6)
    );
\data_out_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => p_0_in(7),
      Q => \data_out_reg[11]_0\(7)
    );
\data_out_reg[7]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \data_out_reg[3]_i_1_n_0\,
      CO(3) => \data_out_reg[7]_i_1_n_0\,
      CO(2) => \data_out_reg[7]_i_1_n_1\,
      CO(1) => \data_out_reg[7]_i_1_n_2\,
      CO(0) => \data_out_reg[7]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => \data_out[7]_i_2_n_0\,
      DI(2) => \data_out[7]_i_3_n_0\,
      DI(1) => \data_out[7]_i_4_n_0\,
      DI(0) => \data_out[7]_i_5_n_0\,
      O(3 downto 0) => p_0_in(7 downto 4),
      S(3) => \data_out[7]_i_6_n_0\,
      S(2) => \data_out[7]_i_7_n_0\,
      S(1) => \data_out[7]_i_8_n_0\,
      S(0) => \data_out[7]_i_9_n_0\
    );
\data_out_reg[7]_i_13\: unisim.vcomponents.CARRY4
     port map (
      CI => \data_out_reg[3]_i_22_n_0\,
      CO(3) => \data_out_reg[7]_i_13_n_0\,
      CO(2) => \data_out_reg[7]_i_13_n_1\,
      CO(1) => \data_out_reg[7]_i_13_n_2\,
      CO(0) => \data_out_reg[7]_i_13_n_3\,
      CYINIT => '0',
      DI(3) => \data_out[7]_i_18_n_0\,
      DI(2) => \data_out[7]_i_19_n_0\,
      DI(1) => \data_out[7]_i_20_n_0\,
      DI(0) => \data_out[7]_i_21_n_0\,
      O(3) => \data_out_reg[7]_i_13_n_4\,
      O(2) => \data_out_reg[7]_i_13_n_5\,
      O(1) => \data_out_reg[7]_i_13_n_6\,
      O(0) => \data_out_reg[7]_i_13_n_7\,
      S(3) => \data_out[7]_i_22_n_0\,
      S(2) => \data_out[7]_i_23_n_0\,
      S(1) => \data_out[7]_i_24_n_0\,
      S(0) => \data_out[7]_i_25_n_0\
    );
\data_out_reg[7]_i_14\: unisim.vcomponents.CARRY4
     port map (
      CI => \data_out_reg[3]_i_23_n_0\,
      CO(3) => \data_out_reg[7]_i_14_n_0\,
      CO(2) => \data_out_reg[7]_i_14_n_1\,
      CO(1) => \data_out_reg[7]_i_14_n_2\,
      CO(0) => \data_out_reg[7]_i_14_n_3\,
      CYINIT => '0',
      DI(3) => \data_out[7]_i_26_n_0\,
      DI(2) => \data_out[7]_i_27_n_0\,
      DI(1) => \data_out[7]_i_28_n_0\,
      DI(0) => \data_out[7]_i_29_n_0\,
      O(3) => \data_out_reg[7]_i_14_n_4\,
      O(2) => \data_out_reg[7]_i_14_n_5\,
      O(1) => \data_out_reg[7]_i_14_n_6\,
      O(0) => \data_out_reg[7]_i_14_n_7\,
      S(3) => \data_out[7]_i_30_n_0\,
      S(2) => \data_out[7]_i_31_n_0\,
      S(1) => \data_out[7]_i_32_n_0\,
      S(0) => \data_out[7]_i_33_n_0\
    );
\data_out_reg[7]_i_15\: unisim.vcomponents.CARRY4
     port map (
      CI => \data_out_reg[3]_i_24_n_0\,
      CO(3) => \data_out_reg[7]_i_15_n_0\,
      CO(2) => \data_out_reg[7]_i_15_n_1\,
      CO(1) => \data_out_reg[7]_i_15_n_2\,
      CO(0) => \data_out_reg[7]_i_15_n_3\,
      CYINIT => '0',
      DI(3) => \data_out[7]_i_34_n_0\,
      DI(2) => \data_out[7]_i_35_n_0\,
      DI(1) => \data_out[7]_i_36_n_0\,
      DI(0) => \data_out[7]_i_37_n_0\,
      O(3) => \data_out_reg[7]_i_15_n_4\,
      O(2) => \data_out_reg[7]_i_15_n_5\,
      O(1) => \data_out_reg[7]_i_15_n_6\,
      O(0) => \data_out_reg[7]_i_15_n_7\,
      S(3) => \data_out[7]_i_38_n_0\,
      S(2) => \data_out[7]_i_39_n_0\,
      S(1) => \data_out[7]_i_40_n_0\,
      S(0) => \data_out[7]_i_41_n_0\
    );
\data_out_reg[7]_i_16\: unisim.vcomponents.CARRY4
     port map (
      CI => \data_out_reg[3]_i_14_n_0\,
      CO(3) => \data_out_reg[7]_i_16_n_0\,
      CO(2) => \data_out_reg[7]_i_16_n_1\,
      CO(1) => \data_out_reg[7]_i_16_n_2\,
      CO(0) => \data_out_reg[7]_i_16_n_3\,
      CYINIT => '0',
      DI(3) => \data_out[7]_i_42_n_0\,
      DI(2) => \data_out[7]_i_43_n_0\,
      DI(1) => \data_out[7]_i_44_n_0\,
      DI(0) => \data_out[7]_i_45_n_0\,
      O(3) => \data_out_reg[7]_i_16_n_4\,
      O(2) => \data_out_reg[7]_i_16_n_5\,
      O(1) => \data_out_reg[7]_i_16_n_6\,
      O(0) => \data_out_reg[7]_i_16_n_7\,
      S(3) => \data_out[7]_i_46_n_0\,
      S(2) => \data_out[7]_i_47_n_0\,
      S(1) => \data_out[7]_i_48_n_0\,
      S(0) => \data_out[7]_i_49_n_0\
    );
\data_out_reg[7]_i_50\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \data_out_reg[7]_i_50_n_0\,
      CO(2) => \data_out_reg[7]_i_50_n_1\,
      CO(1) => \data_out_reg[7]_i_50_n_2\,
      CO(0) => \data_out_reg[7]_i_50_n_3\,
      CYINIT => '0',
      DI(3) => \data_out[7]_i_52_n_0\,
      DI(2) => \data_out[7]_i_53_n_0\,
      DI(1) => \data_out[7]_i_54_n_0\,
      DI(0) => '0',
      O(3) => \data_out_reg[7]_i_50_n_4\,
      O(2) => \data_out_reg[7]_i_50_n_5\,
      O(1) => \data_out_reg[7]_i_50_n_6\,
      O(0) => \data_out_reg[7]_i_50_n_7\,
      S(3) => \data_out[7]_i_55_n_0\,
      S(2) => \data_out[7]_i_56_n_0\,
      S(1) => \data_out[7]_i_57_n_0\,
      S(0) => \data_out[7]_i_58_n_0\
    );
\data_out_reg[7]_i_51\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \data_out_reg[7]_i_51_n_0\,
      CO(2) => \data_out_reg[7]_i_51_n_1\,
      CO(1) => \data_out_reg[7]_i_51_n_2\,
      CO(0) => \data_out_reg[7]_i_51_n_3\,
      CYINIT => '0',
      DI(3) => \data_out[7]_i_59_n_0\,
      DI(2) => \data_out[7]_i_60_n_0\,
      DI(1) => \data_out[7]_i_61_n_0\,
      DI(0) => '0',
      O(3) => \data_out_reg[7]_i_51_n_4\,
      O(2) => \data_out_reg[7]_i_51_n_5\,
      O(1) => \data_out_reg[7]_i_51_n_6\,
      O(0) => \data_out_reg[7]_i_51_n_7\,
      S(3) => \data_out[7]_i_62_n_0\,
      S(2) => \data_out[7]_i_63_n_0\,
      S(1) => \data_out[7]_i_64_n_0\,
      S(0) => \data_out[7]_i_65_n_0\
    );
\data_out_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => p_0_in(8),
      Q => \data_out_reg[11]_0\(8)
    );
\data_out_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => p_0_in(9),
      Q => \data_out_reg[11]_0\(9)
    );
\pipe_regs_reg[0][0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[0][11]_0\(0),
      Q => \pipe_regs_reg[0]\(0)
    );
\pipe_regs_reg[0][10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[0][11]_0\(10),
      Q => \pipe_regs_reg[0]\(10)
    );
\pipe_regs_reg[0][11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[0][11]_0\(11),
      Q => \pipe_regs_reg[0]\(11)
    );
\pipe_regs_reg[0][1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[0][11]_0\(1),
      Q => \pipe_regs_reg[0]\(1)
    );
\pipe_regs_reg[0][2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[0][11]_0\(2),
      Q => \pipe_regs_reg[0]\(2)
    );
\pipe_regs_reg[0][3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[0][11]_0\(3),
      Q => \pipe_regs_reg[0]\(3)
    );
\pipe_regs_reg[0][4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[0][11]_0\(4),
      Q => \pipe_regs_reg[0]\(4)
    );
\pipe_regs_reg[0][5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[0][11]_0\(5),
      Q => \pipe_regs_reg[0]\(5)
    );
\pipe_regs_reg[0][6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[0][11]_0\(6),
      Q => \pipe_regs_reg[0]\(6)
    );
\pipe_regs_reg[0][7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[0][11]_0\(7),
      Q => \pipe_regs_reg[0]\(7)
    );
\pipe_regs_reg[0][8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[0][11]_0\(8),
      Q => \pipe_regs_reg[0]\(8)
    );
\pipe_regs_reg[0][9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[0][11]_0\(9),
      Q => \pipe_regs_reg[0]\(9)
    );
\pipe_regs_reg[10][0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[9]\(0),
      Q => \pipe_regs_reg[10]\(0)
    );
\pipe_regs_reg[10][10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[9]\(10),
      Q => \pipe_regs_reg[10]\(10)
    );
\pipe_regs_reg[10][11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[9]\(11),
      Q => \pipe_regs_reg[10]\(11)
    );
\pipe_regs_reg[10][1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[9]\(1),
      Q => \pipe_regs_reg[10]\(1)
    );
\pipe_regs_reg[10][2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[9]\(2),
      Q => \pipe_regs_reg[10]\(2)
    );
\pipe_regs_reg[10][3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[9]\(3),
      Q => \pipe_regs_reg[10]\(3)
    );
\pipe_regs_reg[10][4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[9]\(4),
      Q => \pipe_regs_reg[10]\(4)
    );
\pipe_regs_reg[10][5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[9]\(5),
      Q => \pipe_regs_reg[10]\(5)
    );
\pipe_regs_reg[10][6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[9]\(6),
      Q => \pipe_regs_reg[10]\(6)
    );
\pipe_regs_reg[10][7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[9]\(7),
      Q => \pipe_regs_reg[10]\(7)
    );
\pipe_regs_reg[10][8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[9]\(8),
      Q => \pipe_regs_reg[10]\(8)
    );
\pipe_regs_reg[10][9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[9]\(9),
      Q => \pipe_regs_reg[10]\(9)
    );
\pipe_regs_reg[11][0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[10]\(0),
      Q => \pipe_regs_reg[11]\(0)
    );
\pipe_regs_reg[11][10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[10]\(10),
      Q => \pipe_regs_reg[11]\(10)
    );
\pipe_regs_reg[11][11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[10]\(11),
      Q => \pipe_regs_reg[11]\(11)
    );
\pipe_regs_reg[11][1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[10]\(1),
      Q => \pipe_regs_reg[11]\(1)
    );
\pipe_regs_reg[11][2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[10]\(2),
      Q => \pipe_regs_reg[11]\(2)
    );
\pipe_regs_reg[11][3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[10]\(3),
      Q => \pipe_regs_reg[11]\(3)
    );
\pipe_regs_reg[11][4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[10]\(4),
      Q => \pipe_regs_reg[11]\(4)
    );
\pipe_regs_reg[11][5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[10]\(5),
      Q => \pipe_regs_reg[11]\(5)
    );
\pipe_regs_reg[11][6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[10]\(6),
      Q => \pipe_regs_reg[11]\(6)
    );
\pipe_regs_reg[11][7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[10]\(7),
      Q => \pipe_regs_reg[11]\(7)
    );
\pipe_regs_reg[11][8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[10]\(8),
      Q => \pipe_regs_reg[11]\(8)
    );
\pipe_regs_reg[11][9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[10]\(9),
      Q => \pipe_regs_reg[11]\(9)
    );
\pipe_regs_reg[12][0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[11]\(0),
      Q => \pipe_regs_reg[12]\(0)
    );
\pipe_regs_reg[12][10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[11]\(10),
      Q => \pipe_regs_reg[12]\(10)
    );
\pipe_regs_reg[12][11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[11]\(11),
      Q => \pipe_regs_reg[12]\(11)
    );
\pipe_regs_reg[12][1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[11]\(1),
      Q => \pipe_regs_reg[12]\(1)
    );
\pipe_regs_reg[12][2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[11]\(2),
      Q => \pipe_regs_reg[12]\(2)
    );
\pipe_regs_reg[12][3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[11]\(3),
      Q => \pipe_regs_reg[12]\(3)
    );
\pipe_regs_reg[12][4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[11]\(4),
      Q => \pipe_regs_reg[12]\(4)
    );
\pipe_regs_reg[12][5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[11]\(5),
      Q => \pipe_regs_reg[12]\(5)
    );
\pipe_regs_reg[12][6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[11]\(6),
      Q => \pipe_regs_reg[12]\(6)
    );
\pipe_regs_reg[12][7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[11]\(7),
      Q => \pipe_regs_reg[12]\(7)
    );
\pipe_regs_reg[12][8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[11]\(8),
      Q => \pipe_regs_reg[12]\(8)
    );
\pipe_regs_reg[12][9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[11]\(9),
      Q => \pipe_regs_reg[12]\(9)
    );
\pipe_regs_reg[13][0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[12]\(0),
      Q => \pipe_regs_reg[13]\(0)
    );
\pipe_regs_reg[13][10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[12]\(10),
      Q => \pipe_regs_reg[13]\(10)
    );
\pipe_regs_reg[13][11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[12]\(11),
      Q => \pipe_regs_reg[13]\(11)
    );
\pipe_regs_reg[13][1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[12]\(1),
      Q => \pipe_regs_reg[13]\(1)
    );
\pipe_regs_reg[13][2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[12]\(2),
      Q => \pipe_regs_reg[13]\(2)
    );
\pipe_regs_reg[13][3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[12]\(3),
      Q => \pipe_regs_reg[13]\(3)
    );
\pipe_regs_reg[13][4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[12]\(4),
      Q => \pipe_regs_reg[13]\(4)
    );
\pipe_regs_reg[13][5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[12]\(5),
      Q => \pipe_regs_reg[13]\(5)
    );
\pipe_regs_reg[13][6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[12]\(6),
      Q => \pipe_regs_reg[13]\(6)
    );
\pipe_regs_reg[13][7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[12]\(7),
      Q => \pipe_regs_reg[13]\(7)
    );
\pipe_regs_reg[13][8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[12]\(8),
      Q => \pipe_regs_reg[13]\(8)
    );
\pipe_regs_reg[13][9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[12]\(9),
      Q => \pipe_regs_reg[13]\(9)
    );
\pipe_regs_reg[14][0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[13]\(0),
      Q => \pipe_regs_reg[14]\(0)
    );
\pipe_regs_reg[14][10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[13]\(10),
      Q => \pipe_regs_reg[14]\(10)
    );
\pipe_regs_reg[14][11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[13]\(11),
      Q => \pipe_regs_reg[14]\(11)
    );
\pipe_regs_reg[14][1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[13]\(1),
      Q => \pipe_regs_reg[14]\(1)
    );
\pipe_regs_reg[14][2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[13]\(2),
      Q => \pipe_regs_reg[14]\(2)
    );
\pipe_regs_reg[14][3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[13]\(3),
      Q => \pipe_regs_reg[14]\(3)
    );
\pipe_regs_reg[14][4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[13]\(4),
      Q => \pipe_regs_reg[14]\(4)
    );
\pipe_regs_reg[14][5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[13]\(5),
      Q => \pipe_regs_reg[14]\(5)
    );
\pipe_regs_reg[14][6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[13]\(6),
      Q => \pipe_regs_reg[14]\(6)
    );
\pipe_regs_reg[14][7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[13]\(7),
      Q => \pipe_regs_reg[14]\(7)
    );
\pipe_regs_reg[14][8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[13]\(8),
      Q => \pipe_regs_reg[14]\(8)
    );
\pipe_regs_reg[14][9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[13]\(9),
      Q => \pipe_regs_reg[14]\(9)
    );
\pipe_regs_reg[15][0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[14]\(0),
      Q => \pipe_regs_reg[15]\(0)
    );
\pipe_regs_reg[15][10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[14]\(10),
      Q => \pipe_regs_reg[15]\(10)
    );
\pipe_regs_reg[15][11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[14]\(11),
      Q => \pipe_regs_reg[15]\(11)
    );
\pipe_regs_reg[15][1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[14]\(1),
      Q => \pipe_regs_reg[15]\(1)
    );
\pipe_regs_reg[15][2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[14]\(2),
      Q => \pipe_regs_reg[15]\(2)
    );
\pipe_regs_reg[15][3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[14]\(3),
      Q => \pipe_regs_reg[15]\(3)
    );
\pipe_regs_reg[15][4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[14]\(4),
      Q => \pipe_regs_reg[15]\(4)
    );
\pipe_regs_reg[15][5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[14]\(5),
      Q => \pipe_regs_reg[15]\(5)
    );
\pipe_regs_reg[15][6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[14]\(6),
      Q => \pipe_regs_reg[15]\(6)
    );
\pipe_regs_reg[15][7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[14]\(7),
      Q => \pipe_regs_reg[15]\(7)
    );
\pipe_regs_reg[15][8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[14]\(8),
      Q => \pipe_regs_reg[15]\(8)
    );
\pipe_regs_reg[15][9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[14]\(9),
      Q => \pipe_regs_reg[15]\(9)
    );
\pipe_regs_reg[1][0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[0]\(0),
      Q => \pipe_regs_reg[1]\(0)
    );
\pipe_regs_reg[1][10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[0]\(10),
      Q => \pipe_regs_reg[1]\(10)
    );
\pipe_regs_reg[1][11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[0]\(11),
      Q => \pipe_regs_reg[1]\(11)
    );
\pipe_regs_reg[1][1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[0]\(1),
      Q => \pipe_regs_reg[1]\(1)
    );
\pipe_regs_reg[1][2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[0]\(2),
      Q => \pipe_regs_reg[1]\(2)
    );
\pipe_regs_reg[1][3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[0]\(3),
      Q => \pipe_regs_reg[1]\(3)
    );
\pipe_regs_reg[1][4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[0]\(4),
      Q => \pipe_regs_reg[1]\(4)
    );
\pipe_regs_reg[1][5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[0]\(5),
      Q => \pipe_regs_reg[1]\(5)
    );
\pipe_regs_reg[1][6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[0]\(6),
      Q => \pipe_regs_reg[1]\(6)
    );
\pipe_regs_reg[1][7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[0]\(7),
      Q => \pipe_regs_reg[1]\(7)
    );
\pipe_regs_reg[1][8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[0]\(8),
      Q => \pipe_regs_reg[1]\(8)
    );
\pipe_regs_reg[1][9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[0]\(9),
      Q => \pipe_regs_reg[1]\(9)
    );
\pipe_regs_reg[2][0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[1]\(0),
      Q => \pipe_regs_reg[2]\(0)
    );
\pipe_regs_reg[2][10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[1]\(10),
      Q => \pipe_regs_reg[2]\(10)
    );
\pipe_regs_reg[2][11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[1]\(11),
      Q => \pipe_regs_reg[2]\(11)
    );
\pipe_regs_reg[2][1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[1]\(1),
      Q => \pipe_regs_reg[2]\(1)
    );
\pipe_regs_reg[2][2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[1]\(2),
      Q => \pipe_regs_reg[2]\(2)
    );
\pipe_regs_reg[2][3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[1]\(3),
      Q => \pipe_regs_reg[2]\(3)
    );
\pipe_regs_reg[2][4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[1]\(4),
      Q => \pipe_regs_reg[2]\(4)
    );
\pipe_regs_reg[2][5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[1]\(5),
      Q => \pipe_regs_reg[2]\(5)
    );
\pipe_regs_reg[2][6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[1]\(6),
      Q => \pipe_regs_reg[2]\(6)
    );
\pipe_regs_reg[2][7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[1]\(7),
      Q => \pipe_regs_reg[2]\(7)
    );
\pipe_regs_reg[2][8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[1]\(8),
      Q => \pipe_regs_reg[2]\(8)
    );
\pipe_regs_reg[2][9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[1]\(9),
      Q => \pipe_regs_reg[2]\(9)
    );
\pipe_regs_reg[3][0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[2]\(0),
      Q => \pipe_regs_reg[3]\(0)
    );
\pipe_regs_reg[3][10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[2]\(10),
      Q => \pipe_regs_reg[3]\(10)
    );
\pipe_regs_reg[3][11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[2]\(11),
      Q => \pipe_regs_reg[3]\(11)
    );
\pipe_regs_reg[3][1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[2]\(1),
      Q => \pipe_regs_reg[3]\(1)
    );
\pipe_regs_reg[3][2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[2]\(2),
      Q => \pipe_regs_reg[3]\(2)
    );
\pipe_regs_reg[3][3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[2]\(3),
      Q => \pipe_regs_reg[3]\(3)
    );
\pipe_regs_reg[3][4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[2]\(4),
      Q => \pipe_regs_reg[3]\(4)
    );
\pipe_regs_reg[3][5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[2]\(5),
      Q => \pipe_regs_reg[3]\(5)
    );
\pipe_regs_reg[3][6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[2]\(6),
      Q => \pipe_regs_reg[3]\(6)
    );
\pipe_regs_reg[3][7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[2]\(7),
      Q => \pipe_regs_reg[3]\(7)
    );
\pipe_regs_reg[3][8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[2]\(8),
      Q => \pipe_regs_reg[3]\(8)
    );
\pipe_regs_reg[3][9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[2]\(9),
      Q => \pipe_regs_reg[3]\(9)
    );
\pipe_regs_reg[4][0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[3]\(0),
      Q => \pipe_regs_reg[4]\(0)
    );
\pipe_regs_reg[4][10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[3]\(10),
      Q => \pipe_regs_reg[4]\(10)
    );
\pipe_regs_reg[4][11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[3]\(11),
      Q => \pipe_regs_reg[4]\(11)
    );
\pipe_regs_reg[4][1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[3]\(1),
      Q => \pipe_regs_reg[4]\(1)
    );
\pipe_regs_reg[4][2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[3]\(2),
      Q => \pipe_regs_reg[4]\(2)
    );
\pipe_regs_reg[4][3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[3]\(3),
      Q => \pipe_regs_reg[4]\(3)
    );
\pipe_regs_reg[4][4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[3]\(4),
      Q => \pipe_regs_reg[4]\(4)
    );
\pipe_regs_reg[4][5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[3]\(5),
      Q => \pipe_regs_reg[4]\(5)
    );
\pipe_regs_reg[4][6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[3]\(6),
      Q => \pipe_regs_reg[4]\(6)
    );
\pipe_regs_reg[4][7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[3]\(7),
      Q => \pipe_regs_reg[4]\(7)
    );
\pipe_regs_reg[4][8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[3]\(8),
      Q => \pipe_regs_reg[4]\(8)
    );
\pipe_regs_reg[4][9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[3]\(9),
      Q => \pipe_regs_reg[4]\(9)
    );
\pipe_regs_reg[5][0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[4]\(0),
      Q => \pipe_regs_reg[5]\(0)
    );
\pipe_regs_reg[5][10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[4]\(10),
      Q => \pipe_regs_reg[5]\(10)
    );
\pipe_regs_reg[5][11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[4]\(11),
      Q => \pipe_regs_reg[5]\(11)
    );
\pipe_regs_reg[5][1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[4]\(1),
      Q => \pipe_regs_reg[5]\(1)
    );
\pipe_regs_reg[5][2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[4]\(2),
      Q => \pipe_regs_reg[5]\(2)
    );
\pipe_regs_reg[5][3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[4]\(3),
      Q => \pipe_regs_reg[5]\(3)
    );
\pipe_regs_reg[5][4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[4]\(4),
      Q => \pipe_regs_reg[5]\(4)
    );
\pipe_regs_reg[5][5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[4]\(5),
      Q => \pipe_regs_reg[5]\(5)
    );
\pipe_regs_reg[5][6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[4]\(6),
      Q => \pipe_regs_reg[5]\(6)
    );
\pipe_regs_reg[5][7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[4]\(7),
      Q => \pipe_regs_reg[5]\(7)
    );
\pipe_regs_reg[5][8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[4]\(8),
      Q => \pipe_regs_reg[5]\(8)
    );
\pipe_regs_reg[5][9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[4]\(9),
      Q => \pipe_regs_reg[5]\(9)
    );
\pipe_regs_reg[6][0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[5]\(0),
      Q => \pipe_regs_reg[6]\(0)
    );
\pipe_regs_reg[6][10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[5]\(10),
      Q => \pipe_regs_reg[6]\(10)
    );
\pipe_regs_reg[6][11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[5]\(11),
      Q => \pipe_regs_reg[6]\(11)
    );
\pipe_regs_reg[6][1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[5]\(1),
      Q => \pipe_regs_reg[6]\(1)
    );
\pipe_regs_reg[6][2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[5]\(2),
      Q => \pipe_regs_reg[6]\(2)
    );
\pipe_regs_reg[6][3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[5]\(3),
      Q => \pipe_regs_reg[6]\(3)
    );
\pipe_regs_reg[6][4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[5]\(4),
      Q => \pipe_regs_reg[6]\(4)
    );
\pipe_regs_reg[6][5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[5]\(5),
      Q => \pipe_regs_reg[6]\(5)
    );
\pipe_regs_reg[6][6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[5]\(6),
      Q => \pipe_regs_reg[6]\(6)
    );
\pipe_regs_reg[6][7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[5]\(7),
      Q => \pipe_regs_reg[6]\(7)
    );
\pipe_regs_reg[6][8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[5]\(8),
      Q => \pipe_regs_reg[6]\(8)
    );
\pipe_regs_reg[6][9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[5]\(9),
      Q => \pipe_regs_reg[6]\(9)
    );
\pipe_regs_reg[7][0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[6]\(0),
      Q => \pipe_regs_reg[7]\(0)
    );
\pipe_regs_reg[7][10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[6]\(10),
      Q => \pipe_regs_reg[7]\(10)
    );
\pipe_regs_reg[7][11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[6]\(11),
      Q => \pipe_regs_reg[7]\(11)
    );
\pipe_regs_reg[7][1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[6]\(1),
      Q => \pipe_regs_reg[7]\(1)
    );
\pipe_regs_reg[7][2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[6]\(2),
      Q => \pipe_regs_reg[7]\(2)
    );
\pipe_regs_reg[7][3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[6]\(3),
      Q => \pipe_regs_reg[7]\(3)
    );
\pipe_regs_reg[7][4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[6]\(4),
      Q => \pipe_regs_reg[7]\(4)
    );
\pipe_regs_reg[7][5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[6]\(5),
      Q => \pipe_regs_reg[7]\(5)
    );
\pipe_regs_reg[7][6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[6]\(6),
      Q => \pipe_regs_reg[7]\(6)
    );
\pipe_regs_reg[7][7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[6]\(7),
      Q => \pipe_regs_reg[7]\(7)
    );
\pipe_regs_reg[7][8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[6]\(8),
      Q => \pipe_regs_reg[7]\(8)
    );
\pipe_regs_reg[7][9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[6]\(9),
      Q => \pipe_regs_reg[7]\(9)
    );
\pipe_regs_reg[8][0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[7]\(0),
      Q => \pipe_regs_reg[8]\(0)
    );
\pipe_regs_reg[8][10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[7]\(10),
      Q => \pipe_regs_reg[8]\(10)
    );
\pipe_regs_reg[8][11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[7]\(11),
      Q => \pipe_regs_reg[8]\(11)
    );
\pipe_regs_reg[8][1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[7]\(1),
      Q => \pipe_regs_reg[8]\(1)
    );
\pipe_regs_reg[8][2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[7]\(2),
      Q => \pipe_regs_reg[8]\(2)
    );
\pipe_regs_reg[8][3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[7]\(3),
      Q => \pipe_regs_reg[8]\(3)
    );
\pipe_regs_reg[8][4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[7]\(4),
      Q => \pipe_regs_reg[8]\(4)
    );
\pipe_regs_reg[8][5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[7]\(5),
      Q => \pipe_regs_reg[8]\(5)
    );
\pipe_regs_reg[8][6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[7]\(6),
      Q => \pipe_regs_reg[8]\(6)
    );
\pipe_regs_reg[8][7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[7]\(7),
      Q => \pipe_regs_reg[8]\(7)
    );
\pipe_regs_reg[8][8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[7]\(8),
      Q => \pipe_regs_reg[8]\(8)
    );
\pipe_regs_reg[8][9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[7]\(9),
      Q => \pipe_regs_reg[8]\(9)
    );
\pipe_regs_reg[9][0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[8]\(0),
      Q => \pipe_regs_reg[9]\(0)
    );
\pipe_regs_reg[9][10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[8]\(10),
      Q => \pipe_regs_reg[9]\(10)
    );
\pipe_regs_reg[9][11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[8]\(11),
      Q => \pipe_regs_reg[9]\(11)
    );
\pipe_regs_reg[9][1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[8]\(1),
      Q => \pipe_regs_reg[9]\(1)
    );
\pipe_regs_reg[9][2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[8]\(2),
      Q => \pipe_regs_reg[9]\(2)
    );
\pipe_regs_reg[9][3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[8]\(3),
      Q => \pipe_regs_reg[9]\(3)
    );
\pipe_regs_reg[9][4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[8]\(4),
      Q => \pipe_regs_reg[9]\(4)
    );
\pipe_regs_reg[9][5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[8]\(5),
      Q => \pipe_regs_reg[9]\(5)
    );
\pipe_regs_reg[9][6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[8]\(6),
      Q => \pipe_regs_reg[9]\(6)
    );
\pipe_regs_reg[9][7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[8]\(7),
      Q => \pipe_regs_reg[9]\(7)
    );
\pipe_regs_reg[9][8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[8]\(8),
      Q => \pipe_regs_reg[9]\(8)
    );
\pipe_regs_reg[9][9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => \pipe_regs_reg[8]\(9),
      Q => \pipe_regs_reg[9]\(9)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_Prescaler is
  port (
    sample_tick : out STD_LOGIC;
    sclk : out STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    sample_tick_reg_0 : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_Prescaler;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_Prescaler is
  signal clk_reg_i_1_n_0 : STD_LOGIC;
  signal count : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal \count[0]_i_1_n_0\ : STD_LOGIC;
  signal \count[1]_i_1_n_0\ : STD_LOGIC;
  signal \count[2]_i_1_n_0\ : STD_LOGIC;
  signal \sample_tick__0_n_0\ : STD_LOGIC;
  signal \^sclk\ : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of clk_reg_i_1 : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \count[0]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \count[2]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \sample_tick__0\ : label is "soft_lutpair5";
begin
  sclk <= \^sclk\;
clk_reg_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB04"
    )
        port map (
      I0 => count(1),
      I1 => count(2),
      I2 => count(0),
      I3 => \^sclk\,
      O => clk_reg_i_1_n_0
    );
clk_reg_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => sample_tick_reg_0,
      D => clk_reg_i_1_n_0,
      Q => \^sclk\
    );
\count[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"0B"
    )
        port map (
      I0 => count(1),
      I1 => count(2),
      I2 => count(0),
      O => \count[0]_i_1_n_0\
    );
\count[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => count(1),
      I1 => count(0),
      O => \count[1]_i_1_n_0\
    );
\count[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"68"
    )
        port map (
      I0 => count(1),
      I1 => count(0),
      I2 => count(2),
      O => \count[2]_i_1_n_0\
    );
\count_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => sample_tick_reg_0,
      D => \count[0]_i_1_n_0\,
      Q => count(0)
    );
\count_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => sample_tick_reg_0,
      D => \count[1]_i_1_n_0\,
      Q => count(1)
    );
\count_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => sample_tick_reg_0,
      D => \count[2]_i_1_n_0\,
      Q => count(2)
    );
\sample_tick__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0010"
    )
        port map (
      I0 => count(1),
      I1 => count(0),
      I2 => count(2),
      I3 => \^sclk\,
      O => \sample_tick__0_n_0\
    );
sample_tick_reg: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => sample_tick_reg_0,
      D => \sample_tick__0_n_0\,
      Q => sample_tick
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ShiftRegister is
  port (
    p_0_in : out STD_LOGIC;
    \s_reg_reg[13]_0\ : out STD_LOGIC_VECTOR ( 11 downto 0 );
    \bit_count_reg[0]_0\ : in STD_LOGIC;
    E : in STD_LOGIC_VECTOR ( 0 to 0 );
    s00_axi_aclk : in STD_LOGIC;
    \bit_count_reg[4]_0\ : in STD_LOGIC;
    sdata : in STD_LOGIC;
    \bit_count_reg[4]_1\ : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ShiftRegister;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ShiftRegister is
  signal \bit_count[0]_i_1_n_0\ : STD_LOGIC;
  signal \bit_count[1]_i_1_n_0\ : STD_LOGIC;
  signal \bit_count[2]_i_1_n_0\ : STD_LOGIC;
  signal \bit_count[3]_i_1_n_0\ : STD_LOGIC;
  signal \bit_count[4]_i_2_n_0\ : STD_LOGIC;
  signal bit_count_reg : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal \^s_reg_reg[13]_0\ : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal \s_reg_reg_n_0_[0]\ : STD_LOGIC;
  signal \s_reg_reg_n_0_[1]\ : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \bit_count[0]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \bit_count[1]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \bit_count[2]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \bit_count[3]_i_1\ : label is "soft_lutpair7";
begin
  \s_reg_reg[13]_0\(11 downto 0) <= \^s_reg_reg[13]_0\(11 downto 0);
\FSM_sequential_state[0]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EAAAAAAA"
    )
        port map (
      I0 => bit_count_reg(4),
      I1 => bit_count_reg(3),
      I2 => bit_count_reg(0),
      I3 => bit_count_reg(1),
      I4 => bit_count_reg(2),
      O => p_0_in
    );
\bit_count[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => bit_count_reg(0),
      I1 => \bit_count_reg[0]_0\,
      O => \bit_count[0]_i_1_n_0\
    );
\bit_count[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"06"
    )
        port map (
      I0 => bit_count_reg(1),
      I1 => bit_count_reg(0),
      I2 => \bit_count_reg[0]_0\,
      O => \bit_count[1]_i_1_n_0\
    );
\bit_count[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"006A"
    )
        port map (
      I0 => bit_count_reg(2),
      I1 => bit_count_reg(1),
      I2 => bit_count_reg(0),
      I3 => \bit_count_reg[0]_0\,
      O => \bit_count[2]_i_1_n_0\
    );
\bit_count[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00006AAA"
    )
        port map (
      I0 => bit_count_reg(3),
      I1 => bit_count_reg(2),
      I2 => bit_count_reg(0),
      I3 => bit_count_reg(1),
      I4 => \bit_count_reg[0]_0\,
      O => \bit_count[3]_i_1_n_0\
    );
\bit_count[4]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000000006AAAAAAA"
    )
        port map (
      I0 => bit_count_reg(4),
      I1 => bit_count_reg(3),
      I2 => bit_count_reg(1),
      I3 => bit_count_reg(0),
      I4 => bit_count_reg(2),
      I5 => \bit_count_reg[0]_0\,
      O => \bit_count[4]_i_2_n_0\
    );
\bit_count_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \bit_count_reg[4]_1\(0),
      CLR => \bit_count_reg[4]_0\,
      D => \bit_count[0]_i_1_n_0\,
      Q => bit_count_reg(0)
    );
\bit_count_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \bit_count_reg[4]_1\(0),
      CLR => \bit_count_reg[4]_0\,
      D => \bit_count[1]_i_1_n_0\,
      Q => bit_count_reg(1)
    );
\bit_count_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \bit_count_reg[4]_1\(0),
      CLR => \bit_count_reg[4]_0\,
      D => \bit_count[2]_i_1_n_0\,
      Q => bit_count_reg(2)
    );
\bit_count_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \bit_count_reg[4]_1\(0),
      CLR => \bit_count_reg[4]_0\,
      D => \bit_count[3]_i_1_n_0\,
      Q => bit_count_reg(3)
    );
\bit_count_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \bit_count_reg[4]_1\(0),
      CLR => \bit_count_reg[4]_0\,
      D => \bit_count[4]_i_2_n_0\,
      Q => bit_count_reg(4)
    );
\s_reg_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \bit_count_reg[4]_0\,
      D => sdata,
      Q => \s_reg_reg_n_0_[0]\
    );
\s_reg_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \bit_count_reg[4]_0\,
      D => \^s_reg_reg[13]_0\(7),
      Q => \^s_reg_reg[13]_0\(8)
    );
\s_reg_reg[11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \bit_count_reg[4]_0\,
      D => \^s_reg_reg[13]_0\(8),
      Q => \^s_reg_reg[13]_0\(9)
    );
\s_reg_reg[12]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \bit_count_reg[4]_0\,
      D => \^s_reg_reg[13]_0\(9),
      Q => \^s_reg_reg[13]_0\(10)
    );
\s_reg_reg[13]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \bit_count_reg[4]_0\,
      D => \^s_reg_reg[13]_0\(10),
      Q => \^s_reg_reg[13]_0\(11)
    );
\s_reg_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \bit_count_reg[4]_0\,
      D => \s_reg_reg_n_0_[0]\,
      Q => \s_reg_reg_n_0_[1]\
    );
\s_reg_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \bit_count_reg[4]_0\,
      D => \s_reg_reg_n_0_[1]\,
      Q => \^s_reg_reg[13]_0\(0)
    );
\s_reg_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \bit_count_reg[4]_0\,
      D => \^s_reg_reg[13]_0\(0),
      Q => \^s_reg_reg[13]_0\(1)
    );
\s_reg_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \bit_count_reg[4]_0\,
      D => \^s_reg_reg[13]_0\(1),
      Q => \^s_reg_reg[13]_0\(2)
    );
\s_reg_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \bit_count_reg[4]_0\,
      D => \^s_reg_reg[13]_0\(2),
      Q => \^s_reg_reg[13]_0\(3)
    );
\s_reg_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \bit_count_reg[4]_0\,
      D => \^s_reg_reg[13]_0\(3),
      Q => \^s_reg_reg[13]_0\(4)
    );
\s_reg_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \bit_count_reg[4]_0\,
      D => \^s_reg_reg[13]_0\(4),
      Q => \^s_reg_reg[13]_0\(5)
    );
\s_reg_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \bit_count_reg[4]_0\,
      D => \^s_reg_reg[13]_0\(5),
      Q => \^s_reg_reg[13]_0\(6)
    );
\s_reg_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \bit_count_reg[4]_0\,
      D => \^s_reg_reg[13]_0\(6),
      Q => \^s_reg_reg[13]_0\(7)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ADC_Controller is
  port (
    AR : out STD_LOGIC_VECTOR ( 0 to 0 );
    CS_reg : out STD_LOGIC;
    sclk : out STD_LOGIC;
    \s_reg_reg[13]\ : out STD_LOGIC_VECTOR ( 11 downto 0 );
    \data_out_reg[11]\ : out STD_LOGIC_VECTOR ( 11 downto 0 );
    s00_axi_aclk : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 0 to 0 );
    sdata : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ADC_Controller;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ADC_Controller is
  signal \^ar\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \^cs_reg\ : STD_LOGIC;
  signal FSM_ADC_n_1 : STD_LOGIC;
  signal FSM_ADC_n_2 : STD_LOGIC;
  signal FSM_ADC_n_3 : STD_LOGIC;
  signal FSM_ADC_n_5 : STD_LOGIC;
  signal FSM_ADC_n_6 : STD_LOGIC;
  signal internal_start_reg_n_0 : STD_LOGIC;
  signal p_0_in : STD_LOGIC;
  signal s_reg : STD_LOGIC;
  signal \^s_reg_reg[13]\ : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal sample_tick : STD_LOGIC;
  signal state : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[0]\ : label is "s_acquiring:01,s_wait_clear:10,s_idle:00,iSTATE:11";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[1]\ : label is "s_acquiring:01,s_wait_clear:10,s_idle:00,iSTATE:11";
begin
  AR(0) <= \^ar\(0);
  CS_reg <= \^cs_reg\;
  \s_reg_reg[13]\(11 downto 0) <= \^s_reg_reg[13]\(11 downto 0);
FSM_ADC: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_FSM
     port map (
      CS_reg_0 => \^cs_reg\,
      DRDY_reg_0 => FSM_ADC_n_1,
      DRDY_reg_1 => \^ar\(0),
      E(0) => FSM_ADC_n_3,
      \FSM_sequential_state_reg[0]_0\ => FSM_ADC_n_2,
      \FSM_sequential_state_reg[0]_1\ => internal_start_reg_n_0,
      \FSM_sequential_state_reg[1]_0\ => FSM_ADC_n_5,
      \FSM_sequential_state_reg[1]_1\ => FSM_ADC_n_6,
      Q(0) => Q(0),
      en_Shift_reg_0(0) => s_reg,
      p_0_in => p_0_in,
      s00_axi_aclk => s00_axi_aclk,
      sample_tick => sample_tick,
      state(1 downto 0) => state(1 downto 0)
    );
\FSM_sequential_state_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \^ar\(0),
      D => FSM_ADC_n_6,
      Q => state(0)
    );
\FSM_sequential_state_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \^ar\(0),
      D => FSM_ADC_n_5,
      Q => state(1)
    );
Inst_MAV: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_MovingAverage
     port map (
      E(0) => FSM_ADC_n_1,
      \data_out_reg[11]_0\(11 downto 0) => \data_out_reg[11]\(11 downto 0),
      \pipe_regs_reg[0][11]_0\(11 downto 0) => \^s_reg_reg[13]\(11 downto 0),
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_aresetn => s00_axi_aresetn,
      s00_axi_aresetn_0 => \^ar\(0)
    );
PSC_ADC: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_Prescaler
     port map (
      s00_axi_aclk => s00_axi_aclk,
      sample_tick => sample_tick,
      sample_tick_reg_0 => \^ar\(0),
      sclk => sclk
    );
ShiftReg_ADC: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ShiftRegister
     port map (
      E(0) => s_reg,
      \bit_count_reg[0]_0\ => \^cs_reg\,
      \bit_count_reg[4]_0\ => \^ar\(0),
      \bit_count_reg[4]_1\(0) => FSM_ADC_n_3,
      p_0_in => p_0_in,
      s00_axi_aclk => s00_axi_aclk,
      \s_reg_reg[13]_0\(11 downto 0) => \^s_reg_reg[13]\(11 downto 0),
      sdata => sdata
    );
internal_start_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \^ar\(0),
      D => FSM_ADC_n_2,
      Q => internal_start_reg_n_0
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_AXI_ADC_Controller_v1_0_S00_AXI is
  port (
    axi_rvalid_reg_0 : out STD_LOGIC;
    S_AXI_ARREADY : out STD_LOGIC;
    cs_n : out STD_LOGIC;
    S_AXI_WREADY : out STD_LOGIC;
    S_AXI_AWREADY : out STD_LOGIC;
    s00_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    sclk : out STD_LOGIC;
    s00_axi_bvalid : out STD_LOGIC;
    s00_axi_arvalid : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    s00_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_awaddr : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_araddr : in STD_LOGIC_VECTOR ( 1 downto 0 );
    sdata : in STD_LOGIC;
    s00_axi_awvalid : in STD_LOGIC;
    s00_axi_wvalid : in STD_LOGIC;
    s00_axi_bready : in STD_LOGIC;
    s00_axi_rready : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_AXI_ADC_Controller_v1_0_S00_AXI;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_AXI_ADC_Controller_v1_0_S00_AXI is
  signal \^s_axi_arready\ : STD_LOGIC;
  signal \^s_axi_awready\ : STD_LOGIC;
  signal \^s_axi_wready\ : STD_LOGIC;
  signal aw_en_i_1_n_0 : STD_LOGIC;
  signal aw_en_reg_n_0 : STD_LOGIC;
  signal axi_araddr : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \axi_araddr[2]_i_1_n_0\ : STD_LOGIC;
  signal \axi_araddr[3]_i_1_n_0\ : STD_LOGIC;
  signal axi_arready0 : STD_LOGIC;
  signal \axi_awaddr[2]_i_1_n_0\ : STD_LOGIC;
  signal \axi_awaddr[3]_i_1_n_0\ : STD_LOGIC;
  signal axi_awready0 : STD_LOGIC;
  signal axi_bvalid_i_1_n_0 : STD_LOGIC;
  signal axi_rdata : STD_LOGIC;
  signal \axi_rdata[0]_i_1_n_0\ : STD_LOGIC;
  signal \axi_rdata[10]_i_1_n_0\ : STD_LOGIC;
  signal \axi_rdata[11]_i_1_n_0\ : STD_LOGIC;
  signal \axi_rdata[1]_i_1_n_0\ : STD_LOGIC;
  signal \axi_rdata[2]_i_1_n_0\ : STD_LOGIC;
  signal \axi_rdata[31]_i_1_n_0\ : STD_LOGIC;
  signal \axi_rdata[3]_i_1_n_0\ : STD_LOGIC;
  signal \axi_rdata[4]_i_1_n_0\ : STD_LOGIC;
  signal \axi_rdata[5]_i_1_n_0\ : STD_LOGIC;
  signal \axi_rdata[6]_i_1_n_0\ : STD_LOGIC;
  signal \axi_rdata[7]_i_1_n_0\ : STD_LOGIC;
  signal \axi_rdata[8]_i_1_n_0\ : STD_LOGIC;
  signal \axi_rdata[9]_i_1_n_0\ : STD_LOGIC;
  signal axi_rvalid_i_1_n_0 : STD_LOGIC;
  signal \^axi_rvalid_reg_0\ : STD_LOGIC;
  signal axi_wready0 : STD_LOGIC;
  signal data_out : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal p_0_in_0 : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal p_2_in : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal rst : STD_LOGIC;
  signal \^s00_axi_bvalid\ : STD_LOGIC;
  signal slv_reg0 : STD_LOGIC_VECTOR ( 31 downto 1 );
  signal slv_reg0_1 : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[0]\ : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of axi_arready_i_1 : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of axi_awready_i_1 : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of axi_rvalid_i_1 : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of axi_wready_i_1 : label is "soft_lutpair9";
begin
  S_AXI_ARREADY <= \^s_axi_arready\;
  S_AXI_AWREADY <= \^s_axi_awready\;
  S_AXI_WREADY <= \^s_axi_wready\;
  axi_rvalid_reg_0 <= \^axi_rvalid_reg_0\;
  s00_axi_bvalid <= \^s00_axi_bvalid\;
Inst_ADC: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ADC_Controller
     port map (
      AR(0) => rst,
      CS_reg => cs_n,
      Q(0) => \slv_reg0_reg_n_0_[0]\,
      \data_out_reg[11]\(11 downto 0) => data_out(11 downto 0),
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_aresetn => s00_axi_aresetn,
      \s_reg_reg[13]\(11 downto 0) => p_2_in(11 downto 0),
      sclk => sclk,
      sdata => sdata
    );
aw_en_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F7FFF700F700F700"
    )
        port map (
      I0 => s00_axi_wvalid,
      I1 => s00_axi_awvalid,
      I2 => \^s_axi_awready\,
      I3 => aw_en_reg_n_0,
      I4 => s00_axi_bready,
      I5 => \^s00_axi_bvalid\,
      O => aw_en_i_1_n_0
    );
aw_en_reg: unisim.vcomponents.FDSE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => aw_en_i_1_n_0,
      Q => aw_en_reg_n_0,
      S => rst
    );
\axi_araddr[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FBFF0800"
    )
        port map (
      I0 => s00_axi_araddr(0),
      I1 => s00_axi_aresetn,
      I2 => \^s_axi_arready\,
      I3 => s00_axi_arvalid,
      I4 => axi_araddr(2),
      O => \axi_araddr[2]_i_1_n_0\
    );
\axi_araddr[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FBFF0800"
    )
        port map (
      I0 => s00_axi_araddr(1),
      I1 => s00_axi_aresetn,
      I2 => \^s_axi_arready\,
      I3 => s00_axi_arvalid,
      I4 => axi_araddr(3),
      O => \axi_araddr[3]_i_1_n_0\
    );
\axi_araddr_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_araddr[2]_i_1_n_0\,
      Q => axi_araddr(2),
      R => '0'
    );
\axi_araddr_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_araddr[3]_i_1_n_0\,
      Q => axi_araddr(3),
      R => '0'
    );
axi_arready_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => s00_axi_arvalid,
      I1 => \^s_axi_arready\,
      O => axi_arready0
    );
axi_arready_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_arready0,
      Q => \^s_axi_arready\,
      R => rst
    );
\axi_awaddr[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"BF80"
    )
        port map (
      I0 => s00_axi_awaddr(0),
      I1 => s00_axi_aresetn,
      I2 => axi_awready0,
      I3 => p_0_in_0(0),
      O => \axi_awaddr[2]_i_1_n_0\
    );
\axi_awaddr[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"BF80"
    )
        port map (
      I0 => s00_axi_awaddr(1),
      I1 => s00_axi_aresetn,
      I2 => axi_awready0,
      I3 => p_0_in_0(1),
      O => \axi_awaddr[3]_i_1_n_0\
    );
\axi_awaddr_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_awaddr[2]_i_1_n_0\,
      Q => p_0_in_0(0),
      R => '0'
    );
\axi_awaddr_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_awaddr[3]_i_1_n_0\,
      Q => p_0_in_0(1),
      R => '0'
    );
axi_awready_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2000"
    )
        port map (
      I0 => aw_en_reg_n_0,
      I1 => \^s_axi_awready\,
      I2 => s00_axi_awvalid,
      I3 => s00_axi_wvalid,
      O => axi_awready0
    );
axi_awready_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_awready0,
      Q => \^s_axi_awready\,
      R => rst
    );
axi_bvalid_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000FFFF80008000"
    )
        port map (
      I0 => \^s_axi_awready\,
      I1 => \^s_axi_wready\,
      I2 => s00_axi_wvalid,
      I3 => s00_axi_awvalid,
      I4 => s00_axi_bready,
      I5 => \^s00_axi_bvalid\,
      O => axi_bvalid_i_1_n_0
    );
axi_bvalid_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_bvalid_i_1_n_0,
      Q => \^s00_axi_bvalid\,
      R => rst
    );
\axi_rdata[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => p_2_in(0),
      I1 => axi_araddr(2),
      I2 => data_out(0),
      I3 => axi_araddr(3),
      I4 => \slv_reg0_reg_n_0_[0]\,
      O => \axi_rdata[0]_i_1_n_0\
    );
\axi_rdata[10]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => p_2_in(10),
      I1 => axi_araddr(2),
      I2 => data_out(10),
      I3 => axi_araddr(3),
      I4 => slv_reg0(10),
      O => \axi_rdata[10]_i_1_n_0\
    );
\axi_rdata[11]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => p_2_in(11),
      I1 => axi_araddr(2),
      I2 => data_out(11),
      I3 => axi_araddr(3),
      I4 => slv_reg0(11),
      O => \axi_rdata[11]_i_1_n_0\
    );
\axi_rdata[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => p_2_in(1),
      I1 => axi_araddr(2),
      I2 => data_out(1),
      I3 => axi_araddr(3),
      I4 => slv_reg0(1),
      O => \axi_rdata[1]_i_1_n_0\
    );
\axi_rdata[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => p_2_in(2),
      I1 => axi_araddr(2),
      I2 => data_out(2),
      I3 => axi_araddr(3),
      I4 => slv_reg0(2),
      O => \axi_rdata[2]_i_1_n_0\
    );
\axi_rdata[31]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2000200020000000"
    )
        port map (
      I0 => s00_axi_arvalid,
      I1 => \^axi_rvalid_reg_0\,
      I2 => \^s_axi_arready\,
      I3 => s00_axi_aresetn,
      I4 => axi_araddr(2),
      I5 => axi_araddr(3),
      O => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata[31]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => s00_axi_aresetn,
      I1 => \^s_axi_arready\,
      I2 => \^axi_rvalid_reg_0\,
      I3 => s00_axi_arvalid,
      O => axi_rdata
    );
\axi_rdata[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => p_2_in(3),
      I1 => axi_araddr(2),
      I2 => data_out(3),
      I3 => axi_araddr(3),
      I4 => slv_reg0(3),
      O => \axi_rdata[3]_i_1_n_0\
    );
\axi_rdata[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => p_2_in(4),
      I1 => axi_araddr(2),
      I2 => data_out(4),
      I3 => axi_araddr(3),
      I4 => slv_reg0(4),
      O => \axi_rdata[4]_i_1_n_0\
    );
\axi_rdata[5]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => p_2_in(5),
      I1 => axi_araddr(2),
      I2 => data_out(5),
      I3 => axi_araddr(3),
      I4 => slv_reg0(5),
      O => \axi_rdata[5]_i_1_n_0\
    );
\axi_rdata[6]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => p_2_in(6),
      I1 => axi_araddr(2),
      I2 => data_out(6),
      I3 => axi_araddr(3),
      I4 => slv_reg0(6),
      O => \axi_rdata[6]_i_1_n_0\
    );
\axi_rdata[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => p_2_in(7),
      I1 => axi_araddr(2),
      I2 => data_out(7),
      I3 => axi_araddr(3),
      I4 => slv_reg0(7),
      O => \axi_rdata[7]_i_1_n_0\
    );
\axi_rdata[8]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => p_2_in(8),
      I1 => axi_araddr(2),
      I2 => data_out(8),
      I3 => axi_araddr(3),
      I4 => slv_reg0(8),
      O => \axi_rdata[8]_i_1_n_0\
    );
\axi_rdata[9]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => p_2_in(9),
      I1 => axi_araddr(2),
      I2 => data_out(9),
      I3 => axi_araddr(3),
      I4 => slv_reg0(9),
      O => \axi_rdata[9]_i_1_n_0\
    );
\axi_rdata_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => \axi_rdata[0]_i_1_n_0\,
      Q => s00_axi_rdata(0),
      R => '0'
    );
\axi_rdata_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => \axi_rdata[10]_i_1_n_0\,
      Q => s00_axi_rdata(10),
      R => '0'
    );
\axi_rdata_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => \axi_rdata[11]_i_1_n_0\,
      Q => s00_axi_rdata(11),
      R => '0'
    );
\axi_rdata_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => slv_reg0(12),
      Q => s00_axi_rdata(12),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => slv_reg0(13),
      Q => s00_axi_rdata(13),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => slv_reg0(14),
      Q => s00_axi_rdata(14),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => slv_reg0(15),
      Q => s00_axi_rdata(15),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => slv_reg0(16),
      Q => s00_axi_rdata(16),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => slv_reg0(17),
      Q => s00_axi_rdata(17),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => slv_reg0(18),
      Q => s00_axi_rdata(18),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => slv_reg0(19),
      Q => s00_axi_rdata(19),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => \axi_rdata[1]_i_1_n_0\,
      Q => s00_axi_rdata(1),
      R => '0'
    );
\axi_rdata_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => slv_reg0(20),
      Q => s00_axi_rdata(20),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => slv_reg0(21),
      Q => s00_axi_rdata(21),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => slv_reg0(22),
      Q => s00_axi_rdata(22),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => slv_reg0(23),
      Q => s00_axi_rdata(23),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => slv_reg0(24),
      Q => s00_axi_rdata(24),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => slv_reg0(25),
      Q => s00_axi_rdata(25),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => slv_reg0(26),
      Q => s00_axi_rdata(26),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => slv_reg0(27),
      Q => s00_axi_rdata(27),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => slv_reg0(28),
      Q => s00_axi_rdata(28),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => slv_reg0(29),
      Q => s00_axi_rdata(29),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => \axi_rdata[2]_i_1_n_0\,
      Q => s00_axi_rdata(2),
      R => '0'
    );
\axi_rdata_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => slv_reg0(30),
      Q => s00_axi_rdata(30),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => slv_reg0(31),
      Q => s00_axi_rdata(31),
      R => \axi_rdata[31]_i_1_n_0\
    );
\axi_rdata_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => \axi_rdata[3]_i_1_n_0\,
      Q => s00_axi_rdata(3),
      R => '0'
    );
\axi_rdata_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => \axi_rdata[4]_i_1_n_0\,
      Q => s00_axi_rdata(4),
      R => '0'
    );
\axi_rdata_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => \axi_rdata[5]_i_1_n_0\,
      Q => s00_axi_rdata(5),
      R => '0'
    );
\axi_rdata_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => \axi_rdata[6]_i_1_n_0\,
      Q => s00_axi_rdata(6),
      R => '0'
    );
\axi_rdata_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => \axi_rdata[7]_i_1_n_0\,
      Q => s00_axi_rdata(7),
      R => '0'
    );
\axi_rdata_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => \axi_rdata[8]_i_1_n_0\,
      Q => s00_axi_rdata(8),
      R => '0'
    );
\axi_rdata_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => \axi_rdata[9]_i_1_n_0\,
      Q => s00_axi_rdata(9),
      R => '0'
    );
axi_rvalid_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"08F8"
    )
        port map (
      I0 => \^s_axi_arready\,
      I1 => s00_axi_arvalid,
      I2 => \^axi_rvalid_reg_0\,
      I3 => s00_axi_rready,
      O => axi_rvalid_i_1_n_0
    );
axi_rvalid_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_rvalid_i_1_n_0,
      Q => \^axi_rvalid_reg_0\,
      R => rst
    );
axi_wready_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2000"
    )
        port map (
      I0 => aw_en_reg_n_0,
      I1 => \^s_axi_wready\,
      I2 => s00_axi_awvalid,
      I3 => s00_axi_wvalid,
      O => axi_wready0
    );
axi_wready_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_wready0,
      Q => \^s_axi_wready\,
      R => rst
    );
\slv_reg0[31]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000008000000000"
    )
        port map (
      I0 => \^s_axi_wready\,
      I1 => \^s_axi_awready\,
      I2 => s00_axi_wvalid,
      I3 => p_0_in_0(1),
      I4 => p_0_in_0(0),
      I5 => s00_axi_awvalid,
      O => slv_reg0_1
    );
\slv_reg0_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_1,
      D => s00_axi_wdata(0),
      Q => \slv_reg0_reg_n_0_[0]\,
      R => rst
    );
\slv_reg0_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_1,
      D => s00_axi_wdata(10),
      Q => slv_reg0(10),
      R => rst
    );
\slv_reg0_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_1,
      D => s00_axi_wdata(11),
      Q => slv_reg0(11),
      R => rst
    );
\slv_reg0_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_1,
      D => s00_axi_wdata(12),
      Q => slv_reg0(12),
      R => rst
    );
\slv_reg0_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_1,
      D => s00_axi_wdata(13),
      Q => slv_reg0(13),
      R => rst
    );
\slv_reg0_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_1,
      D => s00_axi_wdata(14),
      Q => slv_reg0(14),
      R => rst
    );
\slv_reg0_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_1,
      D => s00_axi_wdata(15),
      Q => slv_reg0(15),
      R => rst
    );
\slv_reg0_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_1,
      D => s00_axi_wdata(16),
      Q => slv_reg0(16),
      R => rst
    );
\slv_reg0_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_1,
      D => s00_axi_wdata(17),
      Q => slv_reg0(17),
      R => rst
    );
\slv_reg0_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_1,
      D => s00_axi_wdata(18),
      Q => slv_reg0(18),
      R => rst
    );
\slv_reg0_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_1,
      D => s00_axi_wdata(19),
      Q => slv_reg0(19),
      R => rst
    );
\slv_reg0_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_1,
      D => s00_axi_wdata(1),
      Q => slv_reg0(1),
      R => rst
    );
\slv_reg0_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_1,
      D => s00_axi_wdata(20),
      Q => slv_reg0(20),
      R => rst
    );
\slv_reg0_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_1,
      D => s00_axi_wdata(21),
      Q => slv_reg0(21),
      R => rst
    );
\slv_reg0_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_1,
      D => s00_axi_wdata(22),
      Q => slv_reg0(22),
      R => rst
    );
\slv_reg0_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_1,
      D => s00_axi_wdata(23),
      Q => slv_reg0(23),
      R => rst
    );
\slv_reg0_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_1,
      D => s00_axi_wdata(24),
      Q => slv_reg0(24),
      R => rst
    );
\slv_reg0_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_1,
      D => s00_axi_wdata(25),
      Q => slv_reg0(25),
      R => rst
    );
\slv_reg0_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_1,
      D => s00_axi_wdata(26),
      Q => slv_reg0(26),
      R => rst
    );
\slv_reg0_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_1,
      D => s00_axi_wdata(27),
      Q => slv_reg0(27),
      R => rst
    );
\slv_reg0_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_1,
      D => s00_axi_wdata(28),
      Q => slv_reg0(28),
      R => rst
    );
\slv_reg0_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_1,
      D => s00_axi_wdata(29),
      Q => slv_reg0(29),
      R => rst
    );
\slv_reg0_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_1,
      D => s00_axi_wdata(2),
      Q => slv_reg0(2),
      R => rst
    );
\slv_reg0_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_1,
      D => s00_axi_wdata(30),
      Q => slv_reg0(30),
      R => rst
    );
\slv_reg0_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_1,
      D => s00_axi_wdata(31),
      Q => slv_reg0(31),
      R => rst
    );
\slv_reg0_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_1,
      D => s00_axi_wdata(3),
      Q => slv_reg0(3),
      R => rst
    );
\slv_reg0_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_1,
      D => s00_axi_wdata(4),
      Q => slv_reg0(4),
      R => rst
    );
\slv_reg0_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_1,
      D => s00_axi_wdata(5),
      Q => slv_reg0(5),
      R => rst
    );
\slv_reg0_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_1,
      D => s00_axi_wdata(6),
      Q => slv_reg0(6),
      R => rst
    );
\slv_reg0_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_1,
      D => s00_axi_wdata(7),
      Q => slv_reg0(7),
      R => rst
    );
\slv_reg0_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_1,
      D => s00_axi_wdata(8),
      Q => slv_reg0(8),
      R => rst
    );
\slv_reg0_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_1,
      D => s00_axi_wdata(9),
      Q => slv_reg0(9),
      R => rst
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_AXI_ADC_Controller_v1_0 is
  port (
    axi_rvalid_reg : out STD_LOGIC;
    S_AXI_ARREADY : out STD_LOGIC;
    cs_n : out STD_LOGIC;
    S_AXI_WREADY : out STD_LOGIC;
    S_AXI_AWREADY : out STD_LOGIC;
    s00_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    sclk : out STD_LOGIC;
    s00_axi_bvalid : out STD_LOGIC;
    s00_axi_arvalid : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    s00_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_awaddr : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_araddr : in STD_LOGIC_VECTOR ( 1 downto 0 );
    sdata : in STD_LOGIC;
    s00_axi_awvalid : in STD_LOGIC;
    s00_axi_wvalid : in STD_LOGIC;
    s00_axi_bready : in STD_LOGIC;
    s00_axi_rready : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_AXI_ADC_Controller_v1_0;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_AXI_ADC_Controller_v1_0 is
begin
AXI_ADC_Controller_v1_0_S00_AXI_inst: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_AXI_ADC_Controller_v1_0_S00_AXI
     port map (
      S_AXI_ARREADY => S_AXI_ARREADY,
      S_AXI_AWREADY => S_AXI_AWREADY,
      S_AXI_WREADY => S_AXI_WREADY,
      axi_rvalid_reg_0 => axi_rvalid_reg,
      cs_n => cs_n,
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_araddr(1 downto 0) => s00_axi_araddr(1 downto 0),
      s00_axi_aresetn => s00_axi_aresetn,
      s00_axi_arvalid => s00_axi_arvalid,
      s00_axi_awaddr(1 downto 0) => s00_axi_awaddr(1 downto 0),
      s00_axi_awvalid => s00_axi_awvalid,
      s00_axi_bready => s00_axi_bready,
      s00_axi_bvalid => s00_axi_bvalid,
      s00_axi_rdata(31 downto 0) => s00_axi_rdata(31 downto 0),
      s00_axi_rready => s00_axi_rready,
      s00_axi_wdata(31 downto 0) => s00_axi_wdata(31 downto 0),
      s00_axi_wvalid => s00_axi_wvalid,
      sclk => sclk,
      sdata => sdata
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  port (
    sdata : in STD_LOGIC;
    sclk : out STD_LOGIC;
    cs_n : out STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    s00_axi_awaddr : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s00_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_awvalid : in STD_LOGIC;
    s00_axi_awready : out STD_LOGIC;
    s00_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s00_axi_wvalid : in STD_LOGIC;
    s00_axi_wready : out STD_LOGIC;
    s00_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_bvalid : out STD_LOGIC;
    s00_axi_bready : in STD_LOGIC;
    s00_axi_araddr : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s00_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_arvalid : in STD_LOGIC;
    s00_axi_arready : out STD_LOGIC;
    s00_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_rvalid : out STD_LOGIC;
    s00_axi_rready : in STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "design_1_AXI_ADC_Controller_0_2,AXI_ADC_Controller_v1_0,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
  attribute x_core_info : string;
  attribute x_core_info of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "AXI_ADC_Controller_v1_0,Vivado 2019.2";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  signal \<const0>\ : STD_LOGIC;
  attribute x_interface_info : string;
  attribute x_interface_info of s00_axi_aclk : signal is "xilinx.com:signal:clock:1.0 S00_AXI_CLK CLK";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of s00_axi_aclk : signal is "XIL_INTERFACENAME S00_AXI_CLK, ASSOCIATED_BUSIF S00_AXI, ASSOCIATED_RESET s00_axi_aresetn, FREQ_HZ 1e+08, PHASE 0.000, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0";
  attribute x_interface_info of s00_axi_aresetn : signal is "xilinx.com:signal:reset:1.0 S00_AXI_RST RST";
  attribute x_interface_parameter of s00_axi_aresetn : signal is "XIL_INTERFACENAME S00_AXI_RST, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute x_interface_info of s00_axi_arready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARREADY";
  attribute x_interface_info of s00_axi_arvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARVALID";
  attribute x_interface_info of s00_axi_awready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWREADY";
  attribute x_interface_info of s00_axi_awvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWVALID";
  attribute x_interface_info of s00_axi_bready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BREADY";
  attribute x_interface_info of s00_axi_bvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BVALID";
  attribute x_interface_info of s00_axi_rready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RREADY";
  attribute x_interface_info of s00_axi_rvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RVALID";
  attribute x_interface_info of s00_axi_wready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WREADY";
  attribute x_interface_info of s00_axi_wvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WVALID";
  attribute x_interface_info of s00_axi_araddr : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARADDR";
  attribute x_interface_info of s00_axi_arprot : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARPROT";
  attribute x_interface_info of s00_axi_awaddr : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWADDR";
  attribute x_interface_parameter of s00_axi_awaddr : signal is "XIL_INTERFACENAME S00_AXI, WIZ_DATA_WIDTH 32, WIZ_NUM_REG 4, SUPPORTS_NARROW_BURST 0, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 1e+08, ID_WIDTH 0, ADDR_WIDTH 4, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, NUM_READ_OUTSTANDING 2, NUM_WRITE_OUTSTANDING 2, MAX_BURST_LENGTH 1, PHASE 0.000, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0";
  attribute x_interface_info of s00_axi_awprot : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWPROT";
  attribute x_interface_info of s00_axi_bresp : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BRESP";
  attribute x_interface_info of s00_axi_rdata : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RDATA";
  attribute x_interface_info of s00_axi_rresp : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RRESP";
  attribute x_interface_info of s00_axi_wdata : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WDATA";
  attribute x_interface_info of s00_axi_wstrb : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WSTRB";
begin
  s00_axi_bresp(1) <= \<const0>\;
  s00_axi_bresp(0) <= \<const0>\;
  s00_axi_rresp(1) <= \<const0>\;
  s00_axi_rresp(0) <= \<const0>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
U0: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_AXI_ADC_Controller_v1_0
     port map (
      S_AXI_ARREADY => s00_axi_arready,
      S_AXI_AWREADY => s00_axi_awready,
      S_AXI_WREADY => s00_axi_wready,
      axi_rvalid_reg => s00_axi_rvalid,
      cs_n => cs_n,
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_araddr(1 downto 0) => s00_axi_araddr(3 downto 2),
      s00_axi_aresetn => s00_axi_aresetn,
      s00_axi_arvalid => s00_axi_arvalid,
      s00_axi_awaddr(1 downto 0) => s00_axi_awaddr(3 downto 2),
      s00_axi_awvalid => s00_axi_awvalid,
      s00_axi_bready => s00_axi_bready,
      s00_axi_bvalid => s00_axi_bvalid,
      s00_axi_rdata(31 downto 0) => s00_axi_rdata(31 downto 0),
      s00_axi_rready => s00_axi_rready,
      s00_axi_wdata(31 downto 0) => s00_axi_wdata(31 downto 0),
      s00_axi_wvalid => s00_axi_wvalid,
      sclk => sclk,
      sdata => sdata
    );
end STRUCTURE;
