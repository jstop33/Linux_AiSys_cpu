-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2023.2 (lin64) Build 4029153 Fri Oct 13 20:13:54 MDT 2023
-- Date        : Fri Jul 18 18:50:31 2025
-- Host        : fpgatest running 64-bit Ubuntu 20.04.6 LTS
-- Command     : write_vhdl -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_1_axi_core_mig_0_0_sim_netlist.vhdl
-- Design      : design_1_axi_core_mig_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7a100tcsg324-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_axi_core_mig is
  port (
    uart_arvalid : out STD_LOGIC;
    uart_rready : out STD_LOGIC;
    uart_wvalid : out STD_LOGIC;
    uart_awvalid : out STD_LOGIC;
    uart_araddr : out STD_LOGIC_VECTOR ( 0 to 0 );
    uart_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    uart_bvalid : in STD_LOGIC;
    uart_rdata : in STD_LOGIC_VECTOR ( 1 downto 0 );
    uart_arready : in STD_LOGIC;
    reset : in STD_LOGIC;
    clk : in STD_LOGIC;
    uart_rvalid : in STD_LOGIC;
    uart_awready : in STD_LOGIC;
    uart_wready : in STD_LOGIC;
    uart_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 )
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_axi_core_mig;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_axi_core_mig is
  signal \FSM_sequential_state[0]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[1]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[1]_i_2_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[2]_i_10_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[2]_i_11_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[2]_i_12_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[2]_i_13_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[2]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[2]_i_2_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[2]_i_3_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[2]_i_4_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[2]_i_5_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[2]_i_6_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[2]_i_7_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[2]_i_8_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[2]_i_9_n_0\ : STD_LOGIC;
  signal Tx_concat : STD_LOGIC;
  signal Tx_concat_i_1_n_0 : STD_LOGIC;
  signal concat : STD_LOGIC;
  signal concat_i_1_n_0 : STD_LOGIC;
  signal data0 : STD_LOGIC;
  signal next_num_of_read : STD_LOGIC;
  signal num_of_read : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \num_of_read[0]_i_1_n_0\ : STD_LOGIC;
  signal \num_of_read[10]_i_1_n_0\ : STD_LOGIC;
  signal \num_of_read[11]_i_1_n_0\ : STD_LOGIC;
  signal \num_of_read[12]_i_1_n_0\ : STD_LOGIC;
  signal \num_of_read[13]_i_1_n_0\ : STD_LOGIC;
  signal \num_of_read[14]_i_1_n_0\ : STD_LOGIC;
  signal \num_of_read[15]_i_2_n_0\ : STD_LOGIC;
  signal \num_of_read[15]_i_3_n_0\ : STD_LOGIC;
  signal \num_of_read[1]_i_1_n_0\ : STD_LOGIC;
  signal \num_of_read[2]_i_1_n_0\ : STD_LOGIC;
  signal \num_of_read[3]_i_1_n_0\ : STD_LOGIC;
  signal \num_of_read[4]_i_1_n_0\ : STD_LOGIC;
  signal \num_of_read[5]_i_1_n_0\ : STD_LOGIC;
  signal \num_of_read[6]_i_1_n_0\ : STD_LOGIC;
  signal \num_of_read[7]_i_1_n_0\ : STD_LOGIC;
  signal \num_of_read[8]_i_1_n_0\ : STD_LOGIC;
  signal \num_of_read[9]_i_1_n_0\ : STD_LOGIC;
  signal \num_of_read_reg[12]_i_2_n_0\ : STD_LOGIC;
  signal \num_of_read_reg[12]_i_2_n_1\ : STD_LOGIC;
  signal \num_of_read_reg[12]_i_2_n_2\ : STD_LOGIC;
  signal \num_of_read_reg[12]_i_2_n_3\ : STD_LOGIC;
  signal \num_of_read_reg[12]_i_2_n_4\ : STD_LOGIC;
  signal \num_of_read_reg[12]_i_2_n_5\ : STD_LOGIC;
  signal \num_of_read_reg[12]_i_2_n_6\ : STD_LOGIC;
  signal \num_of_read_reg[12]_i_2_n_7\ : STD_LOGIC;
  signal \num_of_read_reg[15]_i_4_n_2\ : STD_LOGIC;
  signal \num_of_read_reg[15]_i_4_n_3\ : STD_LOGIC;
  signal \num_of_read_reg[15]_i_4_n_5\ : STD_LOGIC;
  signal \num_of_read_reg[15]_i_4_n_6\ : STD_LOGIC;
  signal \num_of_read_reg[15]_i_4_n_7\ : STD_LOGIC;
  signal \num_of_read_reg[4]_i_2_n_0\ : STD_LOGIC;
  signal \num_of_read_reg[4]_i_2_n_1\ : STD_LOGIC;
  signal \num_of_read_reg[4]_i_2_n_2\ : STD_LOGIC;
  signal \num_of_read_reg[4]_i_2_n_3\ : STD_LOGIC;
  signal \num_of_read_reg[4]_i_2_n_4\ : STD_LOGIC;
  signal \num_of_read_reg[4]_i_2_n_5\ : STD_LOGIC;
  signal \num_of_read_reg[4]_i_2_n_6\ : STD_LOGIC;
  signal \num_of_read_reg[4]_i_2_n_7\ : STD_LOGIC;
  signal \num_of_read_reg[8]_i_2_n_0\ : STD_LOGIC;
  signal \num_of_read_reg[8]_i_2_n_1\ : STD_LOGIC;
  signal \num_of_read_reg[8]_i_2_n_2\ : STD_LOGIC;
  signal \num_of_read_reg[8]_i_2_n_3\ : STD_LOGIC;
  signal \num_of_read_reg[8]_i_2_n_4\ : STD_LOGIC;
  signal \num_of_read_reg[8]_i_2_n_5\ : STD_LOGIC;
  signal \num_of_read_reg[8]_i_2_n_6\ : STD_LOGIC;
  signal \num_of_read_reg[8]_i_2_n_7\ : STD_LOGIC;
  signal state : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal uart_wvalid_INST_0_i_1_n_0 : STD_LOGIC;
  signal uart_wvalid_INST_0_i_2_n_0 : STD_LOGIC;
  signal x_num_q : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \x_num_q0_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \x_num_q0_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \x_num_q0_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \x_num_q0_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \x_num_q0_carry__0_n_1\ : STD_LOGIC;
  signal \x_num_q0_carry__0_n_2\ : STD_LOGIC;
  signal \x_num_q0_carry__0_n_3\ : STD_LOGIC;
  signal \x_num_q0_carry__0_n_4\ : STD_LOGIC;
  signal \x_num_q0_carry__0_n_5\ : STD_LOGIC;
  signal \x_num_q0_carry__0_n_6\ : STD_LOGIC;
  signal \x_num_q0_carry__0_n_7\ : STD_LOGIC;
  signal x_num_q0_carry_i_2_n_0 : STD_LOGIC;
  signal x_num_q0_carry_i_3_n_0 : STD_LOGIC;
  signal x_num_q0_carry_i_4_n_0 : STD_LOGIC;
  signal x_num_q0_carry_i_5_n_0 : STD_LOGIC;
  signal x_num_q0_carry_i_6_n_0 : STD_LOGIC;
  signal x_num_q0_carry_i_7_n_0 : STD_LOGIC;
  signal x_num_q0_carry_n_0 : STD_LOGIC;
  signal x_num_q0_carry_n_1 : STD_LOGIC;
  signal x_num_q0_carry_n_2 : STD_LOGIC;
  signal x_num_q0_carry_n_3 : STD_LOGIC;
  signal x_num_q0_carry_n_4 : STD_LOGIC;
  signal x_num_q0_carry_n_5 : STD_LOGIC;
  signal x_num_q0_carry_n_6 : STD_LOGIC;
  signal x_num_q0_carry_n_7 : STD_LOGIC;
  signal \NLW_num_of_read_reg[15]_i_4_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_num_of_read_reg[15]_i_4_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_x_num_q0_carry__0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_sequential_state[0]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \FSM_sequential_state[2]_i_10\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \FSM_sequential_state[2]_i_11\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \FSM_sequential_state[2]_i_12\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \FSM_sequential_state[2]_i_13\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \FSM_sequential_state[2]_i_2\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \FSM_sequential_state[2]_i_3\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \FSM_sequential_state[2]_i_7\ : label is "soft_lutpair6";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[0]\ : label is "READ_STAT_DATA_Rx:001,INPUT_DATA:011,TRANSMITTING:101,INPUT_ADDR:010,READ_STAT_ADDR_Rx:000,READ_STAT_DATA:111,READ_STAT_ADDR:110,IDLE:100";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[1]\ : label is "READ_STAT_DATA_Rx:001,INPUT_DATA:011,TRANSMITTING:101,INPUT_ADDR:010,READ_STAT_ADDR_Rx:000,READ_STAT_DATA:111,READ_STAT_ADDR:110,IDLE:100";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[2]\ : label is "READ_STAT_DATA_Rx:001,INPUT_DATA:011,TRANSMITTING:101,INPUT_ADDR:010,READ_STAT_ADDR_Rx:000,READ_STAT_DATA:111,READ_STAT_ADDR:110,IDLE:100";
  attribute SOFT_HLUTNM of concat_i_1 : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \num_of_read[0]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \num_of_read[10]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \num_of_read[11]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \num_of_read[12]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \num_of_read[13]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \num_of_read[14]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \num_of_read[15]_i_3\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \num_of_read[1]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \num_of_read[2]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \num_of_read[3]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \num_of_read[4]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \num_of_read[5]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \num_of_read[6]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \num_of_read[7]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \num_of_read[8]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \num_of_read[9]_i_1\ : label is "soft_lutpair13";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \num_of_read_reg[12]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \num_of_read_reg[15]_i_4\ : label is 35;
  attribute ADDER_THRESHOLD of \num_of_read_reg[4]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \num_of_read_reg[8]_i_2\ : label is 35;
  attribute SOFT_HLUTNM of \uart_araddr[3]_INST_0\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of uart_arvalid_INST_0 : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of uart_bready_INST_0 : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of uart_rready_INST_0 : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of uart_wvalid_INST_0 : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of uart_wvalid_INST_0_i_1 : label is "soft_lutpair2";
  attribute ADDER_THRESHOLD of x_num_q0_carry : label is 35;
  attribute ADDER_THRESHOLD of \x_num_q0_carry__0\ : label is 35;
  attribute SOFT_HLUTNM of x_num_q0_carry_i_6 : label is "soft_lutpair8";
begin
\FSM_sequential_state[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00FFF700"
    )
        port map (
      I0 => state(2),
      I1 => state(1),
      I2 => uart_arready,
      I3 => \FSM_sequential_state[2]_i_5_n_0\,
      I4 => state(0),
      O => \FSM_sequential_state[0]_i_1_n_0\
    );
\FSM_sequential_state[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EBABFFFFEAEA0000"
    )
        port map (
      I0 => \FSM_sequential_state[1]_i_2_n_0\,
      I1 => state(2),
      I2 => state(0),
      I3 => uart_rdata(1),
      I4 => \FSM_sequential_state[2]_i_5_n_0\,
      I5 => state(1),
      O => \FSM_sequential_state[1]_i_1_n_0\
    );
\FSM_sequential_state[1]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FC02FC02FF000000"
    )
        port map (
      I0 => uart_rdata(0),
      I1 => uart_rresp(0),
      I2 => uart_rresp(1),
      I3 => state(1),
      I4 => uart_arready,
      I5 => state(0),
      O => \FSM_sequential_state[1]_i_2_n_0\
    );
\FSM_sequential_state[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFAEFFFFAEAE0000"
    )
        port map (
      I0 => \FSM_sequential_state[2]_i_2_n_0\,
      I1 => \FSM_sequential_state[2]_i_3_n_0\,
      I2 => \FSM_sequential_state[2]_i_4_n_0\,
      I3 => state(0),
      I4 => \FSM_sequential_state[2]_i_5_n_0\,
      I5 => state(2),
      O => \FSM_sequential_state[2]_i_1_n_0\
    );
\FSM_sequential_state[2]_i_10\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4404"
    )
        port map (
      I0 => state(0),
      I1 => uart_arready,
      I2 => state(2),
      I3 => state(1),
      O => \FSM_sequential_state[2]_i_10_n_0\
    );
\FSM_sequential_state[2]_i_11\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00004000"
    )
        port map (
      I0 => state(0),
      I1 => uart_awready,
      I2 => uart_wready,
      I3 => state(2),
      I4 => state(1),
      O => \FSM_sequential_state[2]_i_11_n_0\
    );
\FSM_sequential_state[2]_i_12\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => x_num_q(1),
      I1 => x_num_q(0),
      I2 => x_num_q(3),
      I3 => x_num_q(2),
      O => \FSM_sequential_state[2]_i_12_n_0\
    );
\FSM_sequential_state[2]_i_13\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8808"
    )
        port map (
      I0 => uart_rvalid,
      I1 => state(0),
      I2 => state(2),
      I3 => state(1),
      O => \FSM_sequential_state[2]_i_13_n_0\
    );
\FSM_sequential_state[2]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8C"
    )
        port map (
      I0 => uart_arready,
      I1 => state(2),
      I2 => state(1),
      O => \FSM_sequential_state[2]_i_2_n_0\
    );
\FSM_sequential_state[2]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00080000"
    )
        port map (
      I0 => state(1),
      I1 => concat,
      I2 => uart_rresp(0),
      I3 => uart_rresp(1),
      I4 => state(0),
      O => \FSM_sequential_state[2]_i_3_n_0\
    );
\FSM_sequential_state[2]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \FSM_sequential_state[2]_i_6_n_0\,
      I1 => \FSM_sequential_state[2]_i_7_n_0\,
      I2 => \FSM_sequential_state[2]_i_8_n_0\,
      I3 => \FSM_sequential_state[2]_i_9_n_0\,
      O => \FSM_sequential_state[2]_i_4_n_0\
    );
\FSM_sequential_state[2]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFDFDFDDD"
    )
        port map (
      I0 => x_num_q0_carry_i_7_n_0,
      I1 => \FSM_sequential_state[2]_i_10_n_0\,
      I2 => \FSM_sequential_state[2]_i_11_n_0\,
      I3 => uart_wvalid_INST_0_i_2_n_0,
      I4 => \FSM_sequential_state[2]_i_12_n_0\,
      I5 => \FSM_sequential_state[2]_i_13_n_0\,
      O => \FSM_sequential_state[2]_i_5_n_0\
    );
\FSM_sequential_state[2]_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"DFFF"
    )
        port map (
      I0 => num_of_read(4),
      I1 => num_of_read(5),
      I2 => num_of_read(7),
      I3 => num_of_read(6),
      O => \FSM_sequential_state[2]_i_6_n_0\
    );
\FSM_sequential_state[2]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFDF"
    )
        port map (
      I0 => num_of_read(0),
      I1 => num_of_read(1),
      I2 => num_of_read(2),
      I3 => num_of_read(3),
      O => \FSM_sequential_state[2]_i_7_n_0\
    );
\FSM_sequential_state[2]_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => num_of_read(13),
      I1 => num_of_read(12),
      I2 => num_of_read(15),
      I3 => num_of_read(14),
      O => \FSM_sequential_state[2]_i_8_n_0\
    );
\FSM_sequential_state[2]_i_9\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => num_of_read(9),
      I1 => num_of_read(8),
      I2 => num_of_read(11),
      I3 => num_of_read(10),
      O => \FSM_sequential_state[2]_i_9_n_0\
    );
\FSM_sequential_state_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \FSM_sequential_state[0]_i_1_n_0\,
      Q => state(0),
      R => reset
    );
\FSM_sequential_state_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \FSM_sequential_state[1]_i_1_n_0\,
      Q => state(1),
      R => reset
    );
\FSM_sequential_state_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \FSM_sequential_state[2]_i_1_n_0\,
      Q => state(2),
      R => reset
    );
Tx_concat_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFBFFFF00040000"
    )
        port map (
      I0 => x_num_q0_carry_i_6_n_0,
      I1 => state(0),
      I2 => uart_bresp(1),
      I3 => uart_bresp(0),
      I4 => uart_bvalid,
      I5 => Tx_concat,
      O => Tx_concat_i_1_n_0
    );
Tx_concat_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => Tx_concat_i_1_n_0,
      Q => Tx_concat,
      R => reset
    );
concat_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FF7F0080"
    )
        port map (
      I0 => \num_of_read[15]_i_3_n_0\,
      I1 => uart_rvalid,
      I2 => state(1),
      I3 => state(2),
      I4 => concat,
      O => concat_i_1_n_0
    );
concat_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => concat_i_1_n_0,
      Q => concat,
      R => reset
    );
\num_of_read[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => num_of_read(0),
      O => \num_of_read[0]_i_1_n_0\
    );
\num_of_read[10]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state[2]_i_4_n_0\,
      I1 => \num_of_read_reg[12]_i_2_n_6\,
      O => \num_of_read[10]_i_1_n_0\
    );
\num_of_read[11]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state[2]_i_4_n_0\,
      I1 => \num_of_read_reg[12]_i_2_n_5\,
      O => \num_of_read[11]_i_1_n_0\
    );
\num_of_read[12]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state[2]_i_4_n_0\,
      I1 => \num_of_read_reg[12]_i_2_n_4\,
      O => \num_of_read[12]_i_1_n_0\
    );
\num_of_read[13]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state[2]_i_4_n_0\,
      I1 => \num_of_read_reg[15]_i_4_n_7\,
      O => \num_of_read[13]_i_1_n_0\
    );
\num_of_read[14]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state[2]_i_4_n_0\,
      I1 => \num_of_read_reg[15]_i_4_n_6\,
      O => \num_of_read[14]_i_1_n_0\
    );
\num_of_read[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00800000"
    )
        port map (
      I0 => \num_of_read[15]_i_3_n_0\,
      I1 => uart_rvalid,
      I2 => state(1),
      I3 => state(2),
      I4 => concat,
      O => next_num_of_read
    );
\num_of_read[15]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state[2]_i_4_n_0\,
      I1 => \num_of_read_reg[15]_i_4_n_5\,
      O => \num_of_read[15]_i_2_n_0\
    );
\num_of_read[15]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"02"
    )
        port map (
      I0 => state(0),
      I1 => uart_rresp(1),
      I2 => uart_rresp(0),
      O => \num_of_read[15]_i_3_n_0\
    );
\num_of_read[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state[2]_i_4_n_0\,
      I1 => \num_of_read_reg[4]_i_2_n_7\,
      O => \num_of_read[1]_i_1_n_0\
    );
\num_of_read[2]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state[2]_i_4_n_0\,
      I1 => \num_of_read_reg[4]_i_2_n_6\,
      O => \num_of_read[2]_i_1_n_0\
    );
\num_of_read[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state[2]_i_4_n_0\,
      I1 => \num_of_read_reg[4]_i_2_n_5\,
      O => \num_of_read[3]_i_1_n_0\
    );
\num_of_read[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state[2]_i_4_n_0\,
      I1 => \num_of_read_reg[4]_i_2_n_4\,
      O => \num_of_read[4]_i_1_n_0\
    );
\num_of_read[5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state[2]_i_4_n_0\,
      I1 => \num_of_read_reg[8]_i_2_n_7\,
      O => \num_of_read[5]_i_1_n_0\
    );
\num_of_read[6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state[2]_i_4_n_0\,
      I1 => \num_of_read_reg[8]_i_2_n_6\,
      O => \num_of_read[6]_i_1_n_0\
    );
\num_of_read[7]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state[2]_i_4_n_0\,
      I1 => \num_of_read_reg[8]_i_2_n_5\,
      O => \num_of_read[7]_i_1_n_0\
    );
\num_of_read[8]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state[2]_i_4_n_0\,
      I1 => \num_of_read_reg[8]_i_2_n_4\,
      O => \num_of_read[8]_i_1_n_0\
    );
\num_of_read[9]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_sequential_state[2]_i_4_n_0\,
      I1 => \num_of_read_reg[12]_i_2_n_7\,
      O => \num_of_read[9]_i_1_n_0\
    );
\num_of_read_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => next_num_of_read,
      D => \num_of_read[0]_i_1_n_0\,
      Q => num_of_read(0),
      R => reset
    );
\num_of_read_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => next_num_of_read,
      D => \num_of_read[10]_i_1_n_0\,
      Q => num_of_read(10),
      R => reset
    );
\num_of_read_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => next_num_of_read,
      D => \num_of_read[11]_i_1_n_0\,
      Q => num_of_read(11),
      R => reset
    );
\num_of_read_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => next_num_of_read,
      D => \num_of_read[12]_i_1_n_0\,
      Q => num_of_read(12),
      R => reset
    );
\num_of_read_reg[12]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \num_of_read_reg[8]_i_2_n_0\,
      CO(3) => \num_of_read_reg[12]_i_2_n_0\,
      CO(2) => \num_of_read_reg[12]_i_2_n_1\,
      CO(1) => \num_of_read_reg[12]_i_2_n_2\,
      CO(0) => \num_of_read_reg[12]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \num_of_read_reg[12]_i_2_n_4\,
      O(2) => \num_of_read_reg[12]_i_2_n_5\,
      O(1) => \num_of_read_reg[12]_i_2_n_6\,
      O(0) => \num_of_read_reg[12]_i_2_n_7\,
      S(3 downto 0) => num_of_read(12 downto 9)
    );
\num_of_read_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => next_num_of_read,
      D => \num_of_read[13]_i_1_n_0\,
      Q => num_of_read(13),
      R => reset
    );
\num_of_read_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => next_num_of_read,
      D => \num_of_read[14]_i_1_n_0\,
      Q => num_of_read(14),
      R => reset
    );
\num_of_read_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => next_num_of_read,
      D => \num_of_read[15]_i_2_n_0\,
      Q => num_of_read(15),
      R => reset
    );
\num_of_read_reg[15]_i_4\: unisim.vcomponents.CARRY4
     port map (
      CI => \num_of_read_reg[12]_i_2_n_0\,
      CO(3 downto 2) => \NLW_num_of_read_reg[15]_i_4_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \num_of_read_reg[15]_i_4_n_2\,
      CO(0) => \num_of_read_reg[15]_i_4_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \NLW_num_of_read_reg[15]_i_4_O_UNCONNECTED\(3),
      O(2) => \num_of_read_reg[15]_i_4_n_5\,
      O(1) => \num_of_read_reg[15]_i_4_n_6\,
      O(0) => \num_of_read_reg[15]_i_4_n_7\,
      S(3) => '0',
      S(2 downto 0) => num_of_read(15 downto 13)
    );
\num_of_read_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => next_num_of_read,
      D => \num_of_read[1]_i_1_n_0\,
      Q => num_of_read(1),
      R => reset
    );
\num_of_read_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => next_num_of_read,
      D => \num_of_read[2]_i_1_n_0\,
      Q => num_of_read(2),
      R => reset
    );
\num_of_read_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => next_num_of_read,
      D => \num_of_read[3]_i_1_n_0\,
      Q => num_of_read(3),
      R => reset
    );
\num_of_read_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => next_num_of_read,
      D => \num_of_read[4]_i_1_n_0\,
      Q => num_of_read(4),
      R => reset
    );
\num_of_read_reg[4]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \num_of_read_reg[4]_i_2_n_0\,
      CO(2) => \num_of_read_reg[4]_i_2_n_1\,
      CO(1) => \num_of_read_reg[4]_i_2_n_2\,
      CO(0) => \num_of_read_reg[4]_i_2_n_3\,
      CYINIT => num_of_read(0),
      DI(3 downto 0) => B"0000",
      O(3) => \num_of_read_reg[4]_i_2_n_4\,
      O(2) => \num_of_read_reg[4]_i_2_n_5\,
      O(1) => \num_of_read_reg[4]_i_2_n_6\,
      O(0) => \num_of_read_reg[4]_i_2_n_7\,
      S(3 downto 0) => num_of_read(4 downto 1)
    );
\num_of_read_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => next_num_of_read,
      D => \num_of_read[5]_i_1_n_0\,
      Q => num_of_read(5),
      R => reset
    );
\num_of_read_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => next_num_of_read,
      D => \num_of_read[6]_i_1_n_0\,
      Q => num_of_read(6),
      R => reset
    );
\num_of_read_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => next_num_of_read,
      D => \num_of_read[7]_i_1_n_0\,
      Q => num_of_read(7),
      R => reset
    );
\num_of_read_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => next_num_of_read,
      D => \num_of_read[8]_i_1_n_0\,
      Q => num_of_read(8),
      R => reset
    );
\num_of_read_reg[8]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \num_of_read_reg[4]_i_2_n_0\,
      CO(3) => \num_of_read_reg[8]_i_2_n_0\,
      CO(2) => \num_of_read_reg[8]_i_2_n_1\,
      CO(1) => \num_of_read_reg[8]_i_2_n_2\,
      CO(0) => \num_of_read_reg[8]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \num_of_read_reg[8]_i_2_n_4\,
      O(2) => \num_of_read_reg[8]_i_2_n_5\,
      O(1) => \num_of_read_reg[8]_i_2_n_6\,
      O(0) => \num_of_read_reg[8]_i_2_n_7\,
      S(3 downto 0) => num_of_read(8 downto 5)
    );
\num_of_read_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => next_num_of_read,
      D => \num_of_read[9]_i_1_n_0\,
      Q => num_of_read(9),
      R => reset
    );
\uart_araddr[3]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => state(2),
      I1 => state(1),
      O => uart_araddr(0)
    );
uart_arvalid_INST_0: unisim.vcomponents.LUT3
    generic map(
      INIT => X"0D"
    )
        port map (
      I0 => state(2),
      I1 => state(1),
      I2 => state(0),
      O => uart_arvalid
    );
uart_bready_INST_0: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => state(2),
      I1 => state(1),
      O => uart_awvalid
    );
uart_rready_INST_0: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D0"
    )
        port map (
      I0 => state(2),
      I1 => state(1),
      I2 => state(0),
      O => uart_rready
    );
uart_wvalid_INST_0: unisim.vcomponents.LUT3
    generic map(
      INIT => X"08"
    )
        port map (
      I0 => uart_wvalid_INST_0_i_1_n_0,
      I1 => state(2),
      I2 => state(1),
      O => uart_wvalid
    );
uart_wvalid_INST_0_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => x_num_q(2),
      I1 => x_num_q(3),
      I2 => x_num_q(0),
      I3 => x_num_q(1),
      I4 => uart_wvalid_INST_0_i_2_n_0,
      O => uart_wvalid_INST_0_i_1_n_0
    );
uart_wvalid_INST_0_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => x_num_q(5),
      I1 => x_num_q(4),
      I2 => x_num_q(7),
      I3 => x_num_q(6),
      O => uart_wvalid_INST_0_i_2_n_0
    );
x_num_q0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => x_num_q0_carry_n_0,
      CO(2) => x_num_q0_carry_n_1,
      CO(1) => x_num_q0_carry_n_2,
      CO(0) => x_num_q0_carry_n_3,
      CYINIT => '0',
      DI(3 downto 2) => x_num_q(2 downto 1),
      DI(1) => data0,
      DI(0) => x_num_q(0),
      O(3) => x_num_q0_carry_n_4,
      O(2) => x_num_q0_carry_n_5,
      O(1) => x_num_q0_carry_n_6,
      O(0) => x_num_q0_carry_n_7,
      S(3) => x_num_q0_carry_i_2_n_0,
      S(2) => x_num_q0_carry_i_3_n_0,
      S(1) => x_num_q0_carry_i_4_n_0,
      S(0) => x_num_q0_carry_i_5_n_0
    );
\x_num_q0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => x_num_q0_carry_n_0,
      CO(3) => \NLW_x_num_q0_carry__0_CO_UNCONNECTED\(3),
      CO(2) => \x_num_q0_carry__0_n_1\,
      CO(1) => \x_num_q0_carry__0_n_2\,
      CO(0) => \x_num_q0_carry__0_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2 downto 0) => x_num_q(5 downto 3),
      O(3) => \x_num_q0_carry__0_n_4\,
      O(2) => \x_num_q0_carry__0_n_5\,
      O(1) => \x_num_q0_carry__0_n_6\,
      O(0) => \x_num_q0_carry__0_n_7\,
      S(3) => \x_num_q0_carry__0_i_1_n_0\,
      S(2) => \x_num_q0_carry__0_i_2_n_0\,
      S(1) => \x_num_q0_carry__0_i_3_n_0\,
      S(0) => \x_num_q0_carry__0_i_4_n_0\
    );
\x_num_q0_carry__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => x_num_q(7),
      I1 => x_num_q(6),
      O => \x_num_q0_carry__0_i_1_n_0\
    );
\x_num_q0_carry__0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => x_num_q(5),
      I1 => x_num_q(6),
      O => \x_num_q0_carry__0_i_2_n_0\
    );
\x_num_q0_carry__0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => x_num_q(4),
      I1 => x_num_q(5),
      O => \x_num_q0_carry__0_i_3_n_0\
    );
\x_num_q0_carry__0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => x_num_q(3),
      I1 => x_num_q(4),
      O => \x_num_q0_carry__0_i_4_n_0\
    );
x_num_q0_carry_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFBFFFFFFFFFFFF"
    )
        port map (
      I0 => x_num_q0_carry_i_6_n_0,
      I1 => state(0),
      I2 => uart_bresp(1),
      I3 => uart_bresp(0),
      I4 => uart_bvalid,
      I5 => Tx_concat,
      O => data0
    );
x_num_q0_carry_i_2: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => x_num_q(2),
      I1 => x_num_q(3),
      O => x_num_q0_carry_i_2_n_0
    );
x_num_q0_carry_i_3: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => x_num_q(1),
      I1 => x_num_q(2),
      O => x_num_q0_carry_i_3_n_0
    );
x_num_q0_carry_i_4: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D2"
    )
        port map (
      I0 => Tx_concat,
      I1 => x_num_q0_carry_i_7_n_0,
      I2 => x_num_q(1),
      O => x_num_q0_carry_i_4_n_0
    );
x_num_q0_carry_i_5: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D2"
    )
        port map (
      I0 => Tx_concat,
      I1 => x_num_q0_carry_i_7_n_0,
      I2 => x_num_q(0),
      O => x_num_q0_carry_i_5_n_0
    );
x_num_q0_carry_i_6: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => state(1),
      I1 => state(2),
      O => x_num_q0_carry_i_6_n_0
    );
x_num_q0_carry_i_7: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFDFFFFFFFFFF"
    )
        port map (
      I0 => uart_bvalid,
      I1 => uart_bresp(0),
      I2 => uart_bresp(1),
      I3 => state(0),
      I4 => state(1),
      I5 => state(2),
      O => x_num_q0_carry_i_7_n_0
    );
\x_num_q_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => x_num_q0_carry_n_7,
      Q => x_num_q(0),
      R => reset
    );
\x_num_q_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => x_num_q0_carry_n_6,
      Q => x_num_q(1),
      R => reset
    );
\x_num_q_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => x_num_q0_carry_n_5,
      Q => x_num_q(2),
      R => reset
    );
\x_num_q_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => x_num_q0_carry_n_4,
      Q => x_num_q(3),
      R => reset
    );
\x_num_q_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \x_num_q0_carry__0_n_7\,
      Q => x_num_q(4),
      R => reset
    );
\x_num_q_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \x_num_q0_carry__0_n_6\,
      Q => x_num_q(5),
      R => reset
    );
\x_num_q_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \x_num_q0_carry__0_n_5\,
      Q => x_num_q(6),
      R => reset
    );
\x_num_q_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \x_num_q0_carry__0_n_4\,
      Q => x_num_q(7),
      R => reset
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  port (
    uart_araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    uart_arready : in STD_LOGIC;
    uart_arvalid : out STD_LOGIC;
    uart_awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    uart_awready : in STD_LOGIC;
    uart_awvalid : out STD_LOGIC;
    uart_bready : out STD_LOGIC;
    uart_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    uart_bvalid : in STD_LOGIC;
    uart_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    uart_rready : out STD_LOGIC;
    uart_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    uart_rvalid : in STD_LOGIC;
    uart_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    uart_wready : in STD_LOGIC;
    uart_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    uart_wvalid : out STD_LOGIC;
    clk : in STD_LOGIC;
    reset : in STD_LOGIC;
    reset_n : out STD_LOGIC;
    mig_awid : out STD_LOGIC_VECTOR ( 3 downto 0 );
    mig_awaddr : out STD_LOGIC_VECTOR ( 27 downto 0 );
    mig_awlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    mig_awsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    mig_awburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    mig_awlock : out STD_LOGIC;
    mig_awcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    mig_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    mig_awqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    mig_awvalid : out STD_LOGIC;
    mig_awready : in STD_LOGIC;
    mig_wdata : out STD_LOGIC_VECTOR ( 127 downto 0 );
    mig_wstrb : out STD_LOGIC_VECTOR ( 15 downto 0 );
    mig_wlast : out STD_LOGIC;
    mig_wvalid : out STD_LOGIC;
    mig_wready : in STD_LOGIC;
    mig_bready : out STD_LOGIC;
    mig_bid : in STD_LOGIC_VECTOR ( 3 downto 0 );
    mig_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    mig_bvalid : in STD_LOGIC;
    mig_arid : out STD_LOGIC_VECTOR ( 3 downto 0 );
    mig_araddr : out STD_LOGIC_VECTOR ( 27 downto 0 );
    mig_arlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    mig_arsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    mig_arburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    mig_arlock : out STD_LOGIC;
    mig_arcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    mig_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    mig_arvalid : out STD_LOGIC;
    mig_rready : out STD_LOGIC;
    mig_arready : in STD_LOGIC;
    mig_rid : in STD_LOGIC_VECTOR ( 3 downto 0 );
    mig_rdata : in STD_LOGIC_VECTOR ( 127 downto 0 );
    mig_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    mig_rlast : in STD_LOGIC;
    mig_rvalid : in STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "design_1_axi_core_mig_0_0,axi_core_mig,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "axi_core_mig,Vivado 2023.2";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  signal \<const0>\ : STD_LOGIC;
  signal \<const1>\ : STD_LOGIC;
  signal \^uart_araddr\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \^uart_awvalid\ : STD_LOGIC;
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, ASSOCIATED_BUSIF mig:uart, ASSOCIATED_RESET reset, FREQ_HZ 81247969, FREQ_TOLERANCE_HZ 0, PHASE 0, CLK_DOMAIN design_1_mig_7series_0_0_ui_clk, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of mig_arlock : signal is "xilinx.com:interface:aximm:1.0 mig ARLOCK";
  attribute X_INTERFACE_INFO of mig_arready : signal is "xilinx.com:interface:aximm:1.0 mig ARREADY";
  attribute X_INTERFACE_INFO of mig_arvalid : signal is "xilinx.com:interface:aximm:1.0 mig ARVALID";
  attribute X_INTERFACE_INFO of mig_awlock : signal is "xilinx.com:interface:aximm:1.0 mig AWLOCK";
  attribute X_INTERFACE_INFO of mig_awready : signal is "xilinx.com:interface:aximm:1.0 mig AWREADY";
  attribute X_INTERFACE_INFO of mig_awvalid : signal is "xilinx.com:interface:aximm:1.0 mig AWVALID";
  attribute X_INTERFACE_INFO of mig_bready : signal is "xilinx.com:interface:aximm:1.0 mig BREADY";
  attribute X_INTERFACE_INFO of mig_bvalid : signal is "xilinx.com:interface:aximm:1.0 mig BVALID";
  attribute X_INTERFACE_INFO of mig_rlast : signal is "xilinx.com:interface:aximm:1.0 mig RLAST";
  attribute X_INTERFACE_INFO of mig_rready : signal is "xilinx.com:interface:aximm:1.0 mig RREADY";
  attribute X_INTERFACE_INFO of mig_rvalid : signal is "xilinx.com:interface:aximm:1.0 mig RVALID";
  attribute X_INTERFACE_PARAMETER of mig_rvalid : signal is "XIL_INTERFACENAME mig, DATA_WIDTH 128, PROTOCOL AXI4, FREQ_HZ 81247969, ID_WIDTH 4, ADDR_WIDTH 28, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 2, NUM_WRITE_OUTSTANDING 2, MAX_BURST_LENGTH 256, PHASE 0, CLK_DOMAIN design_1_mig_7series_0_0_ui_clk, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of mig_wlast : signal is "xilinx.com:interface:aximm:1.0 mig WLAST";
  attribute X_INTERFACE_INFO of mig_wready : signal is "xilinx.com:interface:aximm:1.0 mig WREADY";
  attribute X_INTERFACE_INFO of mig_wvalid : signal is "xilinx.com:interface:aximm:1.0 mig WVALID";
  attribute X_INTERFACE_INFO of reset : signal is "xilinx.com:signal:reset:1.0 reset RST";
  attribute X_INTERFACE_PARAMETER of reset : signal is "XIL_INTERFACENAME reset, POLARITY ACTIVE_HIGH, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of reset_n : signal is "xilinx.com:signal:reset:1.0 reset_n RST";
  attribute X_INTERFACE_PARAMETER of reset_n : signal is "XIL_INTERFACENAME reset_n, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of uart_arready : signal is "xilinx.com:interface:aximm:1.0 uart ARREADY";
  attribute X_INTERFACE_INFO of uart_arvalid : signal is "xilinx.com:interface:aximm:1.0 uart ARVALID";
  attribute X_INTERFACE_INFO of uart_awready : signal is "xilinx.com:interface:aximm:1.0 uart AWREADY";
  attribute X_INTERFACE_INFO of uart_awvalid : signal is "xilinx.com:interface:aximm:1.0 uart AWVALID";
  attribute X_INTERFACE_INFO of uart_bready : signal is "xilinx.com:interface:aximm:1.0 uart BREADY";
  attribute X_INTERFACE_INFO of uart_bvalid : signal is "xilinx.com:interface:aximm:1.0 uart BVALID";
  attribute X_INTERFACE_INFO of uart_rready : signal is "xilinx.com:interface:aximm:1.0 uart RREADY";
  attribute X_INTERFACE_INFO of uart_rvalid : signal is "xilinx.com:interface:aximm:1.0 uart RVALID";
  attribute X_INTERFACE_INFO of uart_wready : signal is "xilinx.com:interface:aximm:1.0 uart WREADY";
  attribute X_INTERFACE_INFO of uart_wvalid : signal is "xilinx.com:interface:aximm:1.0 uart WVALID";
  attribute X_INTERFACE_PARAMETER of uart_wvalid : signal is "XIL_INTERFACENAME uart, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 81247969, ID_WIDTH 0, ADDR_WIDTH 32, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 0, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0, CLK_DOMAIN design_1_mig_7series_0_0_ui_clk, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of mig_araddr : signal is "xilinx.com:interface:aximm:1.0 mig ARADDR";
  attribute X_INTERFACE_INFO of mig_arburst : signal is "xilinx.com:interface:aximm:1.0 mig ARBURST";
  attribute X_INTERFACE_INFO of mig_arcache : signal is "xilinx.com:interface:aximm:1.0 mig ARCACHE";
  attribute X_INTERFACE_INFO of mig_arid : signal is "xilinx.com:interface:aximm:1.0 mig ARID";
  attribute X_INTERFACE_INFO of mig_arlen : signal is "xilinx.com:interface:aximm:1.0 mig ARLEN";
  attribute X_INTERFACE_INFO of mig_arprot : signal is "xilinx.com:interface:aximm:1.0 mig ARPROT";
  attribute X_INTERFACE_INFO of mig_arsize : signal is "xilinx.com:interface:aximm:1.0 mig ARSIZE";
  attribute X_INTERFACE_INFO of mig_awaddr : signal is "xilinx.com:interface:aximm:1.0 mig AWADDR";
  attribute X_INTERFACE_INFO of mig_awburst : signal is "xilinx.com:interface:aximm:1.0 mig AWBURST";
  attribute X_INTERFACE_INFO of mig_awcache : signal is "xilinx.com:interface:aximm:1.0 mig AWCACHE";
  attribute X_INTERFACE_INFO of mig_awid : signal is "xilinx.com:interface:aximm:1.0 mig AWID";
  attribute X_INTERFACE_INFO of mig_awlen : signal is "xilinx.com:interface:aximm:1.0 mig AWLEN";
  attribute X_INTERFACE_INFO of mig_awprot : signal is "xilinx.com:interface:aximm:1.0 mig AWPROT";
  attribute X_INTERFACE_INFO of mig_awqos : signal is "xilinx.com:interface:aximm:1.0 mig AWQOS";
  attribute X_INTERFACE_INFO of mig_awsize : signal is "xilinx.com:interface:aximm:1.0 mig AWSIZE";
  attribute X_INTERFACE_INFO of mig_bid : signal is "xilinx.com:interface:aximm:1.0 mig BID";
  attribute X_INTERFACE_INFO of mig_bresp : signal is "xilinx.com:interface:aximm:1.0 mig BRESP";
  attribute X_INTERFACE_INFO of mig_rdata : signal is "xilinx.com:interface:aximm:1.0 mig RDATA";
  attribute X_INTERFACE_INFO of mig_rid : signal is "xilinx.com:interface:aximm:1.0 mig RID";
  attribute X_INTERFACE_INFO of mig_rresp : signal is "xilinx.com:interface:aximm:1.0 mig RRESP";
  attribute X_INTERFACE_INFO of mig_wdata : signal is "xilinx.com:interface:aximm:1.0 mig WDATA";
  attribute X_INTERFACE_INFO of mig_wstrb : signal is "xilinx.com:interface:aximm:1.0 mig WSTRB";
  attribute X_INTERFACE_INFO of uart_araddr : signal is "xilinx.com:interface:aximm:1.0 uart ARADDR";
  attribute X_INTERFACE_INFO of uart_awaddr : signal is "xilinx.com:interface:aximm:1.0 uart AWADDR";
  attribute X_INTERFACE_INFO of uart_bresp : signal is "xilinx.com:interface:aximm:1.0 uart BRESP";
  attribute X_INTERFACE_INFO of uart_rdata : signal is "xilinx.com:interface:aximm:1.0 uart RDATA";
  attribute X_INTERFACE_INFO of uart_rresp : signal is "xilinx.com:interface:aximm:1.0 uart RRESP";
  attribute X_INTERFACE_INFO of uart_wdata : signal is "xilinx.com:interface:aximm:1.0 uart WDATA";
  attribute X_INTERFACE_INFO of uart_wstrb : signal is "xilinx.com:interface:aximm:1.0 uart WSTRB";
begin
  mig_araddr(27) <= \<const0>\;
  mig_araddr(26) <= \<const0>\;
  mig_araddr(25) <= \<const0>\;
  mig_araddr(24) <= \<const0>\;
  mig_araddr(23) <= \<const0>\;
  mig_araddr(22) <= \<const0>\;
  mig_araddr(21) <= \<const0>\;
  mig_araddr(20) <= \<const0>\;
  mig_araddr(19) <= \<const0>\;
  mig_araddr(18) <= \<const0>\;
  mig_araddr(17) <= \<const0>\;
  mig_araddr(16) <= \<const0>\;
  mig_araddr(15) <= \<const0>\;
  mig_araddr(14) <= \<const0>\;
  mig_araddr(13) <= \<const0>\;
  mig_araddr(12) <= \<const0>\;
  mig_araddr(11) <= \<const0>\;
  mig_araddr(10) <= \<const0>\;
  mig_araddr(9) <= \<const0>\;
  mig_araddr(8) <= \<const0>\;
  mig_araddr(7) <= \<const0>\;
  mig_araddr(6) <= \<const0>\;
  mig_araddr(5) <= \<const0>\;
  mig_araddr(4) <= \<const0>\;
  mig_araddr(3) <= \<const0>\;
  mig_araddr(2) <= \<const0>\;
  mig_araddr(1) <= \<const0>\;
  mig_araddr(0) <= \<const0>\;
  mig_arburst(1) <= \<const0>\;
  mig_arburst(0) <= \<const1>\;
  mig_arcache(3) <= \<const1>\;
  mig_arcache(2) <= \<const1>\;
  mig_arcache(1) <= \<const1>\;
  mig_arcache(0) <= \<const1>\;
  mig_arid(3) <= \<const0>\;
  mig_arid(2) <= \<const0>\;
  mig_arid(1) <= \<const0>\;
  mig_arid(0) <= \<const0>\;
  mig_arlen(7) <= \<const0>\;
  mig_arlen(6) <= \<const0>\;
  mig_arlen(5) <= \<const0>\;
  mig_arlen(4) <= \<const0>\;
  mig_arlen(3) <= \<const0>\;
  mig_arlen(2) <= \<const1>\;
  mig_arlen(1) <= \<const0>\;
  mig_arlen(0) <= \<const0>\;
  mig_arlock <= \<const0>\;
  mig_arprot(2) <= \<const0>\;
  mig_arprot(1) <= \<const0>\;
  mig_arprot(0) <= \<const0>\;
  mig_arsize(2) <= \<const0>\;
  mig_arsize(1) <= \<const0>\;
  mig_arsize(0) <= \<const1>\;
  mig_arvalid <= \<const0>\;
  mig_awaddr(27) <= \<const0>\;
  mig_awaddr(26) <= \<const0>\;
  mig_awaddr(25) <= \<const0>\;
  mig_awaddr(24) <= \<const0>\;
  mig_awaddr(23) <= \<const0>\;
  mig_awaddr(22) <= \<const0>\;
  mig_awaddr(21) <= \<const0>\;
  mig_awaddr(20) <= \<const0>\;
  mig_awaddr(19) <= \<const0>\;
  mig_awaddr(18) <= \<const0>\;
  mig_awaddr(17) <= \<const0>\;
  mig_awaddr(16) <= \<const0>\;
  mig_awaddr(15) <= \<const0>\;
  mig_awaddr(14) <= \<const0>\;
  mig_awaddr(13) <= \<const0>\;
  mig_awaddr(12) <= \<const0>\;
  mig_awaddr(11) <= \<const0>\;
  mig_awaddr(10) <= \<const0>\;
  mig_awaddr(9) <= \<const0>\;
  mig_awaddr(8) <= \<const0>\;
  mig_awaddr(7) <= \<const0>\;
  mig_awaddr(6) <= \<const0>\;
  mig_awaddr(5) <= \<const0>\;
  mig_awaddr(4) <= \<const0>\;
  mig_awaddr(3) <= \<const0>\;
  mig_awaddr(2) <= \<const0>\;
  mig_awaddr(1) <= \<const0>\;
  mig_awaddr(0) <= \<const0>\;
  mig_awburst(1) <= \<const0>\;
  mig_awburst(0) <= \<const1>\;
  mig_awcache(3) <= \<const0>\;
  mig_awcache(2) <= \<const0>\;
  mig_awcache(1) <= \<const0>\;
  mig_awcache(0) <= \<const0>\;
  mig_awid(3) <= \<const0>\;
  mig_awid(2) <= \<const0>\;
  mig_awid(1) <= \<const0>\;
  mig_awid(0) <= \<const0>\;
  mig_awlen(7) <= \<const0>\;
  mig_awlen(6) <= \<const0>\;
  mig_awlen(5) <= \<const0>\;
  mig_awlen(4) <= \<const0>\;
  mig_awlen(3) <= \<const0>\;
  mig_awlen(2) <= \<const1>\;
  mig_awlen(1) <= \<const0>\;
  mig_awlen(0) <= \<const0>\;
  mig_awlock <= \<const0>\;
  mig_awprot(2) <= \<const0>\;
  mig_awprot(1) <= \<const0>\;
  mig_awprot(0) <= \<const0>\;
  mig_awqos(3) <= \<const0>\;
  mig_awqos(2) <= \<const0>\;
  mig_awqos(1) <= \<const0>\;
  mig_awqos(0) <= \<const0>\;
  mig_awsize(2) <= \<const0>\;
  mig_awsize(1) <= \<const0>\;
  mig_awsize(0) <= \<const1>\;
  mig_awvalid <= \<const0>\;
  mig_bready <= \<const0>\;
  mig_rready <= \<const0>\;
  mig_wdata(127) <= \<const0>\;
  mig_wdata(126) <= \<const0>\;
  mig_wdata(125) <= \<const0>\;
  mig_wdata(124) <= \<const0>\;
  mig_wdata(123) <= \<const0>\;
  mig_wdata(122) <= \<const0>\;
  mig_wdata(121) <= \<const0>\;
  mig_wdata(120) <= \<const0>\;
  mig_wdata(119) <= \<const0>\;
  mig_wdata(118) <= \<const0>\;
  mig_wdata(117) <= \<const0>\;
  mig_wdata(116) <= \<const0>\;
  mig_wdata(115) <= \<const0>\;
  mig_wdata(114) <= \<const0>\;
  mig_wdata(113) <= \<const0>\;
  mig_wdata(112) <= \<const0>\;
  mig_wdata(111) <= \<const0>\;
  mig_wdata(110) <= \<const0>\;
  mig_wdata(109) <= \<const0>\;
  mig_wdata(108) <= \<const0>\;
  mig_wdata(107) <= \<const0>\;
  mig_wdata(106) <= \<const0>\;
  mig_wdata(105) <= \<const0>\;
  mig_wdata(104) <= \<const0>\;
  mig_wdata(103) <= \<const0>\;
  mig_wdata(102) <= \<const0>\;
  mig_wdata(101) <= \<const0>\;
  mig_wdata(100) <= \<const0>\;
  mig_wdata(99) <= \<const0>\;
  mig_wdata(98) <= \<const0>\;
  mig_wdata(97) <= \<const0>\;
  mig_wdata(96) <= \<const0>\;
  mig_wdata(95) <= \<const0>\;
  mig_wdata(94) <= \<const0>\;
  mig_wdata(93) <= \<const0>\;
  mig_wdata(92) <= \<const0>\;
  mig_wdata(91) <= \<const0>\;
  mig_wdata(90) <= \<const0>\;
  mig_wdata(89) <= \<const0>\;
  mig_wdata(88) <= \<const0>\;
  mig_wdata(87) <= \<const0>\;
  mig_wdata(86) <= \<const0>\;
  mig_wdata(85) <= \<const0>\;
  mig_wdata(84) <= \<const0>\;
  mig_wdata(83) <= \<const0>\;
  mig_wdata(82) <= \<const0>\;
  mig_wdata(81) <= \<const0>\;
  mig_wdata(80) <= \<const0>\;
  mig_wdata(79) <= \<const0>\;
  mig_wdata(78) <= \<const0>\;
  mig_wdata(77) <= \<const0>\;
  mig_wdata(76) <= \<const0>\;
  mig_wdata(75) <= \<const0>\;
  mig_wdata(74) <= \<const0>\;
  mig_wdata(73) <= \<const0>\;
  mig_wdata(72) <= \<const0>\;
  mig_wdata(71) <= \<const0>\;
  mig_wdata(70) <= \<const0>\;
  mig_wdata(69) <= \<const0>\;
  mig_wdata(68) <= \<const0>\;
  mig_wdata(67) <= \<const0>\;
  mig_wdata(66) <= \<const0>\;
  mig_wdata(65) <= \<const0>\;
  mig_wdata(64) <= \<const0>\;
  mig_wdata(63) <= \<const0>\;
  mig_wdata(62) <= \<const0>\;
  mig_wdata(61) <= \<const0>\;
  mig_wdata(60) <= \<const0>\;
  mig_wdata(59) <= \<const0>\;
  mig_wdata(58) <= \<const0>\;
  mig_wdata(57) <= \<const0>\;
  mig_wdata(56) <= \<const0>\;
  mig_wdata(55) <= \<const0>\;
  mig_wdata(54) <= \<const0>\;
  mig_wdata(53) <= \<const0>\;
  mig_wdata(52) <= \<const0>\;
  mig_wdata(51) <= \<const0>\;
  mig_wdata(50) <= \<const0>\;
  mig_wdata(49) <= \<const0>\;
  mig_wdata(48) <= \<const0>\;
  mig_wdata(47) <= \<const0>\;
  mig_wdata(46) <= \<const0>\;
  mig_wdata(45) <= \<const0>\;
  mig_wdata(44) <= \<const0>\;
  mig_wdata(43) <= \<const0>\;
  mig_wdata(42) <= \<const0>\;
  mig_wdata(41) <= \<const0>\;
  mig_wdata(40) <= \<const0>\;
  mig_wdata(39) <= \<const0>\;
  mig_wdata(38) <= \<const0>\;
  mig_wdata(37) <= \<const0>\;
  mig_wdata(36) <= \<const0>\;
  mig_wdata(35) <= \<const0>\;
  mig_wdata(34) <= \<const0>\;
  mig_wdata(33) <= \<const0>\;
  mig_wdata(32) <= \<const0>\;
  mig_wdata(31) <= \<const0>\;
  mig_wdata(30) <= \<const0>\;
  mig_wdata(29) <= \<const0>\;
  mig_wdata(28) <= \<const0>\;
  mig_wdata(27) <= \<const0>\;
  mig_wdata(26) <= \<const0>\;
  mig_wdata(25) <= \<const0>\;
  mig_wdata(24) <= \<const0>\;
  mig_wdata(23) <= \<const0>\;
  mig_wdata(22) <= \<const0>\;
  mig_wdata(21) <= \<const0>\;
  mig_wdata(20) <= \<const0>\;
  mig_wdata(19) <= \<const0>\;
  mig_wdata(18) <= \<const0>\;
  mig_wdata(17) <= \<const0>\;
  mig_wdata(16) <= \<const0>\;
  mig_wdata(15) <= \<const0>\;
  mig_wdata(14) <= \<const0>\;
  mig_wdata(13) <= \<const0>\;
  mig_wdata(12) <= \<const0>\;
  mig_wdata(11) <= \<const0>\;
  mig_wdata(10) <= \<const0>\;
  mig_wdata(9) <= \<const0>\;
  mig_wdata(8) <= \<const0>\;
  mig_wdata(7) <= \<const0>\;
  mig_wdata(6) <= \<const0>\;
  mig_wdata(5) <= \<const0>\;
  mig_wdata(4) <= \<const0>\;
  mig_wdata(3) <= \<const0>\;
  mig_wdata(2) <= \<const0>\;
  mig_wdata(1) <= \<const0>\;
  mig_wdata(0) <= \<const0>\;
  mig_wlast <= \<const0>\;
  mig_wstrb(15) <= \<const1>\;
  mig_wstrb(14) <= \<const1>\;
  mig_wstrb(13) <= \<const1>\;
  mig_wstrb(12) <= \<const1>\;
  mig_wstrb(11) <= \<const1>\;
  mig_wstrb(10) <= \<const1>\;
  mig_wstrb(9) <= \<const1>\;
  mig_wstrb(8) <= \<const1>\;
  mig_wstrb(7) <= \<const1>\;
  mig_wstrb(6) <= \<const1>\;
  mig_wstrb(5) <= \<const1>\;
  mig_wstrb(4) <= \<const1>\;
  mig_wstrb(3) <= \<const1>\;
  mig_wstrb(2) <= \<const1>\;
  mig_wstrb(1) <= \<const1>\;
  mig_wstrb(0) <= \<const1>\;
  mig_wvalid <= \<const0>\;
  reset_n <= \<const0>\;
  uart_araddr(31) <= \<const0>\;
  uart_araddr(30) <= \<const1>\;
  uart_araddr(29) <= \<const0>\;
  uart_araddr(28) <= \<const0>\;
  uart_araddr(27) <= \<const0>\;
  uart_araddr(26) <= \<const0>\;
  uart_araddr(25) <= \<const0>\;
  uart_araddr(24) <= \<const0>\;
  uart_araddr(23) <= \<const0>\;
  uart_araddr(22) <= \<const1>\;
  uart_araddr(21) <= \<const1>\;
  uart_araddr(20) <= \<const0>\;
  uart_araddr(19) <= \<const0>\;
  uart_araddr(18) <= \<const0>\;
  uart_araddr(17) <= \<const0>\;
  uart_araddr(16) <= \<const0>\;
  uart_araddr(15) <= \<const0>\;
  uart_araddr(14) <= \<const0>\;
  uart_araddr(13) <= \<const0>\;
  uart_araddr(12) <= \<const0>\;
  uart_araddr(11) <= \<const0>\;
  uart_araddr(10) <= \<const0>\;
  uart_araddr(9) <= \<const0>\;
  uart_araddr(8) <= \<const0>\;
  uart_araddr(7) <= \<const0>\;
  uart_araddr(6) <= \<const0>\;
  uart_araddr(5) <= \<const0>\;
  uart_araddr(4) <= \<const0>\;
  uart_araddr(3) <= \^uart_araddr\(3);
  uart_araddr(2) <= \<const0>\;
  uart_araddr(1) <= \<const0>\;
  uart_araddr(0) <= \<const0>\;
  uart_awaddr(31) <= \<const0>\;
  uart_awaddr(30) <= \<const1>\;
  uart_awaddr(29) <= \<const0>\;
  uart_awaddr(28) <= \<const0>\;
  uart_awaddr(27) <= \<const0>\;
  uart_awaddr(26) <= \<const0>\;
  uart_awaddr(25) <= \<const0>\;
  uart_awaddr(24) <= \<const0>\;
  uart_awaddr(23) <= \<const0>\;
  uart_awaddr(22) <= \<const1>\;
  uart_awaddr(21) <= \<const1>\;
  uart_awaddr(20) <= \<const0>\;
  uart_awaddr(19) <= \<const0>\;
  uart_awaddr(18) <= \<const0>\;
  uart_awaddr(17) <= \<const0>\;
  uart_awaddr(16) <= \<const0>\;
  uart_awaddr(15) <= \<const0>\;
  uart_awaddr(14) <= \<const0>\;
  uart_awaddr(13) <= \<const0>\;
  uart_awaddr(12) <= \<const0>\;
  uart_awaddr(11) <= \<const0>\;
  uart_awaddr(10) <= \<const0>\;
  uart_awaddr(9) <= \<const0>\;
  uart_awaddr(8) <= \<const0>\;
  uart_awaddr(7) <= \<const0>\;
  uart_awaddr(6) <= \<const0>\;
  uart_awaddr(5) <= \<const0>\;
  uart_awaddr(4) <= \<const0>\;
  uart_awaddr(3) <= \<const0>\;
  uart_awaddr(2) <= \<const1>\;
  uart_awaddr(1) <= \<const0>\;
  uart_awaddr(0) <= \<const0>\;
  uart_awvalid <= \^uart_awvalid\;
  uart_bready <= \^uart_awvalid\;
  uart_wdata(31) <= \<const0>\;
  uart_wdata(30) <= \<const0>\;
  uart_wdata(29) <= \<const0>\;
  uart_wdata(28) <= \<const0>\;
  uart_wdata(27) <= \<const0>\;
  uart_wdata(26) <= \<const0>\;
  uart_wdata(25) <= \<const0>\;
  uart_wdata(24) <= \<const0>\;
  uart_wdata(23) <= \<const0>\;
  uart_wdata(22) <= \<const0>\;
  uart_wdata(21) <= \<const0>\;
  uart_wdata(20) <= \<const0>\;
  uart_wdata(19) <= \<const0>\;
  uart_wdata(18) <= \<const0>\;
  uart_wdata(17) <= \<const0>\;
  uart_wdata(16) <= \<const0>\;
  uart_wdata(15) <= \<const0>\;
  uart_wdata(14) <= \<const0>\;
  uart_wdata(13) <= \<const0>\;
  uart_wdata(12) <= \<const0>\;
  uart_wdata(11) <= \<const0>\;
  uart_wdata(10) <= \<const0>\;
  uart_wdata(9) <= \<const0>\;
  uart_wdata(8) <= \<const0>\;
  uart_wdata(7) <= \<const0>\;
  uart_wdata(6) <= \<const0>\;
  uart_wdata(5) <= \<const0>\;
  uart_wdata(4) <= \<const0>\;
  uart_wdata(3) <= \<const0>\;
  uart_wdata(2) <= \<const0>\;
  uart_wdata(1) <= \<const0>\;
  uart_wdata(0) <= \<const0>\;
  uart_wstrb(3) <= \<const1>\;
  uart_wstrb(2) <= \<const1>\;
  uart_wstrb(1) <= \<const1>\;
  uart_wstrb(0) <= \<const1>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
VCC: unisim.vcomponents.VCC
     port map (
      P => \<const1>\
    );
inst: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_axi_core_mig
     port map (
      clk => clk,
      reset => reset,
      uart_araddr(0) => \^uart_araddr\(3),
      uart_arready => uart_arready,
      uart_arvalid => uart_arvalid,
      uart_awready => uart_awready,
      uart_awvalid => \^uart_awvalid\,
      uart_bresp(1 downto 0) => uart_bresp(1 downto 0),
      uart_bvalid => uart_bvalid,
      uart_rdata(1) => uart_rdata(3),
      uart_rdata(0) => uart_rdata(0),
      uart_rready => uart_rready,
      uart_rresp(1 downto 0) => uart_rresp(1 downto 0),
      uart_rvalid => uart_rvalid,
      uart_wready => uart_wready,
      uart_wvalid => uart_wvalid
    );
end STRUCTURE;
