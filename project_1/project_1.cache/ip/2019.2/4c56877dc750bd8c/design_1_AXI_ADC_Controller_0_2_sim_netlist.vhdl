-- Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
-- Date        : Tue Dec 16 22:14:18 2025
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
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_FrequencyMeter is
  port (
    s00_axi_aresetn_0 : out STD_LOGIC;
    D : out STD_LOGIC_VECTOR ( 31 downto 0 );
    Q : in STD_LOGIC_VECTOR ( 11 downto 0 );
    s00_axi_aresetn : in STD_LOGIC;
    \axi_rdata_reg[11]\ : in STD_LOGIC_VECTOR ( 11 downto 0 );
    axi_araddr : in STD_LOGIC_VECTOR ( 1 downto 0 );
    MAV_OUT : in STD_LOGIC_VECTOR ( 11 downto 0 );
    \axi_rdata_reg[31]\ : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_aclk : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_FrequencyMeter;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_FrequencyMeter is
  signal PERIOD_OUT : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal current_freq : STD_LOGIC;
  signal data0 : STD_LOGIC_VECTOR ( 27 downto 1 );
  signal pulse_count : STD_LOGIC;
  signal \pulse_count0_carry__0_n_0\ : STD_LOGIC;
  signal \pulse_count0_carry__0_n_1\ : STD_LOGIC;
  signal \pulse_count0_carry__0_n_2\ : STD_LOGIC;
  signal \pulse_count0_carry__0_n_3\ : STD_LOGIC;
  signal \pulse_count0_carry__0_n_4\ : STD_LOGIC;
  signal \pulse_count0_carry__0_n_5\ : STD_LOGIC;
  signal \pulse_count0_carry__0_n_6\ : STD_LOGIC;
  signal \pulse_count0_carry__0_n_7\ : STD_LOGIC;
  signal \pulse_count0_carry__1_n_0\ : STD_LOGIC;
  signal \pulse_count0_carry__1_n_1\ : STD_LOGIC;
  signal \pulse_count0_carry__1_n_2\ : STD_LOGIC;
  signal \pulse_count0_carry__1_n_3\ : STD_LOGIC;
  signal \pulse_count0_carry__1_n_4\ : STD_LOGIC;
  signal \pulse_count0_carry__1_n_5\ : STD_LOGIC;
  signal \pulse_count0_carry__1_n_6\ : STD_LOGIC;
  signal \pulse_count0_carry__1_n_7\ : STD_LOGIC;
  signal \pulse_count0_carry__2_n_0\ : STD_LOGIC;
  signal \pulse_count0_carry__2_n_1\ : STD_LOGIC;
  signal \pulse_count0_carry__2_n_2\ : STD_LOGIC;
  signal \pulse_count0_carry__2_n_3\ : STD_LOGIC;
  signal \pulse_count0_carry__2_n_4\ : STD_LOGIC;
  signal \pulse_count0_carry__2_n_5\ : STD_LOGIC;
  signal \pulse_count0_carry__2_n_6\ : STD_LOGIC;
  signal \pulse_count0_carry__2_n_7\ : STD_LOGIC;
  signal \pulse_count0_carry__3_n_0\ : STD_LOGIC;
  signal \pulse_count0_carry__3_n_1\ : STD_LOGIC;
  signal \pulse_count0_carry__3_n_2\ : STD_LOGIC;
  signal \pulse_count0_carry__3_n_3\ : STD_LOGIC;
  signal \pulse_count0_carry__3_n_4\ : STD_LOGIC;
  signal \pulse_count0_carry__3_n_5\ : STD_LOGIC;
  signal \pulse_count0_carry__3_n_6\ : STD_LOGIC;
  signal \pulse_count0_carry__3_n_7\ : STD_LOGIC;
  signal \pulse_count0_carry__4_n_0\ : STD_LOGIC;
  signal \pulse_count0_carry__4_n_1\ : STD_LOGIC;
  signal \pulse_count0_carry__4_n_2\ : STD_LOGIC;
  signal \pulse_count0_carry__4_n_3\ : STD_LOGIC;
  signal \pulse_count0_carry__4_n_4\ : STD_LOGIC;
  signal \pulse_count0_carry__4_n_5\ : STD_LOGIC;
  signal \pulse_count0_carry__4_n_6\ : STD_LOGIC;
  signal \pulse_count0_carry__4_n_7\ : STD_LOGIC;
  signal \pulse_count0_carry__5_n_0\ : STD_LOGIC;
  signal \pulse_count0_carry__5_n_1\ : STD_LOGIC;
  signal \pulse_count0_carry__5_n_2\ : STD_LOGIC;
  signal \pulse_count0_carry__5_n_3\ : STD_LOGIC;
  signal \pulse_count0_carry__5_n_4\ : STD_LOGIC;
  signal \pulse_count0_carry__5_n_5\ : STD_LOGIC;
  signal \pulse_count0_carry__5_n_6\ : STD_LOGIC;
  signal \pulse_count0_carry__5_n_7\ : STD_LOGIC;
  signal \pulse_count0_carry__6_n_2\ : STD_LOGIC;
  signal \pulse_count0_carry__6_n_3\ : STD_LOGIC;
  signal \pulse_count0_carry__6_n_5\ : STD_LOGIC;
  signal \pulse_count0_carry__6_n_6\ : STD_LOGIC;
  signal \pulse_count0_carry__6_n_7\ : STD_LOGIC;
  signal pulse_count0_carry_n_0 : STD_LOGIC;
  signal pulse_count0_carry_n_1 : STD_LOGIC;
  signal pulse_count0_carry_n_2 : STD_LOGIC;
  signal pulse_count0_carry_n_3 : STD_LOGIC;
  signal pulse_count0_carry_n_4 : STD_LOGIC;
  signal pulse_count0_carry_n_5 : STD_LOGIC;
  signal pulse_count0_carry_n_6 : STD_LOGIC;
  signal pulse_count0_carry_n_7 : STD_LOGIC;
  signal \pulse_count[0]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count[10]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count[11]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count[12]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count[13]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count[14]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count[15]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count[16]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count[17]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count[18]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count[19]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count[1]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count[20]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count[21]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count[22]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count[23]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count[24]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count[25]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count[26]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count[27]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count[28]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count[29]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count[2]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count[30]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count[31]_i_2_n_0\ : STD_LOGIC;
  signal \pulse_count[3]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count[4]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count[5]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count[6]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count[7]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count[8]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count[9]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count_reg_n_0_[0]\ : STD_LOGIC;
  signal \pulse_count_reg_n_0_[10]\ : STD_LOGIC;
  signal \pulse_count_reg_n_0_[11]\ : STD_LOGIC;
  signal \pulse_count_reg_n_0_[12]\ : STD_LOGIC;
  signal \pulse_count_reg_n_0_[13]\ : STD_LOGIC;
  signal \pulse_count_reg_n_0_[14]\ : STD_LOGIC;
  signal \pulse_count_reg_n_0_[15]\ : STD_LOGIC;
  signal \pulse_count_reg_n_0_[16]\ : STD_LOGIC;
  signal \pulse_count_reg_n_0_[17]\ : STD_LOGIC;
  signal \pulse_count_reg_n_0_[18]\ : STD_LOGIC;
  signal \pulse_count_reg_n_0_[19]\ : STD_LOGIC;
  signal \pulse_count_reg_n_0_[1]\ : STD_LOGIC;
  signal \pulse_count_reg_n_0_[20]\ : STD_LOGIC;
  signal \pulse_count_reg_n_0_[21]\ : STD_LOGIC;
  signal \pulse_count_reg_n_0_[22]\ : STD_LOGIC;
  signal \pulse_count_reg_n_0_[23]\ : STD_LOGIC;
  signal \pulse_count_reg_n_0_[24]\ : STD_LOGIC;
  signal \pulse_count_reg_n_0_[25]\ : STD_LOGIC;
  signal \pulse_count_reg_n_0_[26]\ : STD_LOGIC;
  signal \pulse_count_reg_n_0_[27]\ : STD_LOGIC;
  signal \pulse_count_reg_n_0_[28]\ : STD_LOGIC;
  signal \pulse_count_reg_n_0_[29]\ : STD_LOGIC;
  signal \pulse_count_reg_n_0_[2]\ : STD_LOGIC;
  signal \pulse_count_reg_n_0_[30]\ : STD_LOGIC;
  signal \pulse_count_reg_n_0_[31]\ : STD_LOGIC;
  signal \pulse_count_reg_n_0_[3]\ : STD_LOGIC;
  signal \pulse_count_reg_n_0_[4]\ : STD_LOGIC;
  signal \pulse_count_reg_n_0_[5]\ : STD_LOGIC;
  signal \pulse_count_reg_n_0_[6]\ : STD_LOGIC;
  signal \pulse_count_reg_n_0_[7]\ : STD_LOGIC;
  signal \pulse_count_reg_n_0_[8]\ : STD_LOGIC;
  signal \pulse_count_reg_n_0_[9]\ : STD_LOGIC;
  signal \^s00_axi_aresetn_0\ : STD_LOGIC;
  signal \signal_state0__5_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \signal_state0__5_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \signal_state0__5_carry__0_n_3\ : STD_LOGIC;
  signal \signal_state0__5_carry_i_1_n_0\ : STD_LOGIC;
  signal \signal_state0__5_carry_i_2_n_0\ : STD_LOGIC;
  signal \signal_state0__5_carry_i_3_n_0\ : STD_LOGIC;
  signal \signal_state0__5_carry_i_4_n_0\ : STD_LOGIC;
  signal \signal_state0__5_carry_i_5_n_0\ : STD_LOGIC;
  signal \signal_state0__5_carry_i_6_n_0\ : STD_LOGIC;
  signal \signal_state0__5_carry_i_7_n_0\ : STD_LOGIC;
  signal \signal_state0__5_carry_i_8_n_0\ : STD_LOGIC;
  signal \signal_state0__5_carry_n_0\ : STD_LOGIC;
  signal \signal_state0__5_carry_n_1\ : STD_LOGIC;
  signal \signal_state0__5_carry_n_2\ : STD_LOGIC;
  signal \signal_state0__5_carry_n_3\ : STD_LOGIC;
  signal \signal_state0_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \signal_state0_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \signal_state0_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \signal_state0_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \signal_state0_carry__0_n_2\ : STD_LOGIC;
  signal \signal_state0_carry__0_n_3\ : STD_LOGIC;
  signal signal_state0_carry_i_1_n_0 : STD_LOGIC;
  signal signal_state0_carry_i_2_n_0 : STD_LOGIC;
  signal signal_state0_carry_i_3_n_0 : STD_LOGIC;
  signal signal_state0_carry_i_4_n_0 : STD_LOGIC;
  signal signal_state0_carry_i_5_n_0 : STD_LOGIC;
  signal signal_state0_carry_i_6_n_0 : STD_LOGIC;
  signal signal_state0_carry_i_7_n_0 : STD_LOGIC;
  signal signal_state0_carry_n_0 : STD_LOGIC;
  signal signal_state0_carry_n_1 : STD_LOGIC;
  signal signal_state0_carry_n_2 : STD_LOGIC;
  signal signal_state0_carry_n_3 : STD_LOGIC;
  signal signal_state_i_1_n_0 : STD_LOGIC;
  signal signal_state_reg_n_0 : STD_LOGIC;
  signal timer_1s : STD_LOGIC_VECTOR ( 27 downto 0 );
  signal \timer_1s0_carry__0_n_0\ : STD_LOGIC;
  signal \timer_1s0_carry__0_n_1\ : STD_LOGIC;
  signal \timer_1s0_carry__0_n_2\ : STD_LOGIC;
  signal \timer_1s0_carry__0_n_3\ : STD_LOGIC;
  signal \timer_1s0_carry__1_n_0\ : STD_LOGIC;
  signal \timer_1s0_carry__1_n_1\ : STD_LOGIC;
  signal \timer_1s0_carry__1_n_2\ : STD_LOGIC;
  signal \timer_1s0_carry__1_n_3\ : STD_LOGIC;
  signal \timer_1s0_carry__2_n_0\ : STD_LOGIC;
  signal \timer_1s0_carry__2_n_1\ : STD_LOGIC;
  signal \timer_1s0_carry__2_n_2\ : STD_LOGIC;
  signal \timer_1s0_carry__2_n_3\ : STD_LOGIC;
  signal \timer_1s0_carry__3_n_0\ : STD_LOGIC;
  signal \timer_1s0_carry__3_n_1\ : STD_LOGIC;
  signal \timer_1s0_carry__3_n_2\ : STD_LOGIC;
  signal \timer_1s0_carry__3_n_3\ : STD_LOGIC;
  signal \timer_1s0_carry__4_n_0\ : STD_LOGIC;
  signal \timer_1s0_carry__4_n_1\ : STD_LOGIC;
  signal \timer_1s0_carry__4_n_2\ : STD_LOGIC;
  signal \timer_1s0_carry__4_n_3\ : STD_LOGIC;
  signal \timer_1s0_carry__5_n_2\ : STD_LOGIC;
  signal \timer_1s0_carry__5_n_3\ : STD_LOGIC;
  signal timer_1s0_carry_n_0 : STD_LOGIC;
  signal timer_1s0_carry_n_1 : STD_LOGIC;
  signal timer_1s0_carry_n_2 : STD_LOGIC;
  signal timer_1s0_carry_n_3 : STD_LOGIC;
  signal \timer_1s[27]_i_2_n_0\ : STD_LOGIC;
  signal \timer_1s[27]_i_3_n_0\ : STD_LOGIC;
  signal \timer_1s[27]_i_4_n_0\ : STD_LOGIC;
  signal \timer_1s[27]_i_5_n_0\ : STD_LOGIC;
  signal \timer_1s[27]_i_6_n_0\ : STD_LOGIC;
  signal \timer_1s[27]_i_7_n_0\ : STD_LOGIC;
  signal \timer_1s[27]_i_8_n_0\ : STD_LOGIC;
  signal \timer_1s_reg_n_0_[0]\ : STD_LOGIC;
  signal \timer_1s_reg_n_0_[10]\ : STD_LOGIC;
  signal \timer_1s_reg_n_0_[11]\ : STD_LOGIC;
  signal \timer_1s_reg_n_0_[12]\ : STD_LOGIC;
  signal \timer_1s_reg_n_0_[13]\ : STD_LOGIC;
  signal \timer_1s_reg_n_0_[14]\ : STD_LOGIC;
  signal \timer_1s_reg_n_0_[15]\ : STD_LOGIC;
  signal \timer_1s_reg_n_0_[16]\ : STD_LOGIC;
  signal \timer_1s_reg_n_0_[17]\ : STD_LOGIC;
  signal \timer_1s_reg_n_0_[18]\ : STD_LOGIC;
  signal \timer_1s_reg_n_0_[19]\ : STD_LOGIC;
  signal \timer_1s_reg_n_0_[1]\ : STD_LOGIC;
  signal \timer_1s_reg_n_0_[20]\ : STD_LOGIC;
  signal \timer_1s_reg_n_0_[21]\ : STD_LOGIC;
  signal \timer_1s_reg_n_0_[22]\ : STD_LOGIC;
  signal \timer_1s_reg_n_0_[23]\ : STD_LOGIC;
  signal \timer_1s_reg_n_0_[24]\ : STD_LOGIC;
  signal \timer_1s_reg_n_0_[25]\ : STD_LOGIC;
  signal \timer_1s_reg_n_0_[26]\ : STD_LOGIC;
  signal \timer_1s_reg_n_0_[27]\ : STD_LOGIC;
  signal \timer_1s_reg_n_0_[2]\ : STD_LOGIC;
  signal \timer_1s_reg_n_0_[3]\ : STD_LOGIC;
  signal \timer_1s_reg_n_0_[4]\ : STD_LOGIC;
  signal \timer_1s_reg_n_0_[5]\ : STD_LOGIC;
  signal \timer_1s_reg_n_0_[6]\ : STD_LOGIC;
  signal \timer_1s_reg_n_0_[7]\ : STD_LOGIC;
  signal \timer_1s_reg_n_0_[8]\ : STD_LOGIC;
  signal \timer_1s_reg_n_0_[9]\ : STD_LOGIC;
  signal \NLW_pulse_count0_carry__6_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_pulse_count0_carry__6_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_signal_state0__5_carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_signal_state0__5_carry__0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_signal_state0__5_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_signal_state0_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_signal_state0_carry__0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_signal_state0_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_timer_1s0_carry__5_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_timer_1s0_carry__5_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \pulse_count[0]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \pulse_count[10]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \pulse_count[11]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \pulse_count[12]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \pulse_count[13]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \pulse_count[14]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \pulse_count[15]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \pulse_count[16]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \pulse_count[17]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \pulse_count[18]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \pulse_count[19]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \pulse_count[1]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \pulse_count[20]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \pulse_count[21]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \pulse_count[22]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \pulse_count[23]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \pulse_count[24]_i_1\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \pulse_count[25]_i_1\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \pulse_count[26]_i_1\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \pulse_count[27]_i_1\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \pulse_count[28]_i_1\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \pulse_count[29]_i_1\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \pulse_count[2]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \pulse_count[30]_i_1\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \pulse_count[31]_i_2\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \pulse_count[3]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \pulse_count[4]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \pulse_count[5]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \pulse_count[6]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \pulse_count[7]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \pulse_count[8]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \pulse_count[9]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \timer_1s[0]_i_1\ : label is "soft_lutpair33";
  attribute SOFT_HLUTNM of \timer_1s[10]_i_1\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \timer_1s[11]_i_1\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \timer_1s[12]_i_1\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \timer_1s[13]_i_1\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \timer_1s[14]_i_1\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \timer_1s[15]_i_1\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \timer_1s[16]_i_1\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \timer_1s[17]_i_1\ : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \timer_1s[18]_i_1\ : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \timer_1s[19]_i_1\ : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \timer_1s[1]_i_1\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \timer_1s[20]_i_1\ : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \timer_1s[21]_i_1\ : label is "soft_lutpair30";
  attribute SOFT_HLUTNM of \timer_1s[22]_i_1\ : label is "soft_lutpair30";
  attribute SOFT_HLUTNM of \timer_1s[23]_i_1\ : label is "soft_lutpair31";
  attribute SOFT_HLUTNM of \timer_1s[24]_i_1\ : label is "soft_lutpair31";
  attribute SOFT_HLUTNM of \timer_1s[25]_i_1\ : label is "soft_lutpair32";
  attribute SOFT_HLUTNM of \timer_1s[26]_i_1\ : label is "soft_lutpair32";
  attribute SOFT_HLUTNM of \timer_1s[27]_i_6\ : label is "soft_lutpair33";
  attribute SOFT_HLUTNM of \timer_1s[2]_i_1\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \timer_1s[3]_i_1\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \timer_1s[4]_i_1\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \timer_1s[5]_i_1\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \timer_1s[6]_i_1\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \timer_1s[7]_i_1\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \timer_1s[8]_i_1\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \timer_1s[9]_i_1\ : label is "soft_lutpair24";
begin
  s00_axi_aresetn_0 <= \^s00_axi_aresetn_0\;
\axi_rdata[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => PERIOD_OUT(0),
      I1 => \axi_rdata_reg[11]\(0),
      I2 => axi_araddr(0),
      I3 => MAV_OUT(0),
      I4 => axi_araddr(1),
      I5 => \axi_rdata_reg[31]\(0),
      O => D(0)
    );
\axi_rdata[10]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => PERIOD_OUT(10),
      I1 => \axi_rdata_reg[11]\(10),
      I2 => axi_araddr(0),
      I3 => MAV_OUT(10),
      I4 => axi_araddr(1),
      I5 => \axi_rdata_reg[31]\(10),
      O => D(10)
    );
\axi_rdata[11]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => PERIOD_OUT(11),
      I1 => \axi_rdata_reg[11]\(11),
      I2 => axi_araddr(0),
      I3 => MAV_OUT(11),
      I4 => axi_araddr(1),
      I5 => \axi_rdata_reg[31]\(11),
      O => D(11)
    );
\axi_rdata[12]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8830"
    )
        port map (
      I0 => PERIOD_OUT(12),
      I1 => axi_araddr(0),
      I2 => \axi_rdata_reg[31]\(12),
      I3 => axi_araddr(1),
      O => D(12)
    );
\axi_rdata[13]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8830"
    )
        port map (
      I0 => PERIOD_OUT(13),
      I1 => axi_araddr(0),
      I2 => \axi_rdata_reg[31]\(13),
      I3 => axi_araddr(1),
      O => D(13)
    );
\axi_rdata[14]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8830"
    )
        port map (
      I0 => PERIOD_OUT(14),
      I1 => axi_araddr(0),
      I2 => \axi_rdata_reg[31]\(14),
      I3 => axi_araddr(1),
      O => D(14)
    );
\axi_rdata[15]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8830"
    )
        port map (
      I0 => PERIOD_OUT(15),
      I1 => axi_araddr(0),
      I2 => \axi_rdata_reg[31]\(15),
      I3 => axi_araddr(1),
      O => D(15)
    );
\axi_rdata[16]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8830"
    )
        port map (
      I0 => PERIOD_OUT(16),
      I1 => axi_araddr(0),
      I2 => \axi_rdata_reg[31]\(16),
      I3 => axi_araddr(1),
      O => D(16)
    );
\axi_rdata[17]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8830"
    )
        port map (
      I0 => PERIOD_OUT(17),
      I1 => axi_araddr(0),
      I2 => \axi_rdata_reg[31]\(17),
      I3 => axi_araddr(1),
      O => D(17)
    );
\axi_rdata[18]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8830"
    )
        port map (
      I0 => PERIOD_OUT(18),
      I1 => axi_araddr(0),
      I2 => \axi_rdata_reg[31]\(18),
      I3 => axi_araddr(1),
      O => D(18)
    );
\axi_rdata[19]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8830"
    )
        port map (
      I0 => PERIOD_OUT(19),
      I1 => axi_araddr(0),
      I2 => \axi_rdata_reg[31]\(19),
      I3 => axi_araddr(1),
      O => D(19)
    );
\axi_rdata[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => PERIOD_OUT(1),
      I1 => \axi_rdata_reg[11]\(1),
      I2 => axi_araddr(0),
      I3 => MAV_OUT(1),
      I4 => axi_araddr(1),
      I5 => \axi_rdata_reg[31]\(1),
      O => D(1)
    );
\axi_rdata[20]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8830"
    )
        port map (
      I0 => PERIOD_OUT(20),
      I1 => axi_araddr(0),
      I2 => \axi_rdata_reg[31]\(20),
      I3 => axi_araddr(1),
      O => D(20)
    );
\axi_rdata[21]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8830"
    )
        port map (
      I0 => PERIOD_OUT(21),
      I1 => axi_araddr(0),
      I2 => \axi_rdata_reg[31]\(21),
      I3 => axi_araddr(1),
      O => D(21)
    );
\axi_rdata[22]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8830"
    )
        port map (
      I0 => PERIOD_OUT(22),
      I1 => axi_araddr(0),
      I2 => \axi_rdata_reg[31]\(22),
      I3 => axi_araddr(1),
      O => D(22)
    );
\axi_rdata[23]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8830"
    )
        port map (
      I0 => PERIOD_OUT(23),
      I1 => axi_araddr(0),
      I2 => \axi_rdata_reg[31]\(23),
      I3 => axi_araddr(1),
      O => D(23)
    );
\axi_rdata[24]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8830"
    )
        port map (
      I0 => PERIOD_OUT(24),
      I1 => axi_araddr(0),
      I2 => \axi_rdata_reg[31]\(24),
      I3 => axi_araddr(1),
      O => D(24)
    );
\axi_rdata[25]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8830"
    )
        port map (
      I0 => PERIOD_OUT(25),
      I1 => axi_araddr(0),
      I2 => \axi_rdata_reg[31]\(25),
      I3 => axi_araddr(1),
      O => D(25)
    );
\axi_rdata[26]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8830"
    )
        port map (
      I0 => PERIOD_OUT(26),
      I1 => axi_araddr(0),
      I2 => \axi_rdata_reg[31]\(26),
      I3 => axi_araddr(1),
      O => D(26)
    );
\axi_rdata[27]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8830"
    )
        port map (
      I0 => PERIOD_OUT(27),
      I1 => axi_araddr(0),
      I2 => \axi_rdata_reg[31]\(27),
      I3 => axi_araddr(1),
      O => D(27)
    );
\axi_rdata[28]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8830"
    )
        port map (
      I0 => PERIOD_OUT(28),
      I1 => axi_araddr(0),
      I2 => \axi_rdata_reg[31]\(28),
      I3 => axi_araddr(1),
      O => D(28)
    );
\axi_rdata[29]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8830"
    )
        port map (
      I0 => PERIOD_OUT(29),
      I1 => axi_araddr(0),
      I2 => \axi_rdata_reg[31]\(29),
      I3 => axi_araddr(1),
      O => D(29)
    );
\axi_rdata[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => PERIOD_OUT(2),
      I1 => \axi_rdata_reg[11]\(2),
      I2 => axi_araddr(0),
      I3 => MAV_OUT(2),
      I4 => axi_araddr(1),
      I5 => \axi_rdata_reg[31]\(2),
      O => D(2)
    );
\axi_rdata[30]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8830"
    )
        port map (
      I0 => PERIOD_OUT(30),
      I1 => axi_araddr(0),
      I2 => \axi_rdata_reg[31]\(30),
      I3 => axi_araddr(1),
      O => D(30)
    );
\axi_rdata[31]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8830"
    )
        port map (
      I0 => PERIOD_OUT(31),
      I1 => axi_araddr(0),
      I2 => \axi_rdata_reg[31]\(31),
      I3 => axi_araddr(1),
      O => D(31)
    );
\axi_rdata[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => PERIOD_OUT(3),
      I1 => \axi_rdata_reg[11]\(3),
      I2 => axi_araddr(0),
      I3 => MAV_OUT(3),
      I4 => axi_araddr(1),
      I5 => \axi_rdata_reg[31]\(3),
      O => D(3)
    );
\axi_rdata[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => PERIOD_OUT(4),
      I1 => \axi_rdata_reg[11]\(4),
      I2 => axi_araddr(0),
      I3 => MAV_OUT(4),
      I4 => axi_araddr(1),
      I5 => \axi_rdata_reg[31]\(4),
      O => D(4)
    );
\axi_rdata[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => PERIOD_OUT(5),
      I1 => \axi_rdata_reg[11]\(5),
      I2 => axi_araddr(0),
      I3 => MAV_OUT(5),
      I4 => axi_araddr(1),
      I5 => \axi_rdata_reg[31]\(5),
      O => D(5)
    );
\axi_rdata[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => PERIOD_OUT(6),
      I1 => \axi_rdata_reg[11]\(6),
      I2 => axi_araddr(0),
      I3 => MAV_OUT(6),
      I4 => axi_araddr(1),
      I5 => \axi_rdata_reg[31]\(6),
      O => D(6)
    );
\axi_rdata[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => PERIOD_OUT(7),
      I1 => \axi_rdata_reg[11]\(7),
      I2 => axi_araddr(0),
      I3 => MAV_OUT(7),
      I4 => axi_araddr(1),
      I5 => \axi_rdata_reg[31]\(7),
      O => D(7)
    );
\axi_rdata[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => PERIOD_OUT(8),
      I1 => \axi_rdata_reg[11]\(8),
      I2 => axi_araddr(0),
      I3 => MAV_OUT(8),
      I4 => axi_araddr(1),
      I5 => \axi_rdata_reg[31]\(8),
      O => D(8)
    );
\axi_rdata[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => PERIOD_OUT(9),
      I1 => \axi_rdata_reg[11]\(9),
      I2 => axi_araddr(0),
      I3 => MAV_OUT(9),
      I4 => axi_araddr(1),
      I5 => \axi_rdata_reg[31]\(9),
      O => D(9)
    );
clk_reg_i_2: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => s00_axi_aresetn,
      O => \^s00_axi_aresetn_0\
    );
\current_freq[31]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      O => current_freq
    );
\current_freq_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => current_freq,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count_reg_n_0_[0]\,
      Q => PERIOD_OUT(0)
    );
\current_freq_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => current_freq,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count_reg_n_0_[10]\,
      Q => PERIOD_OUT(10)
    );
\current_freq_reg[11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => current_freq,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count_reg_n_0_[11]\,
      Q => PERIOD_OUT(11)
    );
\current_freq_reg[12]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => current_freq,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count_reg_n_0_[12]\,
      Q => PERIOD_OUT(12)
    );
\current_freq_reg[13]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => current_freq,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count_reg_n_0_[13]\,
      Q => PERIOD_OUT(13)
    );
\current_freq_reg[14]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => current_freq,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count_reg_n_0_[14]\,
      Q => PERIOD_OUT(14)
    );
\current_freq_reg[15]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => current_freq,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count_reg_n_0_[15]\,
      Q => PERIOD_OUT(15)
    );
\current_freq_reg[16]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => current_freq,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count_reg_n_0_[16]\,
      Q => PERIOD_OUT(16)
    );
\current_freq_reg[17]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => current_freq,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count_reg_n_0_[17]\,
      Q => PERIOD_OUT(17)
    );
\current_freq_reg[18]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => current_freq,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count_reg_n_0_[18]\,
      Q => PERIOD_OUT(18)
    );
\current_freq_reg[19]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => current_freq,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count_reg_n_0_[19]\,
      Q => PERIOD_OUT(19)
    );
\current_freq_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => current_freq,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count_reg_n_0_[1]\,
      Q => PERIOD_OUT(1)
    );
\current_freq_reg[20]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => current_freq,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count_reg_n_0_[20]\,
      Q => PERIOD_OUT(20)
    );
\current_freq_reg[21]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => current_freq,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count_reg_n_0_[21]\,
      Q => PERIOD_OUT(21)
    );
\current_freq_reg[22]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => current_freq,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count_reg_n_0_[22]\,
      Q => PERIOD_OUT(22)
    );
\current_freq_reg[23]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => current_freq,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count_reg_n_0_[23]\,
      Q => PERIOD_OUT(23)
    );
\current_freq_reg[24]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => current_freq,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count_reg_n_0_[24]\,
      Q => PERIOD_OUT(24)
    );
\current_freq_reg[25]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => current_freq,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count_reg_n_0_[25]\,
      Q => PERIOD_OUT(25)
    );
\current_freq_reg[26]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => current_freq,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count_reg_n_0_[26]\,
      Q => PERIOD_OUT(26)
    );
\current_freq_reg[27]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => current_freq,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count_reg_n_0_[27]\,
      Q => PERIOD_OUT(27)
    );
\current_freq_reg[28]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => current_freq,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count_reg_n_0_[28]\,
      Q => PERIOD_OUT(28)
    );
\current_freq_reg[29]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => current_freq,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count_reg_n_0_[29]\,
      Q => PERIOD_OUT(29)
    );
\current_freq_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => current_freq,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count_reg_n_0_[2]\,
      Q => PERIOD_OUT(2)
    );
\current_freq_reg[30]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => current_freq,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count_reg_n_0_[30]\,
      Q => PERIOD_OUT(30)
    );
\current_freq_reg[31]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => current_freq,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count_reg_n_0_[31]\,
      Q => PERIOD_OUT(31)
    );
\current_freq_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => current_freq,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count_reg_n_0_[3]\,
      Q => PERIOD_OUT(3)
    );
\current_freq_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => current_freq,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count_reg_n_0_[4]\,
      Q => PERIOD_OUT(4)
    );
\current_freq_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => current_freq,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count_reg_n_0_[5]\,
      Q => PERIOD_OUT(5)
    );
\current_freq_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => current_freq,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count_reg_n_0_[6]\,
      Q => PERIOD_OUT(6)
    );
\current_freq_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => current_freq,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count_reg_n_0_[7]\,
      Q => PERIOD_OUT(7)
    );
\current_freq_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => current_freq,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count_reg_n_0_[8]\,
      Q => PERIOD_OUT(8)
    );
\current_freq_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => current_freq,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count_reg_n_0_[9]\,
      Q => PERIOD_OUT(9)
    );
pulse_count0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => pulse_count0_carry_n_0,
      CO(2) => pulse_count0_carry_n_1,
      CO(1) => pulse_count0_carry_n_2,
      CO(0) => pulse_count0_carry_n_3,
      CYINIT => \pulse_count_reg_n_0_[0]\,
      DI(3 downto 0) => B"0000",
      O(3) => pulse_count0_carry_n_4,
      O(2) => pulse_count0_carry_n_5,
      O(1) => pulse_count0_carry_n_6,
      O(0) => pulse_count0_carry_n_7,
      S(3) => \pulse_count_reg_n_0_[4]\,
      S(2) => \pulse_count_reg_n_0_[3]\,
      S(1) => \pulse_count_reg_n_0_[2]\,
      S(0) => \pulse_count_reg_n_0_[1]\
    );
\pulse_count0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => pulse_count0_carry_n_0,
      CO(3) => \pulse_count0_carry__0_n_0\,
      CO(2) => \pulse_count0_carry__0_n_1\,
      CO(1) => \pulse_count0_carry__0_n_2\,
      CO(0) => \pulse_count0_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \pulse_count0_carry__0_n_4\,
      O(2) => \pulse_count0_carry__0_n_5\,
      O(1) => \pulse_count0_carry__0_n_6\,
      O(0) => \pulse_count0_carry__0_n_7\,
      S(3) => \pulse_count_reg_n_0_[8]\,
      S(2) => \pulse_count_reg_n_0_[7]\,
      S(1) => \pulse_count_reg_n_0_[6]\,
      S(0) => \pulse_count_reg_n_0_[5]\
    );
\pulse_count0_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \pulse_count0_carry__0_n_0\,
      CO(3) => \pulse_count0_carry__1_n_0\,
      CO(2) => \pulse_count0_carry__1_n_1\,
      CO(1) => \pulse_count0_carry__1_n_2\,
      CO(0) => \pulse_count0_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \pulse_count0_carry__1_n_4\,
      O(2) => \pulse_count0_carry__1_n_5\,
      O(1) => \pulse_count0_carry__1_n_6\,
      O(0) => \pulse_count0_carry__1_n_7\,
      S(3) => \pulse_count_reg_n_0_[12]\,
      S(2) => \pulse_count_reg_n_0_[11]\,
      S(1) => \pulse_count_reg_n_0_[10]\,
      S(0) => \pulse_count_reg_n_0_[9]\
    );
\pulse_count0_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \pulse_count0_carry__1_n_0\,
      CO(3) => \pulse_count0_carry__2_n_0\,
      CO(2) => \pulse_count0_carry__2_n_1\,
      CO(1) => \pulse_count0_carry__2_n_2\,
      CO(0) => \pulse_count0_carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \pulse_count0_carry__2_n_4\,
      O(2) => \pulse_count0_carry__2_n_5\,
      O(1) => \pulse_count0_carry__2_n_6\,
      O(0) => \pulse_count0_carry__2_n_7\,
      S(3) => \pulse_count_reg_n_0_[16]\,
      S(2) => \pulse_count_reg_n_0_[15]\,
      S(1) => \pulse_count_reg_n_0_[14]\,
      S(0) => \pulse_count_reg_n_0_[13]\
    );
\pulse_count0_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \pulse_count0_carry__2_n_0\,
      CO(3) => \pulse_count0_carry__3_n_0\,
      CO(2) => \pulse_count0_carry__3_n_1\,
      CO(1) => \pulse_count0_carry__3_n_2\,
      CO(0) => \pulse_count0_carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \pulse_count0_carry__3_n_4\,
      O(2) => \pulse_count0_carry__3_n_5\,
      O(1) => \pulse_count0_carry__3_n_6\,
      O(0) => \pulse_count0_carry__3_n_7\,
      S(3) => \pulse_count_reg_n_0_[20]\,
      S(2) => \pulse_count_reg_n_0_[19]\,
      S(1) => \pulse_count_reg_n_0_[18]\,
      S(0) => \pulse_count_reg_n_0_[17]\
    );
\pulse_count0_carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \pulse_count0_carry__3_n_0\,
      CO(3) => \pulse_count0_carry__4_n_0\,
      CO(2) => \pulse_count0_carry__4_n_1\,
      CO(1) => \pulse_count0_carry__4_n_2\,
      CO(0) => \pulse_count0_carry__4_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \pulse_count0_carry__4_n_4\,
      O(2) => \pulse_count0_carry__4_n_5\,
      O(1) => \pulse_count0_carry__4_n_6\,
      O(0) => \pulse_count0_carry__4_n_7\,
      S(3) => \pulse_count_reg_n_0_[24]\,
      S(2) => \pulse_count_reg_n_0_[23]\,
      S(1) => \pulse_count_reg_n_0_[22]\,
      S(0) => \pulse_count_reg_n_0_[21]\
    );
\pulse_count0_carry__5\: unisim.vcomponents.CARRY4
     port map (
      CI => \pulse_count0_carry__4_n_0\,
      CO(3) => \pulse_count0_carry__5_n_0\,
      CO(2) => \pulse_count0_carry__5_n_1\,
      CO(1) => \pulse_count0_carry__5_n_2\,
      CO(0) => \pulse_count0_carry__5_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \pulse_count0_carry__5_n_4\,
      O(2) => \pulse_count0_carry__5_n_5\,
      O(1) => \pulse_count0_carry__5_n_6\,
      O(0) => \pulse_count0_carry__5_n_7\,
      S(3) => \pulse_count_reg_n_0_[28]\,
      S(2) => \pulse_count_reg_n_0_[27]\,
      S(1) => \pulse_count_reg_n_0_[26]\,
      S(0) => \pulse_count_reg_n_0_[25]\
    );
\pulse_count0_carry__6\: unisim.vcomponents.CARRY4
     port map (
      CI => \pulse_count0_carry__5_n_0\,
      CO(3 downto 2) => \NLW_pulse_count0_carry__6_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \pulse_count0_carry__6_n_2\,
      CO(0) => \pulse_count0_carry__6_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \NLW_pulse_count0_carry__6_O_UNCONNECTED\(3),
      O(2) => \pulse_count0_carry__6_n_5\,
      O(1) => \pulse_count0_carry__6_n_6\,
      O(0) => \pulse_count0_carry__6_n_7\,
      S(3) => '0',
      S(2) => \pulse_count_reg_n_0_[31]\,
      S(1) => \pulse_count_reg_n_0_[30]\,
      S(0) => \pulse_count_reg_n_0_[29]\
    );
\pulse_count[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00FE"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => \pulse_count_reg_n_0_[0]\,
      O => \pulse_count[0]_i_1_n_0\
    );
\pulse_count[10]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => \pulse_count0_carry__1_n_6\,
      O => \pulse_count[10]_i_1_n_0\
    );
\pulse_count[11]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => \pulse_count0_carry__1_n_5\,
      O => \pulse_count[11]_i_1_n_0\
    );
\pulse_count[12]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => \pulse_count0_carry__1_n_4\,
      O => \pulse_count[12]_i_1_n_0\
    );
\pulse_count[13]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => \pulse_count0_carry__2_n_7\,
      O => \pulse_count[13]_i_1_n_0\
    );
\pulse_count[14]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => \pulse_count0_carry__2_n_6\,
      O => \pulse_count[14]_i_1_n_0\
    );
\pulse_count[15]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => \pulse_count0_carry__2_n_5\,
      O => \pulse_count[15]_i_1_n_0\
    );
\pulse_count[16]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => \pulse_count0_carry__2_n_4\,
      O => \pulse_count[16]_i_1_n_0\
    );
\pulse_count[17]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => \pulse_count0_carry__3_n_7\,
      O => \pulse_count[17]_i_1_n_0\
    );
\pulse_count[18]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => \pulse_count0_carry__3_n_6\,
      O => \pulse_count[18]_i_1_n_0\
    );
\pulse_count[19]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => \pulse_count0_carry__3_n_5\,
      O => \pulse_count[19]_i_1_n_0\
    );
\pulse_count[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => pulse_count0_carry_n_7,
      O => \pulse_count[1]_i_1_n_0\
    );
\pulse_count[20]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => \pulse_count0_carry__3_n_4\,
      O => \pulse_count[20]_i_1_n_0\
    );
\pulse_count[21]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => \pulse_count0_carry__4_n_7\,
      O => \pulse_count[21]_i_1_n_0\
    );
\pulse_count[22]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => \pulse_count0_carry__4_n_6\,
      O => \pulse_count[22]_i_1_n_0\
    );
\pulse_count[23]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => \pulse_count0_carry__4_n_5\,
      O => \pulse_count[23]_i_1_n_0\
    );
\pulse_count[24]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => \pulse_count0_carry__4_n_4\,
      O => \pulse_count[24]_i_1_n_0\
    );
\pulse_count[25]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => \pulse_count0_carry__5_n_7\,
      O => \pulse_count[25]_i_1_n_0\
    );
\pulse_count[26]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => \pulse_count0_carry__5_n_6\,
      O => \pulse_count[26]_i_1_n_0\
    );
\pulse_count[27]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => \pulse_count0_carry__5_n_5\,
      O => \pulse_count[27]_i_1_n_0\
    );
\pulse_count[28]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => \pulse_count0_carry__5_n_4\,
      O => \pulse_count[28]_i_1_n_0\
    );
\pulse_count[29]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => \pulse_count0_carry__6_n_7\,
      O => \pulse_count[29]_i_1_n_0\
    );
\pulse_count[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => pulse_count0_carry_n_6,
      O => \pulse_count[2]_i_1_n_0\
    );
\pulse_count[30]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => \pulse_count0_carry__6_n_6\,
      O => \pulse_count[30]_i_1_n_0\
    );
\pulse_count[31]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"4444444F"
    )
        port map (
      I0 => signal_state_reg_n_0,
      I1 => \signal_state0_carry__0_n_2\,
      I2 => \timer_1s[27]_i_2_n_0\,
      I3 => \timer_1s[27]_i_3_n_0\,
      I4 => \timer_1s[27]_i_4_n_0\,
      O => pulse_count
    );
\pulse_count[31]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => \pulse_count0_carry__6_n_5\,
      O => \pulse_count[31]_i_2_n_0\
    );
\pulse_count[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => pulse_count0_carry_n_5,
      O => \pulse_count[3]_i_1_n_0\
    );
\pulse_count[4]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => pulse_count0_carry_n_4,
      O => \pulse_count[4]_i_1_n_0\
    );
\pulse_count[5]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => \pulse_count0_carry__0_n_7\,
      O => \pulse_count[5]_i_1_n_0\
    );
\pulse_count[6]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => \pulse_count0_carry__0_n_6\,
      O => \pulse_count[6]_i_1_n_0\
    );
\pulse_count[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => \pulse_count0_carry__0_n_5\,
      O => \pulse_count[7]_i_1_n_0\
    );
\pulse_count[8]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => \pulse_count0_carry__0_n_4\,
      O => \pulse_count[8]_i_1_n_0\
    );
\pulse_count[9]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => \pulse_count0_carry__1_n_7\,
      O => \pulse_count[9]_i_1_n_0\
    );
\pulse_count_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => pulse_count,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count[0]_i_1_n_0\,
      Q => \pulse_count_reg_n_0_[0]\
    );
\pulse_count_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => pulse_count,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count[10]_i_1_n_0\,
      Q => \pulse_count_reg_n_0_[10]\
    );
\pulse_count_reg[11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => pulse_count,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count[11]_i_1_n_0\,
      Q => \pulse_count_reg_n_0_[11]\
    );
\pulse_count_reg[12]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => pulse_count,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count[12]_i_1_n_0\,
      Q => \pulse_count_reg_n_0_[12]\
    );
\pulse_count_reg[13]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => pulse_count,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count[13]_i_1_n_0\,
      Q => \pulse_count_reg_n_0_[13]\
    );
\pulse_count_reg[14]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => pulse_count,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count[14]_i_1_n_0\,
      Q => \pulse_count_reg_n_0_[14]\
    );
\pulse_count_reg[15]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => pulse_count,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count[15]_i_1_n_0\,
      Q => \pulse_count_reg_n_0_[15]\
    );
\pulse_count_reg[16]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => pulse_count,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count[16]_i_1_n_0\,
      Q => \pulse_count_reg_n_0_[16]\
    );
\pulse_count_reg[17]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => pulse_count,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count[17]_i_1_n_0\,
      Q => \pulse_count_reg_n_0_[17]\
    );
\pulse_count_reg[18]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => pulse_count,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count[18]_i_1_n_0\,
      Q => \pulse_count_reg_n_0_[18]\
    );
\pulse_count_reg[19]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => pulse_count,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count[19]_i_1_n_0\,
      Q => \pulse_count_reg_n_0_[19]\
    );
\pulse_count_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => pulse_count,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count[1]_i_1_n_0\,
      Q => \pulse_count_reg_n_0_[1]\
    );
\pulse_count_reg[20]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => pulse_count,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count[20]_i_1_n_0\,
      Q => \pulse_count_reg_n_0_[20]\
    );
\pulse_count_reg[21]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => pulse_count,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count[21]_i_1_n_0\,
      Q => \pulse_count_reg_n_0_[21]\
    );
\pulse_count_reg[22]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => pulse_count,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count[22]_i_1_n_0\,
      Q => \pulse_count_reg_n_0_[22]\
    );
\pulse_count_reg[23]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => pulse_count,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count[23]_i_1_n_0\,
      Q => \pulse_count_reg_n_0_[23]\
    );
\pulse_count_reg[24]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => pulse_count,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count[24]_i_1_n_0\,
      Q => \pulse_count_reg_n_0_[24]\
    );
\pulse_count_reg[25]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => pulse_count,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count[25]_i_1_n_0\,
      Q => \pulse_count_reg_n_0_[25]\
    );
\pulse_count_reg[26]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => pulse_count,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count[26]_i_1_n_0\,
      Q => \pulse_count_reg_n_0_[26]\
    );
\pulse_count_reg[27]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => pulse_count,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count[27]_i_1_n_0\,
      Q => \pulse_count_reg_n_0_[27]\
    );
\pulse_count_reg[28]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => pulse_count,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count[28]_i_1_n_0\,
      Q => \pulse_count_reg_n_0_[28]\
    );
\pulse_count_reg[29]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => pulse_count,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count[29]_i_1_n_0\,
      Q => \pulse_count_reg_n_0_[29]\
    );
\pulse_count_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => pulse_count,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count[2]_i_1_n_0\,
      Q => \pulse_count_reg_n_0_[2]\
    );
\pulse_count_reg[30]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => pulse_count,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count[30]_i_1_n_0\,
      Q => \pulse_count_reg_n_0_[30]\
    );
\pulse_count_reg[31]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => pulse_count,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count[31]_i_2_n_0\,
      Q => \pulse_count_reg_n_0_[31]\
    );
\pulse_count_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => pulse_count,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count[3]_i_1_n_0\,
      Q => \pulse_count_reg_n_0_[3]\
    );
\pulse_count_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => pulse_count,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count[4]_i_1_n_0\,
      Q => \pulse_count_reg_n_0_[4]\
    );
\pulse_count_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => pulse_count,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count[5]_i_1_n_0\,
      Q => \pulse_count_reg_n_0_[5]\
    );
\pulse_count_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => pulse_count,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count[6]_i_1_n_0\,
      Q => \pulse_count_reg_n_0_[6]\
    );
\pulse_count_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => pulse_count,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count[7]_i_1_n_0\,
      Q => \pulse_count_reg_n_0_[7]\
    );
\pulse_count_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => pulse_count,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count[8]_i_1_n_0\,
      Q => \pulse_count_reg_n_0_[8]\
    );
\pulse_count_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => pulse_count,
      CLR => \^s00_axi_aresetn_0\,
      D => \pulse_count[9]_i_1_n_0\,
      Q => \pulse_count_reg_n_0_[9]\
    );
\signal_state0__5_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \signal_state0__5_carry_n_0\,
      CO(2) => \signal_state0__5_carry_n_1\,
      CO(1) => \signal_state0__5_carry_n_2\,
      CO(0) => \signal_state0__5_carry_n_3\,
      CYINIT => '0',
      DI(3) => \signal_state0__5_carry_i_1_n_0\,
      DI(2) => \signal_state0__5_carry_i_2_n_0\,
      DI(1) => \signal_state0__5_carry_i_3_n_0\,
      DI(0) => \signal_state0__5_carry_i_4_n_0\,
      O(3 downto 0) => \NLW_signal_state0__5_carry_O_UNCONNECTED\(3 downto 0),
      S(3) => \signal_state0__5_carry_i_5_n_0\,
      S(2) => \signal_state0__5_carry_i_6_n_0\,
      S(1) => \signal_state0__5_carry_i_7_n_0\,
      S(0) => \signal_state0__5_carry_i_8_n_0\
    );
\signal_state0__5_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \signal_state0__5_carry_n_0\,
      CO(3 downto 1) => \NLW_signal_state0__5_carry__0_CO_UNCONNECTED\(3 downto 1),
      CO(0) => \signal_state0__5_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 1) => B"000",
      DI(0) => \signal_state0__5_carry__0_i_1_n_0\,
      O(3 downto 0) => \NLW_signal_state0__5_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3 downto 1) => B"000",
      S(0) => \signal_state0__5_carry__0_i_2_n_0\
    );
\signal_state0__5_carry__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => Q(10),
      I1 => Q(11),
      O => \signal_state0__5_carry__0_i_1_n_0\
    );
\signal_state0__5_carry__0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => Q(10),
      I1 => Q(11),
      O => \signal_state0__5_carry__0_i_2_n_0\
    );
\signal_state0__5_carry_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => Q(8),
      I1 => Q(9),
      O => \signal_state0__5_carry_i_1_n_0\
    );
\signal_state0__5_carry_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => Q(6),
      I1 => Q(7),
      O => \signal_state0__5_carry_i_2_n_0\
    );
\signal_state0__5_carry_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => Q(5),
      O => \signal_state0__5_carry_i_3_n_0\
    );
\signal_state0__5_carry_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => Q(2),
      I1 => Q(3),
      O => \signal_state0__5_carry_i_4_n_0\
    );
\signal_state0__5_carry_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(8),
      I1 => Q(9),
      O => \signal_state0__5_carry_i_5_n_0\
    );
\signal_state0__5_carry_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => Q(6),
      I1 => Q(7),
      O => \signal_state0__5_carry_i_6_n_0\
    );
\signal_state0__5_carry_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => Q(5),
      I1 => Q(4),
      O => \signal_state0__5_carry_i_7_n_0\
    );
\signal_state0__5_carry_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(2),
      I1 => Q(3),
      O => \signal_state0__5_carry_i_8_n_0\
    );
signal_state0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => signal_state0_carry_n_0,
      CO(2) => signal_state0_carry_n_1,
      CO(1) => signal_state0_carry_n_2,
      CO(0) => signal_state0_carry_n_3,
      CYINIT => '0',
      DI(3) => signal_state0_carry_i_1_n_0,
      DI(2) => Q(5),
      DI(1) => signal_state0_carry_i_2_n_0,
      DI(0) => signal_state0_carry_i_3_n_0,
      O(3 downto 0) => NLW_signal_state0_carry_O_UNCONNECTED(3 downto 0),
      S(3) => signal_state0_carry_i_4_n_0,
      S(2) => signal_state0_carry_i_5_n_0,
      S(1) => signal_state0_carry_i_6_n_0,
      S(0) => signal_state0_carry_i_7_n_0
    );
\signal_state0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => signal_state0_carry_n_0,
      CO(3 downto 2) => \NLW_signal_state0_carry__0_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \signal_state0_carry__0_n_2\,
      CO(0) => \signal_state0_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1) => \signal_state0_carry__0_i_1_n_0\,
      DI(0) => \signal_state0_carry__0_i_2_n_0\,
      O(3 downto 0) => \NLW_signal_state0_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3 downto 2) => B"00",
      S(1) => \signal_state0_carry__0_i_3_n_0\,
      S(0) => \signal_state0_carry__0_i_4_n_0\
    );
\signal_state0_carry__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(10),
      I1 => Q(11),
      O => \signal_state0_carry__0_i_1_n_0\
    );
\signal_state0_carry__0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => Q(8),
      I1 => Q(9),
      O => \signal_state0_carry__0_i_2_n_0\
    );
\signal_state0_carry__0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => Q(11),
      I1 => Q(10),
      O => \signal_state0_carry__0_i_3_n_0\
    );
\signal_state0_carry__0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => Q(8),
      I1 => Q(9),
      O => \signal_state0_carry__0_i_4_n_0\
    );
signal_state0_carry_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(6),
      I1 => Q(7),
      O => signal_state0_carry_i_1_n_0
    );
signal_state0_carry_i_2: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(2),
      I1 => Q(3),
      O => signal_state0_carry_i_2_n_0
    );
signal_state0_carry_i_3: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => Q(0),
      I1 => Q(1),
      O => signal_state0_carry_i_3_n_0
    );
signal_state0_carry_i_4: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => Q(7),
      I1 => Q(6),
      O => signal_state0_carry_i_4_n_0
    );
signal_state0_carry_i_5: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => Q(4),
      I1 => Q(5),
      O => signal_state0_carry_i_5_n_0
    );
signal_state0_carry_i_6: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => Q(3),
      I1 => Q(2),
      O => signal_state0_carry_i_6_n_0
    );
signal_state0_carry_i_7: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => Q(0),
      I1 => Q(1),
      O => signal_state0_carry_i_7_n_0
    );
signal_state_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"74"
    )
        port map (
      I0 => \signal_state0__5_carry__0_n_3\,
      I1 => signal_state_reg_n_0,
      I2 => \signal_state0_carry__0_n_2\,
      O => signal_state_i_1_n_0
    );
signal_state_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \^s00_axi_aresetn_0\,
      D => signal_state_i_1_n_0,
      Q => signal_state_reg_n_0
    );
timer_1s0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => timer_1s0_carry_n_0,
      CO(2) => timer_1s0_carry_n_1,
      CO(1) => timer_1s0_carry_n_2,
      CO(0) => timer_1s0_carry_n_3,
      CYINIT => \timer_1s_reg_n_0_[0]\,
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => data0(4 downto 1),
      S(3) => \timer_1s_reg_n_0_[4]\,
      S(2) => \timer_1s_reg_n_0_[3]\,
      S(1) => \timer_1s_reg_n_0_[2]\,
      S(0) => \timer_1s_reg_n_0_[1]\
    );
\timer_1s0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => timer_1s0_carry_n_0,
      CO(3) => \timer_1s0_carry__0_n_0\,
      CO(2) => \timer_1s0_carry__0_n_1\,
      CO(1) => \timer_1s0_carry__0_n_2\,
      CO(0) => \timer_1s0_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => data0(8 downto 5),
      S(3) => \timer_1s_reg_n_0_[8]\,
      S(2) => \timer_1s_reg_n_0_[7]\,
      S(1) => \timer_1s_reg_n_0_[6]\,
      S(0) => \timer_1s_reg_n_0_[5]\
    );
\timer_1s0_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \timer_1s0_carry__0_n_0\,
      CO(3) => \timer_1s0_carry__1_n_0\,
      CO(2) => \timer_1s0_carry__1_n_1\,
      CO(1) => \timer_1s0_carry__1_n_2\,
      CO(0) => \timer_1s0_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => data0(12 downto 9),
      S(3) => \timer_1s_reg_n_0_[12]\,
      S(2) => \timer_1s_reg_n_0_[11]\,
      S(1) => \timer_1s_reg_n_0_[10]\,
      S(0) => \timer_1s_reg_n_0_[9]\
    );
\timer_1s0_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \timer_1s0_carry__1_n_0\,
      CO(3) => \timer_1s0_carry__2_n_0\,
      CO(2) => \timer_1s0_carry__2_n_1\,
      CO(1) => \timer_1s0_carry__2_n_2\,
      CO(0) => \timer_1s0_carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => data0(16 downto 13),
      S(3) => \timer_1s_reg_n_0_[16]\,
      S(2) => \timer_1s_reg_n_0_[15]\,
      S(1) => \timer_1s_reg_n_0_[14]\,
      S(0) => \timer_1s_reg_n_0_[13]\
    );
\timer_1s0_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \timer_1s0_carry__2_n_0\,
      CO(3) => \timer_1s0_carry__3_n_0\,
      CO(2) => \timer_1s0_carry__3_n_1\,
      CO(1) => \timer_1s0_carry__3_n_2\,
      CO(0) => \timer_1s0_carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => data0(20 downto 17),
      S(3) => \timer_1s_reg_n_0_[20]\,
      S(2) => \timer_1s_reg_n_0_[19]\,
      S(1) => \timer_1s_reg_n_0_[18]\,
      S(0) => \timer_1s_reg_n_0_[17]\
    );
\timer_1s0_carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \timer_1s0_carry__3_n_0\,
      CO(3) => \timer_1s0_carry__4_n_0\,
      CO(2) => \timer_1s0_carry__4_n_1\,
      CO(1) => \timer_1s0_carry__4_n_2\,
      CO(0) => \timer_1s0_carry__4_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => data0(24 downto 21),
      S(3) => \timer_1s_reg_n_0_[24]\,
      S(2) => \timer_1s_reg_n_0_[23]\,
      S(1) => \timer_1s_reg_n_0_[22]\,
      S(0) => \timer_1s_reg_n_0_[21]\
    );
\timer_1s0_carry__5\: unisim.vcomponents.CARRY4
     port map (
      CI => \timer_1s0_carry__4_n_0\,
      CO(3 downto 2) => \NLW_timer_1s0_carry__5_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \timer_1s0_carry__5_n_2\,
      CO(0) => \timer_1s0_carry__5_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \NLW_timer_1s0_carry__5_O_UNCONNECTED\(3),
      O(2 downto 0) => data0(27 downto 25),
      S(3) => '0',
      S(2) => \timer_1s_reg_n_0_[27]\,
      S(1) => \timer_1s_reg_n_0_[26]\,
      S(0) => \timer_1s_reg_n_0_[25]\
    );
\timer_1s[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \timer_1s_reg_n_0_[0]\,
      O => timer_1s(0)
    );
\timer_1s[10]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => data0(10),
      O => timer_1s(10)
    );
\timer_1s[11]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => data0(11),
      O => timer_1s(11)
    );
\timer_1s[12]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => data0(12),
      O => timer_1s(12)
    );
\timer_1s[13]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => data0(13),
      O => timer_1s(13)
    );
\timer_1s[14]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => data0(14),
      O => timer_1s(14)
    );
\timer_1s[15]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => data0(15),
      O => timer_1s(15)
    );
\timer_1s[16]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => data0(16),
      O => timer_1s(16)
    );
\timer_1s[17]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => data0(17),
      O => timer_1s(17)
    );
\timer_1s[18]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => data0(18),
      O => timer_1s(18)
    );
\timer_1s[19]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => data0(19),
      O => timer_1s(19)
    );
\timer_1s[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => data0(1),
      O => timer_1s(1)
    );
\timer_1s[20]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => data0(20),
      O => timer_1s(20)
    );
\timer_1s[21]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => data0(21),
      O => timer_1s(21)
    );
\timer_1s[22]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => data0(22),
      O => timer_1s(22)
    );
\timer_1s[23]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => data0(23),
      O => timer_1s(23)
    );
\timer_1s[24]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => data0(24),
      O => timer_1s(24)
    );
\timer_1s[25]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => data0(25),
      O => timer_1s(25)
    );
\timer_1s[26]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => data0(26),
      O => timer_1s(26)
    );
\timer_1s[27]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => data0(27),
      O => timer_1s(27)
    );
\timer_1s[27]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFBFFFFFF"
    )
        port map (
      I0 => \timer_1s[27]_i_5_n_0\,
      I1 => \timer_1s_reg_n_0_[21]\,
      I2 => \timer_1s_reg_n_0_[20]\,
      I3 => \timer_1s_reg_n_0_[23]\,
      I4 => \timer_1s_reg_n_0_[22]\,
      I5 => \timer_1s[27]_i_6_n_0\,
      O => \timer_1s[27]_i_2_n_0\
    );
\timer_1s[27]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFF7FFF"
    )
        port map (
      I0 => \timer_1s_reg_n_0_[6]\,
      I1 => \timer_1s_reg_n_0_[7]\,
      I2 => \timer_1s_reg_n_0_[4]\,
      I3 => \timer_1s_reg_n_0_[5]\,
      I4 => \timer_1s[27]_i_7_n_0\,
      O => \timer_1s[27]_i_3_n_0\
    );
\timer_1s[27]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFF7"
    )
        port map (
      I0 => \timer_1s_reg_n_0_[14]\,
      I1 => \timer_1s_reg_n_0_[15]\,
      I2 => \timer_1s_reg_n_0_[12]\,
      I3 => \timer_1s_reg_n_0_[13]\,
      I4 => \timer_1s[27]_i_8_n_0\,
      O => \timer_1s[27]_i_4_n_0\
    );
\timer_1s[27]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FF7F"
    )
        port map (
      I0 => \timer_1s_reg_n_0_[25]\,
      I1 => \timer_1s_reg_n_0_[24]\,
      I2 => \timer_1s_reg_n_0_[27]\,
      I3 => \timer_1s_reg_n_0_[26]\,
      O => \timer_1s[27]_i_5_n_0\
    );
\timer_1s[27]_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => \timer_1s_reg_n_0_[1]\,
      I1 => \timer_1s_reg_n_0_[0]\,
      I2 => \timer_1s_reg_n_0_[3]\,
      I3 => \timer_1s_reg_n_0_[2]\,
      O => \timer_1s[27]_i_6_n_0\
    );
\timer_1s[27]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFD"
    )
        port map (
      I0 => \timer_1s_reg_n_0_[8]\,
      I1 => \timer_1s_reg_n_0_[9]\,
      I2 => \timer_1s_reg_n_0_[11]\,
      I3 => \timer_1s_reg_n_0_[10]\,
      O => \timer_1s[27]_i_7_n_0\
    );
\timer_1s[27]_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FF7F"
    )
        port map (
      I0 => \timer_1s_reg_n_0_[17]\,
      I1 => \timer_1s_reg_n_0_[16]\,
      I2 => \timer_1s_reg_n_0_[19]\,
      I3 => \timer_1s_reg_n_0_[18]\,
      O => \timer_1s[27]_i_8_n_0\
    );
\timer_1s[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => data0(2),
      O => timer_1s(2)
    );
\timer_1s[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => data0(3),
      O => timer_1s(3)
    );
\timer_1s[4]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => data0(4),
      O => timer_1s(4)
    );
\timer_1s[5]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => data0(5),
      O => timer_1s(5)
    );
\timer_1s[6]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => data0(6),
      O => timer_1s(6)
    );
\timer_1s[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => data0(7),
      O => timer_1s(7)
    );
\timer_1s[8]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => data0(8),
      O => timer_1s(8)
    );
\timer_1s[9]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FE00"
    )
        port map (
      I0 => \timer_1s[27]_i_2_n_0\,
      I1 => \timer_1s[27]_i_3_n_0\,
      I2 => \timer_1s[27]_i_4_n_0\,
      I3 => data0(9),
      O => timer_1s(9)
    );
\timer_1s_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \^s00_axi_aresetn_0\,
      D => timer_1s(0),
      Q => \timer_1s_reg_n_0_[0]\
    );
\timer_1s_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \^s00_axi_aresetn_0\,
      D => timer_1s(10),
      Q => \timer_1s_reg_n_0_[10]\
    );
\timer_1s_reg[11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \^s00_axi_aresetn_0\,
      D => timer_1s(11),
      Q => \timer_1s_reg_n_0_[11]\
    );
\timer_1s_reg[12]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \^s00_axi_aresetn_0\,
      D => timer_1s(12),
      Q => \timer_1s_reg_n_0_[12]\
    );
\timer_1s_reg[13]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \^s00_axi_aresetn_0\,
      D => timer_1s(13),
      Q => \timer_1s_reg_n_0_[13]\
    );
\timer_1s_reg[14]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \^s00_axi_aresetn_0\,
      D => timer_1s(14),
      Q => \timer_1s_reg_n_0_[14]\
    );
\timer_1s_reg[15]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \^s00_axi_aresetn_0\,
      D => timer_1s(15),
      Q => \timer_1s_reg_n_0_[15]\
    );
\timer_1s_reg[16]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \^s00_axi_aresetn_0\,
      D => timer_1s(16),
      Q => \timer_1s_reg_n_0_[16]\
    );
\timer_1s_reg[17]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \^s00_axi_aresetn_0\,
      D => timer_1s(17),
      Q => \timer_1s_reg_n_0_[17]\
    );
\timer_1s_reg[18]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \^s00_axi_aresetn_0\,
      D => timer_1s(18),
      Q => \timer_1s_reg_n_0_[18]\
    );
\timer_1s_reg[19]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \^s00_axi_aresetn_0\,
      D => timer_1s(19),
      Q => \timer_1s_reg_n_0_[19]\
    );
\timer_1s_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \^s00_axi_aresetn_0\,
      D => timer_1s(1),
      Q => \timer_1s_reg_n_0_[1]\
    );
\timer_1s_reg[20]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \^s00_axi_aresetn_0\,
      D => timer_1s(20),
      Q => \timer_1s_reg_n_0_[20]\
    );
\timer_1s_reg[21]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \^s00_axi_aresetn_0\,
      D => timer_1s(21),
      Q => \timer_1s_reg_n_0_[21]\
    );
\timer_1s_reg[22]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \^s00_axi_aresetn_0\,
      D => timer_1s(22),
      Q => \timer_1s_reg_n_0_[22]\
    );
\timer_1s_reg[23]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \^s00_axi_aresetn_0\,
      D => timer_1s(23),
      Q => \timer_1s_reg_n_0_[23]\
    );
\timer_1s_reg[24]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \^s00_axi_aresetn_0\,
      D => timer_1s(24),
      Q => \timer_1s_reg_n_0_[24]\
    );
\timer_1s_reg[25]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \^s00_axi_aresetn_0\,
      D => timer_1s(25),
      Q => \timer_1s_reg_n_0_[25]\
    );
\timer_1s_reg[26]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \^s00_axi_aresetn_0\,
      D => timer_1s(26),
      Q => \timer_1s_reg_n_0_[26]\
    );
\timer_1s_reg[27]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \^s00_axi_aresetn_0\,
      D => timer_1s(27),
      Q => \timer_1s_reg_n_0_[27]\
    );
\timer_1s_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \^s00_axi_aresetn_0\,
      D => timer_1s(2),
      Q => \timer_1s_reg_n_0_[2]\
    );
\timer_1s_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \^s00_axi_aresetn_0\,
      D => timer_1s(3),
      Q => \timer_1s_reg_n_0_[3]\
    );
\timer_1s_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \^s00_axi_aresetn_0\,
      D => timer_1s(4),
      Q => \timer_1s_reg_n_0_[4]\
    );
\timer_1s_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \^s00_axi_aresetn_0\,
      D => timer_1s(5),
      Q => \timer_1s_reg_n_0_[5]\
    );
\timer_1s_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \^s00_axi_aresetn_0\,
      D => timer_1s(6),
      Q => \timer_1s_reg_n_0_[6]\
    );
\timer_1s_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \^s00_axi_aresetn_0\,
      D => timer_1s(7),
      Q => \timer_1s_reg_n_0_[7]\
    );
\timer_1s_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \^s00_axi_aresetn_0\,
      D => timer_1s(8),
      Q => \timer_1s_reg_n_0_[8]\
    );
\timer_1s_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \^s00_axi_aresetn_0\,
      D => timer_1s(9),
      Q => \timer_1s_reg_n_0_[9]\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_MovingAverage is
  port (
    MAV_OUT : out STD_LOGIC_VECTOR ( 11 downto 0 );
    drdy_d4 : in STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    \r3_reg[0]_0\ : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 11 downto 0 )
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_MovingAverage;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_MovingAverage is
  signal en_prev : STD_LOGIC;
  signal r0 : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal \r0[11]_i_1_n_0\ : STD_LOGIC;
  signal r1 : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal r2 : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal r3 : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal \sum_total__2_carry__0_i_10_n_0\ : STD_LOGIC;
  signal \sum_total__2_carry__0_i_11_n_0\ : STD_LOGIC;
  signal \sum_total__2_carry__0_i_12_n_0\ : STD_LOGIC;
  signal \sum_total__2_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \sum_total__2_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \sum_total__2_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \sum_total__2_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \sum_total__2_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \sum_total__2_carry__0_i_6_n_0\ : STD_LOGIC;
  signal \sum_total__2_carry__0_i_7_n_0\ : STD_LOGIC;
  signal \sum_total__2_carry__0_i_8_n_0\ : STD_LOGIC;
  signal \sum_total__2_carry__0_i_9_n_0\ : STD_LOGIC;
  signal \sum_total__2_carry__0_n_0\ : STD_LOGIC;
  signal \sum_total__2_carry__0_n_1\ : STD_LOGIC;
  signal \sum_total__2_carry__0_n_2\ : STD_LOGIC;
  signal \sum_total__2_carry__0_n_3\ : STD_LOGIC;
  signal \sum_total__2_carry__1_i_10_n_0\ : STD_LOGIC;
  signal \sum_total__2_carry__1_i_11_n_0\ : STD_LOGIC;
  signal \sum_total__2_carry__1_i_12_n_0\ : STD_LOGIC;
  signal \sum_total__2_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \sum_total__2_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \sum_total__2_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \sum_total__2_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \sum_total__2_carry__1_i_5_n_0\ : STD_LOGIC;
  signal \sum_total__2_carry__1_i_6_n_0\ : STD_LOGIC;
  signal \sum_total__2_carry__1_i_7_n_0\ : STD_LOGIC;
  signal \sum_total__2_carry__1_i_8_n_0\ : STD_LOGIC;
  signal \sum_total__2_carry__1_i_9_n_0\ : STD_LOGIC;
  signal \sum_total__2_carry__1_n_0\ : STD_LOGIC;
  signal \sum_total__2_carry__1_n_1\ : STD_LOGIC;
  signal \sum_total__2_carry__1_n_2\ : STD_LOGIC;
  signal \sum_total__2_carry__1_n_3\ : STD_LOGIC;
  signal \sum_total__2_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \sum_total__2_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \sum_total__2_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \sum_total__2_carry_i_1_n_0\ : STD_LOGIC;
  signal \sum_total__2_carry_i_2_n_0\ : STD_LOGIC;
  signal \sum_total__2_carry_i_3_n_0\ : STD_LOGIC;
  signal \sum_total__2_carry_i_4_n_0\ : STD_LOGIC;
  signal \sum_total__2_carry_i_5_n_0\ : STD_LOGIC;
  signal \sum_total__2_carry_i_6_n_0\ : STD_LOGIC;
  signal \sum_total__2_carry_i_7_n_0\ : STD_LOGIC;
  signal \sum_total__2_carry_i_8_n_0\ : STD_LOGIC;
  signal \sum_total__2_carry_i_9_n_0\ : STD_LOGIC;
  signal \sum_total__2_carry_n_0\ : STD_LOGIC;
  signal \sum_total__2_carry_n_1\ : STD_LOGIC;
  signal \sum_total__2_carry_n_2\ : STD_LOGIC;
  signal \sum_total__2_carry_n_3\ : STD_LOGIC;
  signal \NLW_sum_total__2_carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \NLW_sum_total__2_carry__2_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_sum_total__2_carry__2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \sum_total__2_carry__1_i_9\ : label is "soft_lutpair34";
  attribute SOFT_HLUTNM of \sum_total__2_carry__2_i_3\ : label is "soft_lutpair34";
begin
en_prev_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \r3_reg[0]_0\,
      D => drdy_d4,
      Q => en_prev
    );
\r0[11]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => drdy_d4,
      I1 => en_prev,
      O => \r0[11]_i_1_n_0\
    );
\r0_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => Q(0),
      Q => r0(0)
    );
\r0_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => Q(10),
      Q => r0(10)
    );
\r0_reg[11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => Q(11),
      Q => r0(11)
    );
\r0_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => Q(1),
      Q => r0(1)
    );
\r0_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => Q(2),
      Q => r0(2)
    );
\r0_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => Q(3),
      Q => r0(3)
    );
\r0_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => Q(4),
      Q => r0(4)
    );
\r0_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => Q(5),
      Q => r0(5)
    );
\r0_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => Q(6),
      Q => r0(6)
    );
\r0_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => Q(7),
      Q => r0(7)
    );
\r0_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => Q(8),
      Q => r0(8)
    );
\r0_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => Q(9),
      Q => r0(9)
    );
\r1_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => r0(0),
      Q => r1(0)
    );
\r1_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => r0(10),
      Q => r1(10)
    );
\r1_reg[11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => r0(11),
      Q => r1(11)
    );
\r1_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => r0(1),
      Q => r1(1)
    );
\r1_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => r0(2),
      Q => r1(2)
    );
\r1_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => r0(3),
      Q => r1(3)
    );
\r1_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => r0(4),
      Q => r1(4)
    );
\r1_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => r0(5),
      Q => r1(5)
    );
\r1_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => r0(6),
      Q => r1(6)
    );
\r1_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => r0(7),
      Q => r1(7)
    );
\r1_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => r0(8),
      Q => r1(8)
    );
\r1_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => r0(9),
      Q => r1(9)
    );
\r2_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => r1(0),
      Q => r2(0)
    );
\r2_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => r1(10),
      Q => r2(10)
    );
\r2_reg[11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => r1(11),
      Q => r2(11)
    );
\r2_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => r1(1),
      Q => r2(1)
    );
\r2_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => r1(2),
      Q => r2(2)
    );
\r2_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => r1(3),
      Q => r2(3)
    );
\r2_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => r1(4),
      Q => r2(4)
    );
\r2_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => r1(5),
      Q => r2(5)
    );
\r2_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => r1(6),
      Q => r2(6)
    );
\r2_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => r1(7),
      Q => r2(7)
    );
\r2_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => r1(8),
      Q => r2(8)
    );
\r2_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => r1(9),
      Q => r2(9)
    );
\r3_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => r2(0),
      Q => r3(0)
    );
\r3_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => r2(10),
      Q => r3(10)
    );
\r3_reg[11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => r2(11),
      Q => r3(11)
    );
\r3_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => r2(1),
      Q => r3(1)
    );
\r3_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => r2(2),
      Q => r3(2)
    );
\r3_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => r2(3),
      Q => r3(3)
    );
\r3_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => r2(4),
      Q => r3(4)
    );
\r3_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => r2(5),
      Q => r3(5)
    );
\r3_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => r2(6),
      Q => r3(6)
    );
\r3_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => r2(7),
      Q => r3(7)
    );
\r3_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => r2(8),
      Q => r3(8)
    );
\r3_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \r0[11]_i_1_n_0\,
      CLR => \r3_reg[0]_0\,
      D => r2(9),
      Q => r3(9)
    );
\sum_total__2_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \sum_total__2_carry_n_0\,
      CO(2) => \sum_total__2_carry_n_1\,
      CO(1) => \sum_total__2_carry_n_2\,
      CO(0) => \sum_total__2_carry_n_3\,
      CYINIT => '0',
      DI(3) => \sum_total__2_carry_i_1_n_0\,
      DI(2) => \sum_total__2_carry_i_2_n_0\,
      DI(1) => \sum_total__2_carry_i_3_n_0\,
      DI(0) => r0(0),
      O(3 downto 2) => MAV_OUT(1 downto 0),
      O(1 downto 0) => \NLW_sum_total__2_carry_O_UNCONNECTED\(1 downto 0),
      S(3) => \sum_total__2_carry_i_4_n_0\,
      S(2) => \sum_total__2_carry_i_5_n_0\,
      S(1) => \sum_total__2_carry_i_6_n_0\,
      S(0) => \sum_total__2_carry_i_7_n_0\
    );
\sum_total__2_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \sum_total__2_carry_n_0\,
      CO(3) => \sum_total__2_carry__0_n_0\,
      CO(2) => \sum_total__2_carry__0_n_1\,
      CO(1) => \sum_total__2_carry__0_n_2\,
      CO(0) => \sum_total__2_carry__0_n_3\,
      CYINIT => '0',
      DI(3) => \sum_total__2_carry__0_i_1_n_0\,
      DI(2) => \sum_total__2_carry__0_i_2_n_0\,
      DI(1) => \sum_total__2_carry__0_i_3_n_0\,
      DI(0) => \sum_total__2_carry__0_i_4_n_0\,
      O(3 downto 0) => MAV_OUT(5 downto 2),
      S(3) => \sum_total__2_carry__0_i_5_n_0\,
      S(2) => \sum_total__2_carry__0_i_6_n_0\,
      S(1) => \sum_total__2_carry__0_i_7_n_0\,
      S(0) => \sum_total__2_carry__0_i_8_n_0\
    );
\sum_total__2_carry__0_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EEE8E888"
    )
        port map (
      I0 => r0(6),
      I1 => \sum_total__2_carry__0_i_9_n_0\,
      I2 => r3(5),
      I3 => r2(5),
      I4 => r1(5),
      O => \sum_total__2_carry__0_i_1_n_0\
    );
\sum_total__2_carry__0_i_10\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => r3(5),
      I1 => r1(5),
      I2 => r2(5),
      O => \sum_total__2_carry__0_i_10_n_0\
    );
\sum_total__2_carry__0_i_11\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => r3(4),
      I1 => r1(4),
      I2 => r2(4),
      O => \sum_total__2_carry__0_i_11_n_0\
    );
\sum_total__2_carry__0_i_12\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => r3(7),
      I1 => r1(7),
      I2 => r2(7),
      O => \sum_total__2_carry__0_i_12_n_0\
    );
\sum_total__2_carry__0_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EEE8E888"
    )
        port map (
      I0 => r0(5),
      I1 => \sum_total__2_carry__0_i_10_n_0\,
      I2 => r3(4),
      I3 => r2(4),
      I4 => r1(4),
      O => \sum_total__2_carry__0_i_2_n_0\
    );
\sum_total__2_carry__0_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EEE8E888"
    )
        port map (
      I0 => r0(4),
      I1 => \sum_total__2_carry__0_i_11_n_0\,
      I2 => r3(3),
      I3 => r2(3),
      I4 => r1(3),
      O => \sum_total__2_carry__0_i_3_n_0\
    );
\sum_total__2_carry__0_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EEE8E888"
    )
        port map (
      I0 => r0(3),
      I1 => \sum_total__2_carry_i_9_n_0\,
      I2 => r3(2),
      I3 => r2(2),
      I4 => r1(2),
      O => \sum_total__2_carry__0_i_4_n_0\
    );
\sum_total__2_carry__0_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \sum_total__2_carry__0_i_1_n_0\,
      I1 => \sum_total__2_carry__0_i_12_n_0\,
      I2 => r0(7),
      I3 => r1(6),
      I4 => r2(6),
      I5 => r3(6),
      O => \sum_total__2_carry__0_i_5_n_0\
    );
\sum_total__2_carry__0_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \sum_total__2_carry__0_i_2_n_0\,
      I1 => \sum_total__2_carry__0_i_9_n_0\,
      I2 => r0(6),
      I3 => r1(5),
      I4 => r2(5),
      I5 => r3(5),
      O => \sum_total__2_carry__0_i_6_n_0\
    );
\sum_total__2_carry__0_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \sum_total__2_carry__0_i_3_n_0\,
      I1 => \sum_total__2_carry__0_i_10_n_0\,
      I2 => r0(5),
      I3 => r1(4),
      I4 => r2(4),
      I5 => r3(4),
      O => \sum_total__2_carry__0_i_7_n_0\
    );
\sum_total__2_carry__0_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \sum_total__2_carry__0_i_4_n_0\,
      I1 => \sum_total__2_carry__0_i_11_n_0\,
      I2 => r0(4),
      I3 => r1(3),
      I4 => r2(3),
      I5 => r3(3),
      O => \sum_total__2_carry__0_i_8_n_0\
    );
\sum_total__2_carry__0_i_9\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => r3(6),
      I1 => r1(6),
      I2 => r2(6),
      O => \sum_total__2_carry__0_i_9_n_0\
    );
\sum_total__2_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \sum_total__2_carry__0_n_0\,
      CO(3) => \sum_total__2_carry__1_n_0\,
      CO(2) => \sum_total__2_carry__1_n_1\,
      CO(1) => \sum_total__2_carry__1_n_2\,
      CO(0) => \sum_total__2_carry__1_n_3\,
      CYINIT => '0',
      DI(3) => \sum_total__2_carry__1_i_1_n_0\,
      DI(2) => \sum_total__2_carry__1_i_2_n_0\,
      DI(1) => \sum_total__2_carry__1_i_3_n_0\,
      DI(0) => \sum_total__2_carry__1_i_4_n_0\,
      O(3 downto 0) => MAV_OUT(9 downto 6),
      S(3) => \sum_total__2_carry__1_i_5_n_0\,
      S(2) => \sum_total__2_carry__1_i_6_n_0\,
      S(1) => \sum_total__2_carry__1_i_7_n_0\,
      S(0) => \sum_total__2_carry__1_i_8_n_0\
    );
\sum_total__2_carry__1_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EEE8E888"
    )
        port map (
      I0 => r0(10),
      I1 => \sum_total__2_carry__1_i_9_n_0\,
      I2 => r3(9),
      I3 => r2(9),
      I4 => r1(9),
      O => \sum_total__2_carry__1_i_1_n_0\
    );
\sum_total__2_carry__1_i_10\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => r3(9),
      I1 => r1(9),
      I2 => r2(9),
      O => \sum_total__2_carry__1_i_10_n_0\
    );
\sum_total__2_carry__1_i_11\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => r3(8),
      I1 => r1(8),
      I2 => r2(8),
      O => \sum_total__2_carry__1_i_11_n_0\
    );
\sum_total__2_carry__1_i_12\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => r3(11),
      I1 => r1(11),
      I2 => r2(11),
      O => \sum_total__2_carry__1_i_12_n_0\
    );
\sum_total__2_carry__1_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EEE8E888"
    )
        port map (
      I0 => r0(9),
      I1 => \sum_total__2_carry__1_i_10_n_0\,
      I2 => r3(8),
      I3 => r2(8),
      I4 => r1(8),
      O => \sum_total__2_carry__1_i_2_n_0\
    );
\sum_total__2_carry__1_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EEE8E888"
    )
        port map (
      I0 => r0(8),
      I1 => \sum_total__2_carry__1_i_11_n_0\,
      I2 => r3(7),
      I3 => r2(7),
      I4 => r1(7),
      O => \sum_total__2_carry__1_i_3_n_0\
    );
\sum_total__2_carry__1_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EEE8E888"
    )
        port map (
      I0 => r0(7),
      I1 => \sum_total__2_carry__0_i_12_n_0\,
      I2 => r3(6),
      I3 => r2(6),
      I4 => r1(6),
      O => \sum_total__2_carry__1_i_4_n_0\
    );
\sum_total__2_carry__1_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \sum_total__2_carry__1_i_1_n_0\,
      I1 => \sum_total__2_carry__1_i_12_n_0\,
      I2 => r0(11),
      I3 => r1(10),
      I4 => r2(10),
      I5 => r3(10),
      O => \sum_total__2_carry__1_i_5_n_0\
    );
\sum_total__2_carry__1_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \sum_total__2_carry__1_i_2_n_0\,
      I1 => \sum_total__2_carry__1_i_9_n_0\,
      I2 => r0(10),
      I3 => r1(9),
      I4 => r2(9),
      I5 => r3(9),
      O => \sum_total__2_carry__1_i_6_n_0\
    );
\sum_total__2_carry__1_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \sum_total__2_carry__1_i_3_n_0\,
      I1 => \sum_total__2_carry__1_i_10_n_0\,
      I2 => r0(9),
      I3 => r1(8),
      I4 => r2(8),
      I5 => r3(8),
      O => \sum_total__2_carry__1_i_7_n_0\
    );
\sum_total__2_carry__1_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \sum_total__2_carry__1_i_4_n_0\,
      I1 => \sum_total__2_carry__1_i_11_n_0\,
      I2 => r0(8),
      I3 => r1(7),
      I4 => r2(7),
      I5 => r3(7),
      O => \sum_total__2_carry__1_i_8_n_0\
    );
\sum_total__2_carry__1_i_9\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => r3(10),
      I1 => r1(10),
      I2 => r2(10),
      O => \sum_total__2_carry__1_i_9_n_0\
    );
\sum_total__2_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \sum_total__2_carry__1_n_0\,
      CO(3 downto 2) => \NLW_sum_total__2_carry__2_CO_UNCONNECTED\(3 downto 2),
      CO(1) => MAV_OUT(11),
      CO(0) => \NLW_sum_total__2_carry__2_CO_UNCONNECTED\(0),
      CYINIT => '0',
      DI(3 downto 1) => B"000",
      DI(0) => \sum_total__2_carry__2_i_1_n_0\,
      O(3 downto 1) => \NLW_sum_total__2_carry__2_O_UNCONNECTED\(3 downto 1),
      O(0) => MAV_OUT(10),
      S(3 downto 1) => B"001",
      S(0) => \sum_total__2_carry__2_i_2_n_0\
    );
\sum_total__2_carry__2_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EEE8E888"
    )
        port map (
      I0 => r0(11),
      I1 => \sum_total__2_carry__1_i_12_n_0\,
      I2 => r3(10),
      I3 => r2(10),
      I4 => r1(10),
      O => \sum_total__2_carry__2_i_1_n_0\
    );
\sum_total__2_carry__2_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"177E7EE8"
    )
        port map (
      I0 => \sum_total__2_carry__2_i_3_n_0\,
      I1 => r0(11),
      I2 => r3(11),
      I3 => r2(11),
      I4 => r1(11),
      O => \sum_total__2_carry__2_i_2_n_0\
    );
\sum_total__2_carry__2_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => r1(10),
      I1 => r2(10),
      I2 => r3(10),
      O => \sum_total__2_carry__2_i_3_n_0\
    );
\sum_total__2_carry_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EEE8E888"
    )
        port map (
      I0 => r0(2),
      I1 => \sum_total__2_carry_i_8_n_0\,
      I2 => r3(1),
      I3 => r2(1),
      I4 => r1(1),
      O => \sum_total__2_carry_i_1_n_0\
    );
\sum_total__2_carry_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"E81717E8"
    )
        port map (
      I0 => r3(1),
      I1 => r2(1),
      I2 => r1(1),
      I3 => r0(2),
      I4 => \sum_total__2_carry_i_8_n_0\,
      O => \sum_total__2_carry_i_2_n_0\
    );
\sum_total__2_carry_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => r2(1),
      I1 => r1(1),
      I2 => r3(1),
      I3 => r0(1),
      O => \sum_total__2_carry_i_3_n_0\
    );
\sum_total__2_carry_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \sum_total__2_carry_i_1_n_0\,
      I1 => \sum_total__2_carry_i_9_n_0\,
      I2 => r0(3),
      I3 => r1(2),
      I4 => r2(2),
      I5 => r3(2),
      O => \sum_total__2_carry_i_4_n_0\
    );
\sum_total__2_carry_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6999999699969666"
    )
        port map (
      I0 => \sum_total__2_carry_i_8_n_0\,
      I1 => r0(2),
      I2 => r3(1),
      I3 => r1(1),
      I4 => r2(1),
      I5 => r0(1),
      O => \sum_total__2_carry_i_5_n_0\
    );
\sum_total__2_carry_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"566A"
    )
        port map (
      I0 => \sum_total__2_carry_i_3_n_0\,
      I1 => r3(0),
      I2 => r2(0),
      I3 => r1(0),
      O => \sum_total__2_carry_i_6_n_0\
    );
\sum_total__2_carry_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => r2(0),
      I1 => r1(0),
      I2 => r3(0),
      I3 => r0(0),
      O => \sum_total__2_carry_i_7_n_0\
    );
\sum_total__2_carry_i_8\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => r3(2),
      I1 => r1(2),
      I2 => r2(2),
      O => \sum_total__2_carry_i_8_n_0\
    );
\sum_total__2_carry_i_9\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => r3(3),
      I1 => r1(3),
      I2 => r2(3),
      O => \sum_total__2_carry_i_9_n_0\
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
  attribute SOFT_HLUTNM of clk_reg_i_1 : label is "soft_lutpair35";
  attribute SOFT_HLUTNM of \count[0]_i_1\ : label is "soft_lutpair36";
  attribute SOFT_HLUTNM of \count[2]_i_1\ : label is "soft_lutpair36";
  attribute SOFT_HLUTNM of \sample_tick__0\ : label is "soft_lutpair35";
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
    Q : out STD_LOGIC_VECTOR ( 11 downto 0 );
    \bit_count_reg[0]_0\ : in STD_LOGIC;
    E : in STD_LOGIC_VECTOR ( 0 to 0 );
    s00_axi_aclk : in STD_LOGIC;
    \bit_count_reg[0]_1\ : in STD_LOGIC;
    sdata : in STD_LOGIC;
    \bit_count_reg[4]_0\ : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ShiftRegister;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ShiftRegister is
  signal \^q\ : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal \bit_count[0]_i_1_n_0\ : STD_LOGIC;
  signal \bit_count[1]_i_1_n_0\ : STD_LOGIC;
  signal \bit_count[2]_i_1_n_0\ : STD_LOGIC;
  signal \bit_count[3]_i_1_n_0\ : STD_LOGIC;
  signal \bit_count[4]_i_2_n_0\ : STD_LOGIC;
  signal bit_count_reg : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal s_reg : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \bit_count[0]_i_1\ : label is "soft_lutpair38";
  attribute SOFT_HLUTNM of \bit_count[1]_i_1\ : label is "soft_lutpair38";
  attribute SOFT_HLUTNM of \bit_count[2]_i_1\ : label is "soft_lutpair37";
  attribute SOFT_HLUTNM of \bit_count[3]_i_1\ : label is "soft_lutpair37";
begin
  Q(11 downto 0) <= \^q\(11 downto 0);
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
      CE => \bit_count_reg[4]_0\(0),
      CLR => \bit_count_reg[0]_1\,
      D => \bit_count[0]_i_1_n_0\,
      Q => bit_count_reg(0)
    );
\bit_count_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \bit_count_reg[4]_0\(0),
      CLR => \bit_count_reg[0]_1\,
      D => \bit_count[1]_i_1_n_0\,
      Q => bit_count_reg(1)
    );
\bit_count_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \bit_count_reg[4]_0\(0),
      CLR => \bit_count_reg[0]_1\,
      D => \bit_count[2]_i_1_n_0\,
      Q => bit_count_reg(2)
    );
\bit_count_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \bit_count_reg[4]_0\(0),
      CLR => \bit_count_reg[0]_1\,
      D => \bit_count[3]_i_1_n_0\,
      Q => bit_count_reg(3)
    );
\bit_count_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \bit_count_reg[4]_0\(0),
      CLR => \bit_count_reg[0]_1\,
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
      CLR => \bit_count_reg[0]_1\,
      D => sdata,
      Q => s_reg(0)
    );
\s_reg_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \bit_count_reg[0]_1\,
      D => \^q\(7),
      Q => \^q\(8)
    );
\s_reg_reg[11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \bit_count_reg[0]_1\,
      D => \^q\(8),
      Q => \^q\(9)
    );
\s_reg_reg[12]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \bit_count_reg[0]_1\,
      D => \^q\(9),
      Q => \^q\(10)
    );
\s_reg_reg[13]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \bit_count_reg[0]_1\,
      D => \^q\(10),
      Q => \^q\(11)
    );
\s_reg_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \bit_count_reg[0]_1\,
      D => s_reg(0),
      Q => s_reg(1)
    );
\s_reg_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \bit_count_reg[0]_1\,
      D => s_reg(1),
      Q => \^q\(0)
    );
\s_reg_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \bit_count_reg[0]_1\,
      D => \^q\(0),
      Q => \^q\(1)
    );
\s_reg_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \bit_count_reg[0]_1\,
      D => \^q\(1),
      Q => \^q\(2)
    );
\s_reg_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \bit_count_reg[0]_1\,
      D => \^q\(2),
      Q => \^q\(3)
    );
\s_reg_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \bit_count_reg[0]_1\,
      D => \^q\(3),
      Q => \^q\(4)
    );
\s_reg_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \bit_count_reg[0]_1\,
      D => \^q\(4),
      Q => \^q\(5)
    );
\s_reg_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \bit_count_reg[0]_1\,
      D => \^q\(5),
      Q => \^q\(6)
    );
\s_reg_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \bit_count_reg[0]_1\,
      D => \^q\(6),
      Q => \^q\(7)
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
    D : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_aclk : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 31 downto 0 );
    sdata : in STD_LOGIC;
    axi_araddr : in STD_LOGIC_VECTOR ( 1 downto 0 )
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ADC_Controller;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ADC_Controller is
  signal \^ar\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \^cs_reg\ : STD_LOGIC;
  signal DATA_OUT : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal FSM_ADC_n_1 : STD_LOGIC;
  signal FSM_ADC_n_2 : STD_LOGIC;
  signal FSM_ADC_n_3 : STD_LOGIC;
  signal FSM_ADC_n_5 : STD_LOGIC;
  signal FSM_ADC_n_6 : STD_LOGIC;
  signal MAV_OUT : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal drdy_d1 : STD_LOGIC;
  signal drdy_d2 : STD_LOGIC;
  signal drdy_d3 : STD_LOGIC;
  signal drdy_d4 : STD_LOGIC;
  signal internal_start_reg_n_0 : STD_LOGIC;
  signal p_0_in : STD_LOGIC;
  signal s_DATA_LATCHED : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal \s_DATA_LATCHED[11]_i_1_n_0\ : STD_LOGIC;
  signal s_reg : STD_LOGIC;
  signal sample_tick : STD_LOGIC;
  signal state : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[0]\ : label is "s_acquiring:01,s_wait_clear:10,s_idle:00,iSTATE:11";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[1]\ : label is "s_acquiring:01,s_wait_clear:10,s_idle:00,iSTATE:11";
begin
  AR(0) <= \^ar\(0);
  CS_reg <= \^cs_reg\;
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
Inst_FreqMeter: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_FrequencyMeter
     port map (
      D(31 downto 0) => D(31 downto 0),
      MAV_OUT(11 downto 0) => MAV_OUT(11 downto 0),
      Q(11 downto 0) => s_DATA_LATCHED(11 downto 0),
      axi_araddr(1 downto 0) => axi_araddr(1 downto 0),
      \axi_rdata_reg[11]\(11 downto 0) => DATA_OUT(11 downto 0),
      \axi_rdata_reg[31]\(31 downto 0) => Q(31 downto 0),
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_aresetn => s00_axi_aresetn,
      s00_axi_aresetn_0 => \^ar\(0)
    );
Inst_MAV: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_MovingAverage
     port map (
      MAV_OUT(11 downto 0) => MAV_OUT(11 downto 0),
      Q(11 downto 0) => s_DATA_LATCHED(11 downto 0),
      drdy_d4 => drdy_d4,
      \r3_reg[0]_0\ => \^ar\(0),
      s00_axi_aclk => s00_axi_aclk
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
      Q(11 downto 0) => DATA_OUT(11 downto 0),
      \bit_count_reg[0]_0\ => \^cs_reg\,
      \bit_count_reg[0]_1\ => \^ar\(0),
      \bit_count_reg[4]_0\(0) => FSM_ADC_n_3,
      p_0_in => p_0_in,
      s00_axi_aclk => s00_axi_aclk,
      sdata => sdata
    );
drdy_d1_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \^ar\(0),
      D => FSM_ADC_n_1,
      Q => drdy_d1
    );
drdy_d2_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \^ar\(0),
      D => drdy_d1,
      Q => drdy_d2
    );
drdy_d3_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \^ar\(0),
      D => drdy_d2,
      Q => drdy_d3
    );
drdy_d4_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \^ar\(0),
      D => drdy_d3,
      Q => drdy_d4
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
\s_DATA_LATCHED[11]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => s00_axi_aresetn,
      I1 => drdy_d3,
      O => \s_DATA_LATCHED[11]_i_1_n_0\
    );
\s_DATA_LATCHED_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \s_DATA_LATCHED[11]_i_1_n_0\,
      D => DATA_OUT(0),
      Q => s_DATA_LATCHED(0),
      R => '0'
    );
\s_DATA_LATCHED_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \s_DATA_LATCHED[11]_i_1_n_0\,
      D => DATA_OUT(10),
      Q => s_DATA_LATCHED(10),
      R => '0'
    );
\s_DATA_LATCHED_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \s_DATA_LATCHED[11]_i_1_n_0\,
      D => DATA_OUT(11),
      Q => s_DATA_LATCHED(11),
      R => '0'
    );
\s_DATA_LATCHED_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \s_DATA_LATCHED[11]_i_1_n_0\,
      D => DATA_OUT(1),
      Q => s_DATA_LATCHED(1),
      R => '0'
    );
\s_DATA_LATCHED_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \s_DATA_LATCHED[11]_i_1_n_0\,
      D => DATA_OUT(2),
      Q => s_DATA_LATCHED(2),
      R => '0'
    );
\s_DATA_LATCHED_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \s_DATA_LATCHED[11]_i_1_n_0\,
      D => DATA_OUT(3),
      Q => s_DATA_LATCHED(3),
      R => '0'
    );
\s_DATA_LATCHED_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \s_DATA_LATCHED[11]_i_1_n_0\,
      D => DATA_OUT(4),
      Q => s_DATA_LATCHED(4),
      R => '0'
    );
\s_DATA_LATCHED_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \s_DATA_LATCHED[11]_i_1_n_0\,
      D => DATA_OUT(5),
      Q => s_DATA_LATCHED(5),
      R => '0'
    );
\s_DATA_LATCHED_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \s_DATA_LATCHED[11]_i_1_n_0\,
      D => DATA_OUT(6),
      Q => s_DATA_LATCHED(6),
      R => '0'
    );
\s_DATA_LATCHED_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \s_DATA_LATCHED[11]_i_1_n_0\,
      D => DATA_OUT(7),
      Q => s_DATA_LATCHED(7),
      R => '0'
    );
\s_DATA_LATCHED_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \s_DATA_LATCHED[11]_i_1_n_0\,
      D => DATA_OUT(8),
      Q => s_DATA_LATCHED(8),
      R => '0'
    );
\s_DATA_LATCHED_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \s_DATA_LATCHED[11]_i_1_n_0\,
      D => DATA_OUT(9),
      Q => s_DATA_LATCHED(9),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_AXI_ADC_Controller_v1_0_S00_AXI is
  port (
    cs_n : out STD_LOGIC;
    sclk : out STD_LOGIC;
    S_AXI_WREADY : out STD_LOGIC;
    S_AXI_AWREADY : out STD_LOGIC;
    S_AXI_ARREADY : out STD_LOGIC;
    s00_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_rvalid : out STD_LOGIC;
    s00_axi_bvalid : out STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    sdata : in STD_LOGIC;
    s00_axi_awaddr : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_araddr : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_arvalid : in STD_LOGIC;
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
  signal axi_rvalid_i_1_n_0 : STD_LOGIC;
  signal axi_wready0 : STD_LOGIC;
  signal p_0_in : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal p_0_in_0 : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal rst : STD_LOGIC;
  signal \^s00_axi_bvalid\ : STD_LOGIC;
  signal \^s00_axi_rvalid\ : STD_LOGIC;
  signal slv_reg0 : STD_LOGIC_VECTOR ( 31 downto 1 );
  signal slv_reg0_1 : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[0]\ : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of axi_arready_i_1 : label is "soft_lutpair40";
  attribute SOFT_HLUTNM of axi_awready_i_1 : label is "soft_lutpair39";
  attribute SOFT_HLUTNM of axi_rvalid_i_1 : label is "soft_lutpair40";
  attribute SOFT_HLUTNM of axi_wready_i_1 : label is "soft_lutpair39";
begin
  S_AXI_ARREADY <= \^s_axi_arready\;
  S_AXI_AWREADY <= \^s_axi_awready\;
  S_AXI_WREADY <= \^s_axi_wready\;
  s00_axi_bvalid <= \^s00_axi_bvalid\;
  s00_axi_rvalid <= \^s00_axi_rvalid\;
Inst_ADC: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ADC_Controller
     port map (
      AR(0) => rst,
      CS_reg => cs_n,
      D(31 downto 0) => p_0_in(31 downto 0),
      Q(31 downto 1) => slv_reg0(31 downto 1),
      Q(0) => \slv_reg0_reg_n_0_[0]\,
      axi_araddr(1 downto 0) => axi_araddr(3 downto 2),
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_aresetn => s00_axi_aresetn,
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
\axi_rdata[31]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => s00_axi_aresetn,
      I1 => \^s_axi_arready\,
      I2 => \^s00_axi_rvalid\,
      I3 => s00_axi_arvalid,
      O => axi_rdata
    );
\axi_rdata_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => p_0_in(0),
      Q => s00_axi_rdata(0),
      R => '0'
    );
\axi_rdata_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => p_0_in(10),
      Q => s00_axi_rdata(10),
      R => '0'
    );
\axi_rdata_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => p_0_in(11),
      Q => s00_axi_rdata(11),
      R => '0'
    );
\axi_rdata_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => p_0_in(12),
      Q => s00_axi_rdata(12),
      R => '0'
    );
\axi_rdata_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => p_0_in(13),
      Q => s00_axi_rdata(13),
      R => '0'
    );
\axi_rdata_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => p_0_in(14),
      Q => s00_axi_rdata(14),
      R => '0'
    );
\axi_rdata_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => p_0_in(15),
      Q => s00_axi_rdata(15),
      R => '0'
    );
\axi_rdata_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => p_0_in(16),
      Q => s00_axi_rdata(16),
      R => '0'
    );
\axi_rdata_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => p_0_in(17),
      Q => s00_axi_rdata(17),
      R => '0'
    );
\axi_rdata_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => p_0_in(18),
      Q => s00_axi_rdata(18),
      R => '0'
    );
\axi_rdata_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => p_0_in(19),
      Q => s00_axi_rdata(19),
      R => '0'
    );
\axi_rdata_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => p_0_in(1),
      Q => s00_axi_rdata(1),
      R => '0'
    );
\axi_rdata_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => p_0_in(20),
      Q => s00_axi_rdata(20),
      R => '0'
    );
\axi_rdata_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => p_0_in(21),
      Q => s00_axi_rdata(21),
      R => '0'
    );
\axi_rdata_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => p_0_in(22),
      Q => s00_axi_rdata(22),
      R => '0'
    );
\axi_rdata_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => p_0_in(23),
      Q => s00_axi_rdata(23),
      R => '0'
    );
\axi_rdata_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => p_0_in(24),
      Q => s00_axi_rdata(24),
      R => '0'
    );
\axi_rdata_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => p_0_in(25),
      Q => s00_axi_rdata(25),
      R => '0'
    );
\axi_rdata_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => p_0_in(26),
      Q => s00_axi_rdata(26),
      R => '0'
    );
\axi_rdata_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => p_0_in(27),
      Q => s00_axi_rdata(27),
      R => '0'
    );
\axi_rdata_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => p_0_in(28),
      Q => s00_axi_rdata(28),
      R => '0'
    );
\axi_rdata_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => p_0_in(29),
      Q => s00_axi_rdata(29),
      R => '0'
    );
\axi_rdata_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => p_0_in(2),
      Q => s00_axi_rdata(2),
      R => '0'
    );
\axi_rdata_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => p_0_in(30),
      Q => s00_axi_rdata(30),
      R => '0'
    );
\axi_rdata_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => p_0_in(31),
      Q => s00_axi_rdata(31),
      R => '0'
    );
\axi_rdata_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => p_0_in(3),
      Q => s00_axi_rdata(3),
      R => '0'
    );
\axi_rdata_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => p_0_in(4),
      Q => s00_axi_rdata(4),
      R => '0'
    );
\axi_rdata_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => p_0_in(5),
      Q => s00_axi_rdata(5),
      R => '0'
    );
\axi_rdata_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => p_0_in(6),
      Q => s00_axi_rdata(6),
      R => '0'
    );
\axi_rdata_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => p_0_in(7),
      Q => s00_axi_rdata(7),
      R => '0'
    );
\axi_rdata_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => p_0_in(8),
      Q => s00_axi_rdata(8),
      R => '0'
    );
\axi_rdata_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => p_0_in(9),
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
      I2 => \^s00_axi_rvalid\,
      I3 => s00_axi_rready,
      O => axi_rvalid_i_1_n_0
    );
axi_rvalid_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_rvalid_i_1_n_0,
      Q => \^s00_axi_rvalid\,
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
    cs_n : out STD_LOGIC;
    sclk : out STD_LOGIC;
    S_AXI_WREADY : out STD_LOGIC;
    S_AXI_AWREADY : out STD_LOGIC;
    S_AXI_ARREADY : out STD_LOGIC;
    s00_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_rvalid : out STD_LOGIC;
    s00_axi_bvalid : out STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    sdata : in STD_LOGIC;
    s00_axi_awaddr : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_araddr : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_arvalid : in STD_LOGIC;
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
      s00_axi_rvalid => s00_axi_rvalid,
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
      s00_axi_rvalid => s00_axi_rvalid,
      s00_axi_wdata(31 downto 0) => s00_axi_wdata(31 downto 0),
      s00_axi_wvalid => s00_axi_wvalid,
      sclk => sclk,
      sdata => sdata
    );
end STRUCTURE;
