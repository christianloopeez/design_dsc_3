-- Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
-- Date        : Tue Dec 16 21:38:50 2025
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
    DRDY_reg_1 : out STD_LOGIC_VECTOR ( 0 to 0 );
    s00_axi_aclk : in STD_LOGIC;
    DRDY_reg_2 : in STD_LOGIC;
    state : in STD_LOGIC_VECTOR ( 1 downto 0 );
    sample_tick : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 0 to 0 );
    en_prev : in STD_LOGIC;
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
  attribute SOFT_HLUTNM of internal_start_i_1 : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \r0[11]_i_1\ : label is "soft_lutpair4";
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
      PRE => DRDY_reg_2,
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
      CLR => DRDY_reg_2,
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
      CLR => DRDY_reg_2,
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
      CLR => DRDY_reg_2,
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
      CLR => DRDY_reg_2,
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
\r0[11]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^drdy_reg_0\,
      I1 => en_prev,
      O => DRDY_reg_1(0)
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
    en_prev : out STD_LOGIC;
    s00_axi_aresetn_0 : out STD_LOGIC;
    sum_total : out STD_LOGIC_VECTOR ( 11 downto 0 );
    en_prev_reg_0 : in STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    E : in STD_LOGIC_VECTOR ( 0 to 0 );
    Q : in STD_LOGIC_VECTOR ( 11 downto 0 )
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_MovingAverage;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_MovingAverage is
  signal r0 : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal r1 : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal r2 : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal r3 : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal \^s00_axi_aresetn_0\ : STD_LOGIC;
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
  attribute SOFT_HLUTNM of \sum_total__2_carry__1_i_9\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \sum_total__2_carry__2_i_3\ : label is "soft_lutpair5";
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
en_prev_reg: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => \^s00_axi_aresetn_0\,
      D => en_prev_reg_0,
      Q => en_prev
    );
\r0_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => Q(0),
      Q => r0(0)
    );
\r0_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => Q(10),
      Q => r0(10)
    );
\r0_reg[11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => Q(11),
      Q => r0(11)
    );
\r0_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => Q(1),
      Q => r0(1)
    );
\r0_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => Q(2),
      Q => r0(2)
    );
\r0_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => Q(3),
      Q => r0(3)
    );
\r0_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => Q(4),
      Q => r0(4)
    );
\r0_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => Q(5),
      Q => r0(5)
    );
\r0_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => Q(6),
      Q => r0(6)
    );
\r0_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => Q(7),
      Q => r0(7)
    );
\r0_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => Q(8),
      Q => r0(8)
    );
\r0_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => Q(9),
      Q => r0(9)
    );
\r1_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => r0(0),
      Q => r1(0)
    );
\r1_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => r0(10),
      Q => r1(10)
    );
\r1_reg[11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => r0(11),
      Q => r1(11)
    );
\r1_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => r0(1),
      Q => r1(1)
    );
\r1_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => r0(2),
      Q => r1(2)
    );
\r1_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => r0(3),
      Q => r1(3)
    );
\r1_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => r0(4),
      Q => r1(4)
    );
\r1_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => r0(5),
      Q => r1(5)
    );
\r1_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => r0(6),
      Q => r1(6)
    );
\r1_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => r0(7),
      Q => r1(7)
    );
\r1_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => r0(8),
      Q => r1(8)
    );
\r1_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => r0(9),
      Q => r1(9)
    );
\r2_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => r1(0),
      Q => r2(0)
    );
\r2_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => r1(10),
      Q => r2(10)
    );
\r2_reg[11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => r1(11),
      Q => r2(11)
    );
\r2_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => r1(1),
      Q => r2(1)
    );
\r2_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => r1(2),
      Q => r2(2)
    );
\r2_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => r1(3),
      Q => r2(3)
    );
\r2_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => r1(4),
      Q => r2(4)
    );
\r2_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => r1(5),
      Q => r2(5)
    );
\r2_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => r1(6),
      Q => r2(6)
    );
\r2_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => r1(7),
      Q => r2(7)
    );
\r2_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => r1(8),
      Q => r2(8)
    );
\r2_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => r1(9),
      Q => r2(9)
    );
\r3_reg[0]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => r2(0),
      Q => r3(0)
    );
\r3_reg[10]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => r2(10),
      Q => r3(10)
    );
\r3_reg[11]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => r2(11),
      Q => r3(11)
    );
\r3_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => r2(1),
      Q => r3(1)
    );
\r3_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => r2(2),
      Q => r3(2)
    );
\r3_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => r2(3),
      Q => r3(3)
    );
\r3_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => r2(4),
      Q => r3(4)
    );
\r3_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => r2(5),
      Q => r3(5)
    );
\r3_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => r2(6),
      Q => r3(6)
    );
\r3_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => r2(7),
      Q => r3(7)
    );
\r3_reg[8]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
      D => r2(8),
      Q => r3(8)
    );
\r3_reg[9]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \^s00_axi_aresetn_0\,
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
      O(3 downto 2) => sum_total(1 downto 0),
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
      O(3 downto 0) => sum_total(5 downto 2),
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
      O(3 downto 0) => sum_total(9 downto 6),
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
      CO(1) => sum_total(11),
      CO(0) => \NLW_sum_total__2_carry__2_CO_UNCONNECTED\(0),
      CYINIT => '0',
      DI(3 downto 1) => B"000",
      DI(0) => \sum_total__2_carry__2_i_1_n_0\,
      O(3 downto 1) => \NLW_sum_total__2_carry__2_O_UNCONNECTED\(3 downto 1),
      O(0) => sum_total(10),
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
  attribute SOFT_HLUTNM of clk_reg_i_1 : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \count[0]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \count[2]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \sample_tick__0\ : label is "soft_lutpair6";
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
    D : out STD_LOGIC_VECTOR ( 11 downto 0 );
    Q : out STD_LOGIC_VECTOR ( 11 downto 0 );
    \bit_count_reg[0]_0\ : in STD_LOGIC;
    axi_araddr : in STD_LOGIC_VECTOR ( 1 downto 0 );
    sum_total : in STD_LOGIC_VECTOR ( 11 downto 0 );
    \axi_rdata_reg[11]\ : in STD_LOGIC_VECTOR ( 11 downto 0 );
    E : in STD_LOGIC_VECTOR ( 0 to 0 );
    s00_axi_aclk : in STD_LOGIC;
    \bit_count_reg[4]_0\ : in STD_LOGIC;
    sdata : in STD_LOGIC;
    \bit_count_reg[4]_1\ : in STD_LOGIC_VECTOR ( 0 to 0 )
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
  signal \s_reg_reg_n_0_[0]\ : STD_LOGIC;
  signal \s_reg_reg_n_0_[1]\ : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \bit_count[0]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \bit_count[1]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \bit_count[2]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \bit_count[3]_i_1\ : label is "soft_lutpair8";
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
\axi_rdata[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => \^q\(0),
      I1 => axi_araddr(0),
      I2 => sum_total(0),
      I3 => axi_araddr(1),
      I4 => \axi_rdata_reg[11]\(0),
      O => D(0)
    );
\axi_rdata[10]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => \^q\(10),
      I1 => axi_araddr(0),
      I2 => sum_total(10),
      I3 => axi_araddr(1),
      I4 => \axi_rdata_reg[11]\(10),
      O => D(10)
    );
\axi_rdata[11]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => \^q\(11),
      I1 => axi_araddr(0),
      I2 => sum_total(11),
      I3 => axi_araddr(1),
      I4 => \axi_rdata_reg[11]\(11),
      O => D(11)
    );
\axi_rdata[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => \^q\(1),
      I1 => axi_araddr(0),
      I2 => sum_total(1),
      I3 => axi_araddr(1),
      I4 => \axi_rdata_reg[11]\(1),
      O => D(1)
    );
\axi_rdata[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => \^q\(2),
      I1 => axi_araddr(0),
      I2 => sum_total(2),
      I3 => axi_araddr(1),
      I4 => \axi_rdata_reg[11]\(2),
      O => D(2)
    );
\axi_rdata[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => \^q\(3),
      I1 => axi_araddr(0),
      I2 => sum_total(3),
      I3 => axi_araddr(1),
      I4 => \axi_rdata_reg[11]\(3),
      O => D(3)
    );
\axi_rdata[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => \^q\(4),
      I1 => axi_araddr(0),
      I2 => sum_total(4),
      I3 => axi_araddr(1),
      I4 => \axi_rdata_reg[11]\(4),
      O => D(4)
    );
\axi_rdata[5]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => \^q\(5),
      I1 => axi_araddr(0),
      I2 => sum_total(5),
      I3 => axi_araddr(1),
      I4 => \axi_rdata_reg[11]\(5),
      O => D(5)
    );
\axi_rdata[6]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => \^q\(6),
      I1 => axi_araddr(0),
      I2 => sum_total(6),
      I3 => axi_araddr(1),
      I4 => \axi_rdata_reg[11]\(6),
      O => D(6)
    );
\axi_rdata[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => \^q\(7),
      I1 => axi_araddr(0),
      I2 => sum_total(7),
      I3 => axi_araddr(1),
      I4 => \axi_rdata_reg[11]\(7),
      O => D(7)
    );
\axi_rdata[8]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => \^q\(8),
      I1 => axi_araddr(0),
      I2 => sum_total(8),
      I3 => axi_araddr(1),
      I4 => \axi_rdata_reg[11]\(8),
      O => D(8)
    );
\axi_rdata[9]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => \^q\(9),
      I1 => axi_araddr(0),
      I2 => sum_total(9),
      I3 => axi_araddr(1),
      I4 => \axi_rdata_reg[11]\(9),
      O => D(9)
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
      CLR => \bit_count_reg[4]_0\,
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
      CLR => \bit_count_reg[4]_0\,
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
      CLR => \bit_count_reg[4]_0\,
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
      Q => \^q\(0)
    );
\s_reg_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      CLR => \bit_count_reg[4]_0\,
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
      CLR => \bit_count_reg[4]_0\,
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
      CLR => \bit_count_reg[4]_0\,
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
      CLR => \bit_count_reg[4]_0\,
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
      CLR => \bit_count_reg[4]_0\,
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
      CLR => \bit_count_reg[4]_0\,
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
      CLR => \bit_count_reg[4]_0\,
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
    D : out STD_LOGIC_VECTOR ( 11 downto 0 );
    s00_axi_aclk : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 11 downto 0 );
    sdata : in STD_LOGIC;
    axi_araddr : in STD_LOGIC_VECTOR ( 1 downto 0 )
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
  signal FSM_ADC_n_7 : STD_LOGIC;
  signal en_prev : STD_LOGIC;
  signal internal_start_reg_n_0 : STD_LOGIC;
  signal p_0_in : STD_LOGIC;
  signal p_2_in : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal s_reg : STD_LOGIC;
  signal sample_tick : STD_LOGIC;
  signal state : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal sum_total : STD_LOGIC_VECTOR ( 13 downto 2 );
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
      DRDY_reg_1(0) => FSM_ADC_n_7,
      DRDY_reg_2 => \^ar\(0),
      E(0) => FSM_ADC_n_3,
      \FSM_sequential_state_reg[0]_0\ => FSM_ADC_n_2,
      \FSM_sequential_state_reg[0]_1\ => internal_start_reg_n_0,
      \FSM_sequential_state_reg[1]_0\ => FSM_ADC_n_5,
      \FSM_sequential_state_reg[1]_1\ => FSM_ADC_n_6,
      Q(0) => Q(0),
      en_Shift_reg_0(0) => s_reg,
      en_prev => en_prev,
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
      E(0) => FSM_ADC_n_7,
      Q(11 downto 0) => p_2_in(11 downto 0),
      en_prev => en_prev,
      en_prev_reg_0 => FSM_ADC_n_1,
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_aresetn => s00_axi_aresetn,
      s00_axi_aresetn_0 => \^ar\(0),
      sum_total(11 downto 0) => sum_total(13 downto 2)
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
      D(11 downto 0) => D(11 downto 0),
      E(0) => s_reg,
      Q(11 downto 0) => p_2_in(11 downto 0),
      axi_araddr(1 downto 0) => axi_araddr(1 downto 0),
      \axi_rdata_reg[11]\(11 downto 0) => Q(11 downto 0),
      \bit_count_reg[0]_0\ => \^cs_reg\,
      \bit_count_reg[4]_0\ => \^ar\(0),
      \bit_count_reg[4]_1\(0) => FSM_ADC_n_3,
      p_0_in => p_0_in,
      s00_axi_aclk => s00_axi_aclk,
      sdata => sdata,
      sum_total(11 downto 0) => sum_total(13 downto 2)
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
    sdata : in STD_LOGIC;
    s00_axi_araddr : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_awvalid : in STD_LOGIC;
    s00_axi_wvalid : in STD_LOGIC;
    s00_axi_bready : in STD_LOGIC;
    s00_axi_rready : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_AXI_ADC_Controller_v1_0_S00_AXI;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_AXI_ADC_Controller_v1_0_S00_AXI is
  signal Inst_ADC_n_10 : STD_LOGIC;
  signal Inst_ADC_n_11 : STD_LOGIC;
  signal Inst_ADC_n_12 : STD_LOGIC;
  signal Inst_ADC_n_13 : STD_LOGIC;
  signal Inst_ADC_n_14 : STD_LOGIC;
  signal Inst_ADC_n_3 : STD_LOGIC;
  signal Inst_ADC_n_4 : STD_LOGIC;
  signal Inst_ADC_n_5 : STD_LOGIC;
  signal Inst_ADC_n_6 : STD_LOGIC;
  signal Inst_ADC_n_7 : STD_LOGIC;
  signal Inst_ADC_n_8 : STD_LOGIC;
  signal Inst_ADC_n_9 : STD_LOGIC;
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
  signal \axi_rdata[31]_i_1_n_0\ : STD_LOGIC;
  signal axi_rvalid_i_1_n_0 : STD_LOGIC;
  signal \^axi_rvalid_reg_0\ : STD_LOGIC;
  signal axi_wready0 : STD_LOGIC;
  signal p_0_in : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal rst : STD_LOGIC;
  signal \^s00_axi_bvalid\ : STD_LOGIC;
  signal slv_reg0 : STD_LOGIC_VECTOR ( 31 downto 1 );
  signal slv_reg0_0 : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[0]\ : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of axi_arready_i_1 : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of axi_awready_i_1 : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of axi_rvalid_i_1 : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of axi_wready_i_1 : label is "soft_lutpair10";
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
      D(11) => Inst_ADC_n_3,
      D(10) => Inst_ADC_n_4,
      D(9) => Inst_ADC_n_5,
      D(8) => Inst_ADC_n_6,
      D(7) => Inst_ADC_n_7,
      D(6) => Inst_ADC_n_8,
      D(5) => Inst_ADC_n_9,
      D(4) => Inst_ADC_n_10,
      D(3) => Inst_ADC_n_11,
      D(2) => Inst_ADC_n_12,
      D(1) => Inst_ADC_n_13,
      D(0) => Inst_ADC_n_14,
      Q(11 downto 1) => slv_reg0(11 downto 1),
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
      I3 => p_0_in(0),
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
      I3 => p_0_in(1),
      O => \axi_awaddr[3]_i_1_n_0\
    );
\axi_awaddr_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_awaddr[2]_i_1_n_0\,
      Q => p_0_in(0),
      R => '0'
    );
\axi_awaddr_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_awaddr[3]_i_1_n_0\,
      Q => p_0_in(1),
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
\axi_rdata_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => Inst_ADC_n_14,
      Q => s00_axi_rdata(0),
      R => '0'
    );
\axi_rdata_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => Inst_ADC_n_4,
      Q => s00_axi_rdata(10),
      R => '0'
    );
\axi_rdata_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => Inst_ADC_n_3,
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
      D => Inst_ADC_n_13,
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
      D => Inst_ADC_n_12,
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
      D => Inst_ADC_n_11,
      Q => s00_axi_rdata(3),
      R => '0'
    );
\axi_rdata_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => Inst_ADC_n_10,
      Q => s00_axi_rdata(4),
      R => '0'
    );
\axi_rdata_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => Inst_ADC_n_9,
      Q => s00_axi_rdata(5),
      R => '0'
    );
\axi_rdata_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => Inst_ADC_n_8,
      Q => s00_axi_rdata(6),
      R => '0'
    );
\axi_rdata_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => Inst_ADC_n_7,
      Q => s00_axi_rdata(7),
      R => '0'
    );
\axi_rdata_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => Inst_ADC_n_6,
      Q => s00_axi_rdata(8),
      R => '0'
    );
\axi_rdata_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => Inst_ADC_n_5,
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
      I3 => p_0_in(1),
      I4 => p_0_in(0),
      I5 => s00_axi_awvalid,
      O => slv_reg0_0
    );
\slv_reg0_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_0,
      D => s00_axi_wdata(0),
      Q => \slv_reg0_reg_n_0_[0]\,
      R => rst
    );
\slv_reg0_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_0,
      D => s00_axi_wdata(10),
      Q => slv_reg0(10),
      R => rst
    );
\slv_reg0_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_0,
      D => s00_axi_wdata(11),
      Q => slv_reg0(11),
      R => rst
    );
\slv_reg0_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_0,
      D => s00_axi_wdata(12),
      Q => slv_reg0(12),
      R => rst
    );
\slv_reg0_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_0,
      D => s00_axi_wdata(13),
      Q => slv_reg0(13),
      R => rst
    );
\slv_reg0_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_0,
      D => s00_axi_wdata(14),
      Q => slv_reg0(14),
      R => rst
    );
\slv_reg0_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_0,
      D => s00_axi_wdata(15),
      Q => slv_reg0(15),
      R => rst
    );
\slv_reg0_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_0,
      D => s00_axi_wdata(16),
      Q => slv_reg0(16),
      R => rst
    );
\slv_reg0_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_0,
      D => s00_axi_wdata(17),
      Q => slv_reg0(17),
      R => rst
    );
\slv_reg0_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_0,
      D => s00_axi_wdata(18),
      Q => slv_reg0(18),
      R => rst
    );
\slv_reg0_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_0,
      D => s00_axi_wdata(19),
      Q => slv_reg0(19),
      R => rst
    );
\slv_reg0_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_0,
      D => s00_axi_wdata(1),
      Q => slv_reg0(1),
      R => rst
    );
\slv_reg0_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_0,
      D => s00_axi_wdata(20),
      Q => slv_reg0(20),
      R => rst
    );
\slv_reg0_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_0,
      D => s00_axi_wdata(21),
      Q => slv_reg0(21),
      R => rst
    );
\slv_reg0_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_0,
      D => s00_axi_wdata(22),
      Q => slv_reg0(22),
      R => rst
    );
\slv_reg0_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_0,
      D => s00_axi_wdata(23),
      Q => slv_reg0(23),
      R => rst
    );
\slv_reg0_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_0,
      D => s00_axi_wdata(24),
      Q => slv_reg0(24),
      R => rst
    );
\slv_reg0_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_0,
      D => s00_axi_wdata(25),
      Q => slv_reg0(25),
      R => rst
    );
\slv_reg0_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_0,
      D => s00_axi_wdata(26),
      Q => slv_reg0(26),
      R => rst
    );
\slv_reg0_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_0,
      D => s00_axi_wdata(27),
      Q => slv_reg0(27),
      R => rst
    );
\slv_reg0_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_0,
      D => s00_axi_wdata(28),
      Q => slv_reg0(28),
      R => rst
    );
\slv_reg0_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_0,
      D => s00_axi_wdata(29),
      Q => slv_reg0(29),
      R => rst
    );
\slv_reg0_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_0,
      D => s00_axi_wdata(2),
      Q => slv_reg0(2),
      R => rst
    );
\slv_reg0_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_0,
      D => s00_axi_wdata(30),
      Q => slv_reg0(30),
      R => rst
    );
\slv_reg0_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_0,
      D => s00_axi_wdata(31),
      Q => slv_reg0(31),
      R => rst
    );
\slv_reg0_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_0,
      D => s00_axi_wdata(3),
      Q => slv_reg0(3),
      R => rst
    );
\slv_reg0_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_0,
      D => s00_axi_wdata(4),
      Q => slv_reg0(4),
      R => rst
    );
\slv_reg0_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_0,
      D => s00_axi_wdata(5),
      Q => slv_reg0(5),
      R => rst
    );
\slv_reg0_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_0,
      D => s00_axi_wdata(6),
      Q => slv_reg0(6),
      R => rst
    );
\slv_reg0_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_0,
      D => s00_axi_wdata(7),
      Q => slv_reg0(7),
      R => rst
    );
\slv_reg0_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_0,
      D => s00_axi_wdata(8),
      Q => slv_reg0(8),
      R => rst
    );
\slv_reg0_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg0_0,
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
    sdata : in STD_LOGIC;
    s00_axi_araddr : in STD_LOGIC_VECTOR ( 1 downto 0 );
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
