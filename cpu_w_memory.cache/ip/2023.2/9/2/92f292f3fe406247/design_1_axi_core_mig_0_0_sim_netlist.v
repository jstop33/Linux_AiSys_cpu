// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.2 (lin64) Build 4029153 Fri Oct 13 20:13:54 MDT 2023
// Date        : Fri Jul 18 18:50:31 2025
// Host        : fpgatest running 64-bit Ubuntu 20.04.6 LTS
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_1_axi_core_mig_0_0_sim_netlist.v
// Design      : design_1_axi_core_mig_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_axi_core_mig
   (uart_arvalid,
    uart_rready,
    uart_wvalid,
    uart_awvalid,
    uart_araddr,
    uart_bresp,
    uart_bvalid,
    uart_rdata,
    uart_arready,
    reset,
    clk,
    uart_rvalid,
    uart_awready,
    uart_wready,
    uart_rresp);
  output uart_arvalid;
  output uart_rready;
  output uart_wvalid;
  output uart_awvalid;
  output [0:0]uart_araddr;
  input [1:0]uart_bresp;
  input uart_bvalid;
  input [1:0]uart_rdata;
  input uart_arready;
  input reset;
  input clk;
  input uart_rvalid;
  input uart_awready;
  input uart_wready;
  input [1:0]uart_rresp;

  wire \FSM_sequential_state[0]_i_1_n_0 ;
  wire \FSM_sequential_state[1]_i_1_n_0 ;
  wire \FSM_sequential_state[1]_i_2_n_0 ;
  wire \FSM_sequential_state[2]_i_10_n_0 ;
  wire \FSM_sequential_state[2]_i_11_n_0 ;
  wire \FSM_sequential_state[2]_i_12_n_0 ;
  wire \FSM_sequential_state[2]_i_13_n_0 ;
  wire \FSM_sequential_state[2]_i_1_n_0 ;
  wire \FSM_sequential_state[2]_i_2_n_0 ;
  wire \FSM_sequential_state[2]_i_3_n_0 ;
  wire \FSM_sequential_state[2]_i_4_n_0 ;
  wire \FSM_sequential_state[2]_i_5_n_0 ;
  wire \FSM_sequential_state[2]_i_6_n_0 ;
  wire \FSM_sequential_state[2]_i_7_n_0 ;
  wire \FSM_sequential_state[2]_i_8_n_0 ;
  wire \FSM_sequential_state[2]_i_9_n_0 ;
  wire Tx_concat;
  wire Tx_concat_i_1_n_0;
  wire clk;
  wire concat;
  wire concat_i_1_n_0;
  wire data0;
  wire next_num_of_read;
  wire [15:0]num_of_read;
  wire \num_of_read[0]_i_1_n_0 ;
  wire \num_of_read[10]_i_1_n_0 ;
  wire \num_of_read[11]_i_1_n_0 ;
  wire \num_of_read[12]_i_1_n_0 ;
  wire \num_of_read[13]_i_1_n_0 ;
  wire \num_of_read[14]_i_1_n_0 ;
  wire \num_of_read[15]_i_2_n_0 ;
  wire \num_of_read[15]_i_3_n_0 ;
  wire \num_of_read[1]_i_1_n_0 ;
  wire \num_of_read[2]_i_1_n_0 ;
  wire \num_of_read[3]_i_1_n_0 ;
  wire \num_of_read[4]_i_1_n_0 ;
  wire \num_of_read[5]_i_1_n_0 ;
  wire \num_of_read[6]_i_1_n_0 ;
  wire \num_of_read[7]_i_1_n_0 ;
  wire \num_of_read[8]_i_1_n_0 ;
  wire \num_of_read[9]_i_1_n_0 ;
  wire \num_of_read_reg[12]_i_2_n_0 ;
  wire \num_of_read_reg[12]_i_2_n_1 ;
  wire \num_of_read_reg[12]_i_2_n_2 ;
  wire \num_of_read_reg[12]_i_2_n_3 ;
  wire \num_of_read_reg[12]_i_2_n_4 ;
  wire \num_of_read_reg[12]_i_2_n_5 ;
  wire \num_of_read_reg[12]_i_2_n_6 ;
  wire \num_of_read_reg[12]_i_2_n_7 ;
  wire \num_of_read_reg[15]_i_4_n_2 ;
  wire \num_of_read_reg[15]_i_4_n_3 ;
  wire \num_of_read_reg[15]_i_4_n_5 ;
  wire \num_of_read_reg[15]_i_4_n_6 ;
  wire \num_of_read_reg[15]_i_4_n_7 ;
  wire \num_of_read_reg[4]_i_2_n_0 ;
  wire \num_of_read_reg[4]_i_2_n_1 ;
  wire \num_of_read_reg[4]_i_2_n_2 ;
  wire \num_of_read_reg[4]_i_2_n_3 ;
  wire \num_of_read_reg[4]_i_2_n_4 ;
  wire \num_of_read_reg[4]_i_2_n_5 ;
  wire \num_of_read_reg[4]_i_2_n_6 ;
  wire \num_of_read_reg[4]_i_2_n_7 ;
  wire \num_of_read_reg[8]_i_2_n_0 ;
  wire \num_of_read_reg[8]_i_2_n_1 ;
  wire \num_of_read_reg[8]_i_2_n_2 ;
  wire \num_of_read_reg[8]_i_2_n_3 ;
  wire \num_of_read_reg[8]_i_2_n_4 ;
  wire \num_of_read_reg[8]_i_2_n_5 ;
  wire \num_of_read_reg[8]_i_2_n_6 ;
  wire \num_of_read_reg[8]_i_2_n_7 ;
  wire reset;
  wire [2:0]state;
  wire [0:0]uart_araddr;
  wire uart_arready;
  wire uart_arvalid;
  wire uart_awready;
  wire uart_awvalid;
  wire [1:0]uart_bresp;
  wire uart_bvalid;
  wire [1:0]uart_rdata;
  wire uart_rready;
  wire [1:0]uart_rresp;
  wire uart_rvalid;
  wire uart_wready;
  wire uart_wvalid;
  wire uart_wvalid_INST_0_i_1_n_0;
  wire uart_wvalid_INST_0_i_2_n_0;
  wire [7:0]x_num_q;
  wire x_num_q0_carry__0_i_1_n_0;
  wire x_num_q0_carry__0_i_2_n_0;
  wire x_num_q0_carry__0_i_3_n_0;
  wire x_num_q0_carry__0_i_4_n_0;
  wire x_num_q0_carry__0_n_1;
  wire x_num_q0_carry__0_n_2;
  wire x_num_q0_carry__0_n_3;
  wire x_num_q0_carry__0_n_4;
  wire x_num_q0_carry__0_n_5;
  wire x_num_q0_carry__0_n_6;
  wire x_num_q0_carry__0_n_7;
  wire x_num_q0_carry_i_2_n_0;
  wire x_num_q0_carry_i_3_n_0;
  wire x_num_q0_carry_i_4_n_0;
  wire x_num_q0_carry_i_5_n_0;
  wire x_num_q0_carry_i_6_n_0;
  wire x_num_q0_carry_i_7_n_0;
  wire x_num_q0_carry_n_0;
  wire x_num_q0_carry_n_1;
  wire x_num_q0_carry_n_2;
  wire x_num_q0_carry_n_3;
  wire x_num_q0_carry_n_4;
  wire x_num_q0_carry_n_5;
  wire x_num_q0_carry_n_6;
  wire x_num_q0_carry_n_7;
  wire [3:2]\NLW_num_of_read_reg[15]_i_4_CO_UNCONNECTED ;
  wire [3:3]\NLW_num_of_read_reg[15]_i_4_O_UNCONNECTED ;
  wire [3:3]NLW_x_num_q0_carry__0_CO_UNCONNECTED;

  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h00FFF700)) 
    \FSM_sequential_state[0]_i_1 
       (.I0(state[2]),
        .I1(state[1]),
        .I2(uart_arready),
        .I3(\FSM_sequential_state[2]_i_5_n_0 ),
        .I4(state[0]),
        .O(\FSM_sequential_state[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hEBABFFFFEAEA0000)) 
    \FSM_sequential_state[1]_i_1 
       (.I0(\FSM_sequential_state[1]_i_2_n_0 ),
        .I1(state[2]),
        .I2(state[0]),
        .I3(uart_rdata[1]),
        .I4(\FSM_sequential_state[2]_i_5_n_0 ),
        .I5(state[1]),
        .O(\FSM_sequential_state[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFC02FC02FF000000)) 
    \FSM_sequential_state[1]_i_2 
       (.I0(uart_rdata[0]),
        .I1(uart_rresp[0]),
        .I2(uart_rresp[1]),
        .I3(state[1]),
        .I4(uart_arready),
        .I5(state[0]),
        .O(\FSM_sequential_state[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFAEFFFFAEAE0000)) 
    \FSM_sequential_state[2]_i_1 
       (.I0(\FSM_sequential_state[2]_i_2_n_0 ),
        .I1(\FSM_sequential_state[2]_i_3_n_0 ),
        .I2(\FSM_sequential_state[2]_i_4_n_0 ),
        .I3(state[0]),
        .I4(\FSM_sequential_state[2]_i_5_n_0 ),
        .I5(state[2]),
        .O(\FSM_sequential_state[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h4404)) 
    \FSM_sequential_state[2]_i_10 
       (.I0(state[0]),
        .I1(uart_arready),
        .I2(state[2]),
        .I3(state[1]),
        .O(\FSM_sequential_state[2]_i_10_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h00004000)) 
    \FSM_sequential_state[2]_i_11 
       (.I0(state[0]),
        .I1(uart_awready),
        .I2(uart_wready),
        .I3(state[2]),
        .I4(state[1]),
        .O(\FSM_sequential_state[2]_i_11_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'hFFFE)) 
    \FSM_sequential_state[2]_i_12 
       (.I0(x_num_q[1]),
        .I1(x_num_q[0]),
        .I2(x_num_q[3]),
        .I3(x_num_q[2]),
        .O(\FSM_sequential_state[2]_i_12_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'h8808)) 
    \FSM_sequential_state[2]_i_13 
       (.I0(uart_rvalid),
        .I1(state[0]),
        .I2(state[2]),
        .I3(state[1]),
        .O(\FSM_sequential_state[2]_i_13_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'h8C)) 
    \FSM_sequential_state[2]_i_2 
       (.I0(uart_arready),
        .I1(state[2]),
        .I2(state[1]),
        .O(\FSM_sequential_state[2]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'h00080000)) 
    \FSM_sequential_state[2]_i_3 
       (.I0(state[1]),
        .I1(concat),
        .I2(uart_rresp[0]),
        .I3(uart_rresp[1]),
        .I4(state[0]),
        .O(\FSM_sequential_state[2]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \FSM_sequential_state[2]_i_4 
       (.I0(\FSM_sequential_state[2]_i_6_n_0 ),
        .I1(\FSM_sequential_state[2]_i_7_n_0 ),
        .I2(\FSM_sequential_state[2]_i_8_n_0 ),
        .I3(\FSM_sequential_state[2]_i_9_n_0 ),
        .O(\FSM_sequential_state[2]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFDFDFDDD)) 
    \FSM_sequential_state[2]_i_5 
       (.I0(x_num_q0_carry_i_7_n_0),
        .I1(\FSM_sequential_state[2]_i_10_n_0 ),
        .I2(\FSM_sequential_state[2]_i_11_n_0 ),
        .I3(uart_wvalid_INST_0_i_2_n_0),
        .I4(\FSM_sequential_state[2]_i_12_n_0 ),
        .I5(\FSM_sequential_state[2]_i_13_n_0 ),
        .O(\FSM_sequential_state[2]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'hDFFF)) 
    \FSM_sequential_state[2]_i_6 
       (.I0(num_of_read[4]),
        .I1(num_of_read[5]),
        .I2(num_of_read[7]),
        .I3(num_of_read[6]),
        .O(\FSM_sequential_state[2]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'hFFDF)) 
    \FSM_sequential_state[2]_i_7 
       (.I0(num_of_read[0]),
        .I1(num_of_read[1]),
        .I2(num_of_read[2]),
        .I3(num_of_read[3]),
        .O(\FSM_sequential_state[2]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \FSM_sequential_state[2]_i_8 
       (.I0(num_of_read[13]),
        .I1(num_of_read[12]),
        .I2(num_of_read[15]),
        .I3(num_of_read[14]),
        .O(\FSM_sequential_state[2]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \FSM_sequential_state[2]_i_9 
       (.I0(num_of_read[9]),
        .I1(num_of_read[8]),
        .I2(num_of_read[11]),
        .I3(num_of_read[10]),
        .O(\FSM_sequential_state[2]_i_9_n_0 ));
  (* FSM_ENCODED_STATES = "READ_STAT_DATA_Rx:001,INPUT_DATA:011,TRANSMITTING:101,INPUT_ADDR:010,READ_STAT_ADDR_Rx:000,READ_STAT_DATA:111,READ_STAT_ADDR:110,IDLE:100" *) 
  FDRE \FSM_sequential_state_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\FSM_sequential_state[0]_i_1_n_0 ),
        .Q(state[0]),
        .R(reset));
  (* FSM_ENCODED_STATES = "READ_STAT_DATA_Rx:001,INPUT_DATA:011,TRANSMITTING:101,INPUT_ADDR:010,READ_STAT_ADDR_Rx:000,READ_STAT_DATA:111,READ_STAT_ADDR:110,IDLE:100" *) 
  FDRE \FSM_sequential_state_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\FSM_sequential_state[1]_i_1_n_0 ),
        .Q(state[1]),
        .R(reset));
  (* FSM_ENCODED_STATES = "READ_STAT_DATA_Rx:001,INPUT_DATA:011,TRANSMITTING:101,INPUT_ADDR:010,READ_STAT_ADDR_Rx:000,READ_STAT_DATA:111,READ_STAT_ADDR:110,IDLE:100" *) 
  FDRE \FSM_sequential_state_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\FSM_sequential_state[2]_i_1_n_0 ),
        .Q(state[2]),
        .R(reset));
  LUT6 #(
    .INIT(64'hFFFBFFFF00040000)) 
    Tx_concat_i_1
       (.I0(x_num_q0_carry_i_6_n_0),
        .I1(state[0]),
        .I2(uart_bresp[1]),
        .I3(uart_bresp[0]),
        .I4(uart_bvalid),
        .I5(Tx_concat),
        .O(Tx_concat_i_1_n_0));
  FDRE Tx_concat_reg
       (.C(clk),
        .CE(1'b1),
        .D(Tx_concat_i_1_n_0),
        .Q(Tx_concat),
        .R(reset));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'hFF7F0080)) 
    concat_i_1
       (.I0(\num_of_read[15]_i_3_n_0 ),
        .I1(uart_rvalid),
        .I2(state[1]),
        .I3(state[2]),
        .I4(concat),
        .O(concat_i_1_n_0));
  FDRE concat_reg
       (.C(clk),
        .CE(1'b1),
        .D(concat_i_1_n_0),
        .Q(concat),
        .R(reset));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \num_of_read[0]_i_1 
       (.I0(num_of_read[0]),
        .O(\num_of_read[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \num_of_read[10]_i_1 
       (.I0(\FSM_sequential_state[2]_i_4_n_0 ),
        .I1(\num_of_read_reg[12]_i_2_n_6 ),
        .O(\num_of_read[10]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \num_of_read[11]_i_1 
       (.I0(\FSM_sequential_state[2]_i_4_n_0 ),
        .I1(\num_of_read_reg[12]_i_2_n_5 ),
        .O(\num_of_read[11]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \num_of_read[12]_i_1 
       (.I0(\FSM_sequential_state[2]_i_4_n_0 ),
        .I1(\num_of_read_reg[12]_i_2_n_4 ),
        .O(\num_of_read[12]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \num_of_read[13]_i_1 
       (.I0(\FSM_sequential_state[2]_i_4_n_0 ),
        .I1(\num_of_read_reg[15]_i_4_n_7 ),
        .O(\num_of_read[13]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \num_of_read[14]_i_1 
       (.I0(\FSM_sequential_state[2]_i_4_n_0 ),
        .I1(\num_of_read_reg[15]_i_4_n_6 ),
        .O(\num_of_read[14]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00800000)) 
    \num_of_read[15]_i_1 
       (.I0(\num_of_read[15]_i_3_n_0 ),
        .I1(uart_rvalid),
        .I2(state[1]),
        .I3(state[2]),
        .I4(concat),
        .O(next_num_of_read));
  LUT2 #(
    .INIT(4'h8)) 
    \num_of_read[15]_i_2 
       (.I0(\FSM_sequential_state[2]_i_4_n_0 ),
        .I1(\num_of_read_reg[15]_i_4_n_5 ),
        .O(\num_of_read[15]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \num_of_read[15]_i_3 
       (.I0(state[0]),
        .I1(uart_rresp[1]),
        .I2(uart_rresp[0]),
        .O(\num_of_read[15]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \num_of_read[1]_i_1 
       (.I0(\FSM_sequential_state[2]_i_4_n_0 ),
        .I1(\num_of_read_reg[4]_i_2_n_7 ),
        .O(\num_of_read[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \num_of_read[2]_i_1 
       (.I0(\FSM_sequential_state[2]_i_4_n_0 ),
        .I1(\num_of_read_reg[4]_i_2_n_6 ),
        .O(\num_of_read[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \num_of_read[3]_i_1 
       (.I0(\FSM_sequential_state[2]_i_4_n_0 ),
        .I1(\num_of_read_reg[4]_i_2_n_5 ),
        .O(\num_of_read[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \num_of_read[4]_i_1 
       (.I0(\FSM_sequential_state[2]_i_4_n_0 ),
        .I1(\num_of_read_reg[4]_i_2_n_4 ),
        .O(\num_of_read[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \num_of_read[5]_i_1 
       (.I0(\FSM_sequential_state[2]_i_4_n_0 ),
        .I1(\num_of_read_reg[8]_i_2_n_7 ),
        .O(\num_of_read[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \num_of_read[6]_i_1 
       (.I0(\FSM_sequential_state[2]_i_4_n_0 ),
        .I1(\num_of_read_reg[8]_i_2_n_6 ),
        .O(\num_of_read[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \num_of_read[7]_i_1 
       (.I0(\FSM_sequential_state[2]_i_4_n_0 ),
        .I1(\num_of_read_reg[8]_i_2_n_5 ),
        .O(\num_of_read[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \num_of_read[8]_i_1 
       (.I0(\FSM_sequential_state[2]_i_4_n_0 ),
        .I1(\num_of_read_reg[8]_i_2_n_4 ),
        .O(\num_of_read[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \num_of_read[9]_i_1 
       (.I0(\FSM_sequential_state[2]_i_4_n_0 ),
        .I1(\num_of_read_reg[12]_i_2_n_7 ),
        .O(\num_of_read[9]_i_1_n_0 ));
  FDRE \num_of_read_reg[0] 
       (.C(clk),
        .CE(next_num_of_read),
        .D(\num_of_read[0]_i_1_n_0 ),
        .Q(num_of_read[0]),
        .R(reset));
  FDRE \num_of_read_reg[10] 
       (.C(clk),
        .CE(next_num_of_read),
        .D(\num_of_read[10]_i_1_n_0 ),
        .Q(num_of_read[10]),
        .R(reset));
  FDRE \num_of_read_reg[11] 
       (.C(clk),
        .CE(next_num_of_read),
        .D(\num_of_read[11]_i_1_n_0 ),
        .Q(num_of_read[11]),
        .R(reset));
  FDRE \num_of_read_reg[12] 
       (.C(clk),
        .CE(next_num_of_read),
        .D(\num_of_read[12]_i_1_n_0 ),
        .Q(num_of_read[12]),
        .R(reset));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \num_of_read_reg[12]_i_2 
       (.CI(\num_of_read_reg[8]_i_2_n_0 ),
        .CO({\num_of_read_reg[12]_i_2_n_0 ,\num_of_read_reg[12]_i_2_n_1 ,\num_of_read_reg[12]_i_2_n_2 ,\num_of_read_reg[12]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\num_of_read_reg[12]_i_2_n_4 ,\num_of_read_reg[12]_i_2_n_5 ,\num_of_read_reg[12]_i_2_n_6 ,\num_of_read_reg[12]_i_2_n_7 }),
        .S(num_of_read[12:9]));
  FDRE \num_of_read_reg[13] 
       (.C(clk),
        .CE(next_num_of_read),
        .D(\num_of_read[13]_i_1_n_0 ),
        .Q(num_of_read[13]),
        .R(reset));
  FDRE \num_of_read_reg[14] 
       (.C(clk),
        .CE(next_num_of_read),
        .D(\num_of_read[14]_i_1_n_0 ),
        .Q(num_of_read[14]),
        .R(reset));
  FDRE \num_of_read_reg[15] 
       (.C(clk),
        .CE(next_num_of_read),
        .D(\num_of_read[15]_i_2_n_0 ),
        .Q(num_of_read[15]),
        .R(reset));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \num_of_read_reg[15]_i_4 
       (.CI(\num_of_read_reg[12]_i_2_n_0 ),
        .CO({\NLW_num_of_read_reg[15]_i_4_CO_UNCONNECTED [3:2],\num_of_read_reg[15]_i_4_n_2 ,\num_of_read_reg[15]_i_4_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_num_of_read_reg[15]_i_4_O_UNCONNECTED [3],\num_of_read_reg[15]_i_4_n_5 ,\num_of_read_reg[15]_i_4_n_6 ,\num_of_read_reg[15]_i_4_n_7 }),
        .S({1'b0,num_of_read[15:13]}));
  FDRE \num_of_read_reg[1] 
       (.C(clk),
        .CE(next_num_of_read),
        .D(\num_of_read[1]_i_1_n_0 ),
        .Q(num_of_read[1]),
        .R(reset));
  FDRE \num_of_read_reg[2] 
       (.C(clk),
        .CE(next_num_of_read),
        .D(\num_of_read[2]_i_1_n_0 ),
        .Q(num_of_read[2]),
        .R(reset));
  FDRE \num_of_read_reg[3] 
       (.C(clk),
        .CE(next_num_of_read),
        .D(\num_of_read[3]_i_1_n_0 ),
        .Q(num_of_read[3]),
        .R(reset));
  FDRE \num_of_read_reg[4] 
       (.C(clk),
        .CE(next_num_of_read),
        .D(\num_of_read[4]_i_1_n_0 ),
        .Q(num_of_read[4]),
        .R(reset));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \num_of_read_reg[4]_i_2 
       (.CI(1'b0),
        .CO({\num_of_read_reg[4]_i_2_n_0 ,\num_of_read_reg[4]_i_2_n_1 ,\num_of_read_reg[4]_i_2_n_2 ,\num_of_read_reg[4]_i_2_n_3 }),
        .CYINIT(num_of_read[0]),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\num_of_read_reg[4]_i_2_n_4 ,\num_of_read_reg[4]_i_2_n_5 ,\num_of_read_reg[4]_i_2_n_6 ,\num_of_read_reg[4]_i_2_n_7 }),
        .S(num_of_read[4:1]));
  FDRE \num_of_read_reg[5] 
       (.C(clk),
        .CE(next_num_of_read),
        .D(\num_of_read[5]_i_1_n_0 ),
        .Q(num_of_read[5]),
        .R(reset));
  FDRE \num_of_read_reg[6] 
       (.C(clk),
        .CE(next_num_of_read),
        .D(\num_of_read[6]_i_1_n_0 ),
        .Q(num_of_read[6]),
        .R(reset));
  FDRE \num_of_read_reg[7] 
       (.C(clk),
        .CE(next_num_of_read),
        .D(\num_of_read[7]_i_1_n_0 ),
        .Q(num_of_read[7]),
        .R(reset));
  FDRE \num_of_read_reg[8] 
       (.C(clk),
        .CE(next_num_of_read),
        .D(\num_of_read[8]_i_1_n_0 ),
        .Q(num_of_read[8]),
        .R(reset));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \num_of_read_reg[8]_i_2 
       (.CI(\num_of_read_reg[4]_i_2_n_0 ),
        .CO({\num_of_read_reg[8]_i_2_n_0 ,\num_of_read_reg[8]_i_2_n_1 ,\num_of_read_reg[8]_i_2_n_2 ,\num_of_read_reg[8]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\num_of_read_reg[8]_i_2_n_4 ,\num_of_read_reg[8]_i_2_n_5 ,\num_of_read_reg[8]_i_2_n_6 ,\num_of_read_reg[8]_i_2_n_7 }),
        .S(num_of_read[8:5]));
  FDRE \num_of_read_reg[9] 
       (.C(clk),
        .CE(next_num_of_read),
        .D(\num_of_read[9]_i_1_n_0 ),
        .Q(num_of_read[9]),
        .R(reset));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \uart_araddr[3]_INST_0 
       (.I0(state[2]),
        .I1(state[1]),
        .O(uart_araddr));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'h0D)) 
    uart_arvalid_INST_0
       (.I0(state[2]),
        .I1(state[1]),
        .I2(state[0]),
        .O(uart_arvalid));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'h2)) 
    uart_bready_INST_0
       (.I0(state[2]),
        .I1(state[1]),
        .O(uart_awvalid));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'hD0)) 
    uart_rready_INST_0
       (.I0(state[2]),
        .I1(state[1]),
        .I2(state[0]),
        .O(uart_rready));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'h08)) 
    uart_wvalid_INST_0
       (.I0(uart_wvalid_INST_0_i_1_n_0),
        .I1(state[2]),
        .I2(state[1]),
        .O(uart_wvalid));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    uart_wvalid_INST_0_i_1
       (.I0(x_num_q[2]),
        .I1(x_num_q[3]),
        .I2(x_num_q[0]),
        .I3(x_num_q[1]),
        .I4(uart_wvalid_INST_0_i_2_n_0),
        .O(uart_wvalid_INST_0_i_1_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    uart_wvalid_INST_0_i_2
       (.I0(x_num_q[5]),
        .I1(x_num_q[4]),
        .I2(x_num_q[7]),
        .I3(x_num_q[6]),
        .O(uart_wvalid_INST_0_i_2_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 x_num_q0_carry
       (.CI(1'b0),
        .CO({x_num_q0_carry_n_0,x_num_q0_carry_n_1,x_num_q0_carry_n_2,x_num_q0_carry_n_3}),
        .CYINIT(1'b0),
        .DI({x_num_q[2:1],data0,x_num_q[0]}),
        .O({x_num_q0_carry_n_4,x_num_q0_carry_n_5,x_num_q0_carry_n_6,x_num_q0_carry_n_7}),
        .S({x_num_q0_carry_i_2_n_0,x_num_q0_carry_i_3_n_0,x_num_q0_carry_i_4_n_0,x_num_q0_carry_i_5_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 x_num_q0_carry__0
       (.CI(x_num_q0_carry_n_0),
        .CO({NLW_x_num_q0_carry__0_CO_UNCONNECTED[3],x_num_q0_carry__0_n_1,x_num_q0_carry__0_n_2,x_num_q0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,x_num_q[5:3]}),
        .O({x_num_q0_carry__0_n_4,x_num_q0_carry__0_n_5,x_num_q0_carry__0_n_6,x_num_q0_carry__0_n_7}),
        .S({x_num_q0_carry__0_i_1_n_0,x_num_q0_carry__0_i_2_n_0,x_num_q0_carry__0_i_3_n_0,x_num_q0_carry__0_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    x_num_q0_carry__0_i_1
       (.I0(x_num_q[7]),
        .I1(x_num_q[6]),
        .O(x_num_q0_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    x_num_q0_carry__0_i_2
       (.I0(x_num_q[5]),
        .I1(x_num_q[6]),
        .O(x_num_q0_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    x_num_q0_carry__0_i_3
       (.I0(x_num_q[4]),
        .I1(x_num_q[5]),
        .O(x_num_q0_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    x_num_q0_carry__0_i_4
       (.I0(x_num_q[3]),
        .I1(x_num_q[4]),
        .O(x_num_q0_carry__0_i_4_n_0));
  LUT6 #(
    .INIT(64'hFFFBFFFFFFFFFFFF)) 
    x_num_q0_carry_i_1
       (.I0(x_num_q0_carry_i_6_n_0),
        .I1(state[0]),
        .I2(uart_bresp[1]),
        .I3(uart_bresp[0]),
        .I4(uart_bvalid),
        .I5(Tx_concat),
        .O(data0));
  LUT2 #(
    .INIT(4'h9)) 
    x_num_q0_carry_i_2
       (.I0(x_num_q[2]),
        .I1(x_num_q[3]),
        .O(x_num_q0_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    x_num_q0_carry_i_3
       (.I0(x_num_q[1]),
        .I1(x_num_q[2]),
        .O(x_num_q0_carry_i_3_n_0));
  LUT3 #(
    .INIT(8'hD2)) 
    x_num_q0_carry_i_4
       (.I0(Tx_concat),
        .I1(x_num_q0_carry_i_7_n_0),
        .I2(x_num_q[1]),
        .O(x_num_q0_carry_i_4_n_0));
  LUT3 #(
    .INIT(8'hD2)) 
    x_num_q0_carry_i_5
       (.I0(Tx_concat),
        .I1(x_num_q0_carry_i_7_n_0),
        .I2(x_num_q[0]),
        .O(x_num_q0_carry_i_5_n_0));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'hB)) 
    x_num_q0_carry_i_6
       (.I0(state[1]),
        .I1(state[2]),
        .O(x_num_q0_carry_i_6_n_0));
  LUT6 #(
    .INIT(64'hFFFFFDFFFFFFFFFF)) 
    x_num_q0_carry_i_7
       (.I0(uart_bvalid),
        .I1(uart_bresp[0]),
        .I2(uart_bresp[1]),
        .I3(state[0]),
        .I4(state[1]),
        .I5(state[2]),
        .O(x_num_q0_carry_i_7_n_0));
  FDRE \x_num_q_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(x_num_q0_carry_n_7),
        .Q(x_num_q[0]),
        .R(reset));
  FDRE \x_num_q_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(x_num_q0_carry_n_6),
        .Q(x_num_q[1]),
        .R(reset));
  FDRE \x_num_q_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(x_num_q0_carry_n_5),
        .Q(x_num_q[2]),
        .R(reset));
  FDRE \x_num_q_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(x_num_q0_carry_n_4),
        .Q(x_num_q[3]),
        .R(reset));
  FDRE \x_num_q_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(x_num_q0_carry__0_n_7),
        .Q(x_num_q[4]),
        .R(reset));
  FDRE \x_num_q_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(x_num_q0_carry__0_n_6),
        .Q(x_num_q[5]),
        .R(reset));
  FDRE \x_num_q_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(x_num_q0_carry__0_n_5),
        .Q(x_num_q[6]),
        .R(reset));
  FDRE \x_num_q_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(x_num_q0_carry__0_n_4),
        .Q(x_num_q[7]),
        .R(reset));
endmodule

(* CHECK_LICENSE_TYPE = "design_1_axi_core_mig_0_0,axi_core_mig,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "axi_core_mig,Vivado 2023.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
   (uart_araddr,
    uart_arready,
    uart_arvalid,
    uart_awaddr,
    uart_awready,
    uart_awvalid,
    uart_bready,
    uart_bresp,
    uart_bvalid,
    uart_rdata,
    uart_rready,
    uart_rresp,
    uart_rvalid,
    uart_wdata,
    uart_wready,
    uart_wstrb,
    uart_wvalid,
    clk,
    reset,
    reset_n,
    mig_awid,
    mig_awaddr,
    mig_awlen,
    mig_awsize,
    mig_awburst,
    mig_awlock,
    mig_awcache,
    mig_awprot,
    mig_awqos,
    mig_awvalid,
    mig_awready,
    mig_wdata,
    mig_wstrb,
    mig_wlast,
    mig_wvalid,
    mig_wready,
    mig_bready,
    mig_bid,
    mig_bresp,
    mig_bvalid,
    mig_arid,
    mig_araddr,
    mig_arlen,
    mig_arsize,
    mig_arburst,
    mig_arlock,
    mig_arcache,
    mig_arprot,
    mig_arvalid,
    mig_rready,
    mig_arready,
    mig_rid,
    mig_rdata,
    mig_rresp,
    mig_rlast,
    mig_rvalid);
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 uart ARADDR" *) output [31:0]uart_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 uart ARREADY" *) input uart_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 uart ARVALID" *) output uart_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 uart AWADDR" *) output [31:0]uart_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 uart AWREADY" *) input uart_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 uart AWVALID" *) output uart_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 uart BREADY" *) output uart_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 uart BRESP" *) input [1:0]uart_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 uart BVALID" *) input uart_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 uart RDATA" *) input [31:0]uart_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 uart RREADY" *) output uart_rready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 uart RRESP" *) input [1:0]uart_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 uart RVALID" *) input uart_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 uart WDATA" *) output [31:0]uart_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 uart WREADY" *) input uart_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 uart WSTRB" *) output [3:0]uart_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 uart WVALID" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME uart, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 81247969, ID_WIDTH 0, ADDR_WIDTH 32, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 0, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0, CLK_DOMAIN design_1_mig_7series_0_0_ui_clk, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *) output uart_wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, ASSOCIATED_BUSIF mig:uart, ASSOCIATED_RESET reset, FREQ_HZ 81247969, FREQ_TOLERANCE_HZ 0, PHASE 0, CLK_DOMAIN design_1_mig_7series_0_0_ui_clk, INSERT_VIP 0" *) input clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 reset RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME reset, POLARITY ACTIVE_HIGH, INSERT_VIP 0" *) input reset;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 reset_n RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME reset_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) output reset_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig AWID" *) output [3:0]mig_awid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig AWADDR" *) output [27:0]mig_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig AWLEN" *) output [7:0]mig_awlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig AWSIZE" *) output [2:0]mig_awsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig AWBURST" *) output [1:0]mig_awburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig AWLOCK" *) output mig_awlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig AWCACHE" *) output [3:0]mig_awcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig AWPROT" *) output [2:0]mig_awprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig AWQOS" *) output [3:0]mig_awqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig AWVALID" *) output mig_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig AWREADY" *) input mig_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig WDATA" *) output [127:0]mig_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig WSTRB" *) output [15:0]mig_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig WLAST" *) output mig_wlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig WVALID" *) output mig_wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig WREADY" *) input mig_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig BREADY" *) output mig_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig BID" *) input [3:0]mig_bid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig BRESP" *) input [1:0]mig_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig BVALID" *) input mig_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig ARID" *) output [3:0]mig_arid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig ARADDR" *) output [27:0]mig_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig ARLEN" *) output [7:0]mig_arlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig ARSIZE" *) output [2:0]mig_arsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig ARBURST" *) output [1:0]mig_arburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig ARLOCK" *) output mig_arlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig ARCACHE" *) output [3:0]mig_arcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig ARPROT" *) output [2:0]mig_arprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig ARVALID" *) output mig_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig RREADY" *) output mig_rready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig ARREADY" *) input mig_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig RID" *) input [3:0]mig_rid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig RDATA" *) input [127:0]mig_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig RRESP" *) input [1:0]mig_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig RLAST" *) input mig_rlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig RVALID" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME mig, DATA_WIDTH 128, PROTOCOL AXI4, FREQ_HZ 81247969, ID_WIDTH 4, ADDR_WIDTH 28, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 2, NUM_WRITE_OUTSTANDING 2, MAX_BURST_LENGTH 256, PHASE 0, CLK_DOMAIN design_1_mig_7series_0_0_ui_clk, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *) input mig_rvalid;

  wire \<const0> ;
  wire \<const1> ;
  wire clk;
  wire reset;
  wire [3:3]\^uart_araddr ;
  wire uart_arready;
  wire uart_arvalid;
  wire uart_awready;
  wire uart_awvalid;
  wire [1:0]uart_bresp;
  wire uart_bvalid;
  wire [31:0]uart_rdata;
  wire uart_rready;
  wire [1:0]uart_rresp;
  wire uart_rvalid;
  wire uart_wready;
  wire uart_wvalid;

  assign mig_araddr[27] = \<const0> ;
  assign mig_araddr[26] = \<const0> ;
  assign mig_araddr[25] = \<const0> ;
  assign mig_araddr[24] = \<const0> ;
  assign mig_araddr[23] = \<const0> ;
  assign mig_araddr[22] = \<const0> ;
  assign mig_araddr[21] = \<const0> ;
  assign mig_araddr[20] = \<const0> ;
  assign mig_araddr[19] = \<const0> ;
  assign mig_araddr[18] = \<const0> ;
  assign mig_araddr[17] = \<const0> ;
  assign mig_araddr[16] = \<const0> ;
  assign mig_araddr[15] = \<const0> ;
  assign mig_araddr[14] = \<const0> ;
  assign mig_araddr[13] = \<const0> ;
  assign mig_araddr[12] = \<const0> ;
  assign mig_araddr[11] = \<const0> ;
  assign mig_araddr[10] = \<const0> ;
  assign mig_araddr[9] = \<const0> ;
  assign mig_araddr[8] = \<const0> ;
  assign mig_araddr[7] = \<const0> ;
  assign mig_araddr[6] = \<const0> ;
  assign mig_araddr[5] = \<const0> ;
  assign mig_araddr[4] = \<const0> ;
  assign mig_araddr[3] = \<const0> ;
  assign mig_araddr[2] = \<const0> ;
  assign mig_araddr[1] = \<const0> ;
  assign mig_araddr[0] = \<const0> ;
  assign mig_arburst[1] = \<const0> ;
  assign mig_arburst[0] = \<const1> ;
  assign mig_arcache[3] = \<const1> ;
  assign mig_arcache[2] = \<const1> ;
  assign mig_arcache[1] = \<const1> ;
  assign mig_arcache[0] = \<const1> ;
  assign mig_arid[3] = \<const0> ;
  assign mig_arid[2] = \<const0> ;
  assign mig_arid[1] = \<const0> ;
  assign mig_arid[0] = \<const0> ;
  assign mig_arlen[7] = \<const0> ;
  assign mig_arlen[6] = \<const0> ;
  assign mig_arlen[5] = \<const0> ;
  assign mig_arlen[4] = \<const0> ;
  assign mig_arlen[3] = \<const0> ;
  assign mig_arlen[2] = \<const1> ;
  assign mig_arlen[1] = \<const0> ;
  assign mig_arlen[0] = \<const0> ;
  assign mig_arlock = \<const0> ;
  assign mig_arprot[2] = \<const0> ;
  assign mig_arprot[1] = \<const0> ;
  assign mig_arprot[0] = \<const0> ;
  assign mig_arsize[2] = \<const0> ;
  assign mig_arsize[1] = \<const0> ;
  assign mig_arsize[0] = \<const1> ;
  assign mig_arvalid = \<const0> ;
  assign mig_awaddr[27] = \<const0> ;
  assign mig_awaddr[26] = \<const0> ;
  assign mig_awaddr[25] = \<const0> ;
  assign mig_awaddr[24] = \<const0> ;
  assign mig_awaddr[23] = \<const0> ;
  assign mig_awaddr[22] = \<const0> ;
  assign mig_awaddr[21] = \<const0> ;
  assign mig_awaddr[20] = \<const0> ;
  assign mig_awaddr[19] = \<const0> ;
  assign mig_awaddr[18] = \<const0> ;
  assign mig_awaddr[17] = \<const0> ;
  assign mig_awaddr[16] = \<const0> ;
  assign mig_awaddr[15] = \<const0> ;
  assign mig_awaddr[14] = \<const0> ;
  assign mig_awaddr[13] = \<const0> ;
  assign mig_awaddr[12] = \<const0> ;
  assign mig_awaddr[11] = \<const0> ;
  assign mig_awaddr[10] = \<const0> ;
  assign mig_awaddr[9] = \<const0> ;
  assign mig_awaddr[8] = \<const0> ;
  assign mig_awaddr[7] = \<const0> ;
  assign mig_awaddr[6] = \<const0> ;
  assign mig_awaddr[5] = \<const0> ;
  assign mig_awaddr[4] = \<const0> ;
  assign mig_awaddr[3] = \<const0> ;
  assign mig_awaddr[2] = \<const0> ;
  assign mig_awaddr[1] = \<const0> ;
  assign mig_awaddr[0] = \<const0> ;
  assign mig_awburst[1] = \<const0> ;
  assign mig_awburst[0] = \<const1> ;
  assign mig_awcache[3] = \<const0> ;
  assign mig_awcache[2] = \<const0> ;
  assign mig_awcache[1] = \<const0> ;
  assign mig_awcache[0] = \<const0> ;
  assign mig_awid[3] = \<const0> ;
  assign mig_awid[2] = \<const0> ;
  assign mig_awid[1] = \<const0> ;
  assign mig_awid[0] = \<const0> ;
  assign mig_awlen[7] = \<const0> ;
  assign mig_awlen[6] = \<const0> ;
  assign mig_awlen[5] = \<const0> ;
  assign mig_awlen[4] = \<const0> ;
  assign mig_awlen[3] = \<const0> ;
  assign mig_awlen[2] = \<const1> ;
  assign mig_awlen[1] = \<const0> ;
  assign mig_awlen[0] = \<const0> ;
  assign mig_awlock = \<const0> ;
  assign mig_awprot[2] = \<const0> ;
  assign mig_awprot[1] = \<const0> ;
  assign mig_awprot[0] = \<const0> ;
  assign mig_awqos[3] = \<const0> ;
  assign mig_awqos[2] = \<const0> ;
  assign mig_awqos[1] = \<const0> ;
  assign mig_awqos[0] = \<const0> ;
  assign mig_awsize[2] = \<const0> ;
  assign mig_awsize[1] = \<const0> ;
  assign mig_awsize[0] = \<const1> ;
  assign mig_awvalid = \<const0> ;
  assign mig_bready = \<const0> ;
  assign mig_rready = \<const0> ;
  assign mig_wdata[127] = \<const0> ;
  assign mig_wdata[126] = \<const0> ;
  assign mig_wdata[125] = \<const0> ;
  assign mig_wdata[124] = \<const0> ;
  assign mig_wdata[123] = \<const0> ;
  assign mig_wdata[122] = \<const0> ;
  assign mig_wdata[121] = \<const0> ;
  assign mig_wdata[120] = \<const0> ;
  assign mig_wdata[119] = \<const0> ;
  assign mig_wdata[118] = \<const0> ;
  assign mig_wdata[117] = \<const0> ;
  assign mig_wdata[116] = \<const0> ;
  assign mig_wdata[115] = \<const0> ;
  assign mig_wdata[114] = \<const0> ;
  assign mig_wdata[113] = \<const0> ;
  assign mig_wdata[112] = \<const0> ;
  assign mig_wdata[111] = \<const0> ;
  assign mig_wdata[110] = \<const0> ;
  assign mig_wdata[109] = \<const0> ;
  assign mig_wdata[108] = \<const0> ;
  assign mig_wdata[107] = \<const0> ;
  assign mig_wdata[106] = \<const0> ;
  assign mig_wdata[105] = \<const0> ;
  assign mig_wdata[104] = \<const0> ;
  assign mig_wdata[103] = \<const0> ;
  assign mig_wdata[102] = \<const0> ;
  assign mig_wdata[101] = \<const0> ;
  assign mig_wdata[100] = \<const0> ;
  assign mig_wdata[99] = \<const0> ;
  assign mig_wdata[98] = \<const0> ;
  assign mig_wdata[97] = \<const0> ;
  assign mig_wdata[96] = \<const0> ;
  assign mig_wdata[95] = \<const0> ;
  assign mig_wdata[94] = \<const0> ;
  assign mig_wdata[93] = \<const0> ;
  assign mig_wdata[92] = \<const0> ;
  assign mig_wdata[91] = \<const0> ;
  assign mig_wdata[90] = \<const0> ;
  assign mig_wdata[89] = \<const0> ;
  assign mig_wdata[88] = \<const0> ;
  assign mig_wdata[87] = \<const0> ;
  assign mig_wdata[86] = \<const0> ;
  assign mig_wdata[85] = \<const0> ;
  assign mig_wdata[84] = \<const0> ;
  assign mig_wdata[83] = \<const0> ;
  assign mig_wdata[82] = \<const0> ;
  assign mig_wdata[81] = \<const0> ;
  assign mig_wdata[80] = \<const0> ;
  assign mig_wdata[79] = \<const0> ;
  assign mig_wdata[78] = \<const0> ;
  assign mig_wdata[77] = \<const0> ;
  assign mig_wdata[76] = \<const0> ;
  assign mig_wdata[75] = \<const0> ;
  assign mig_wdata[74] = \<const0> ;
  assign mig_wdata[73] = \<const0> ;
  assign mig_wdata[72] = \<const0> ;
  assign mig_wdata[71] = \<const0> ;
  assign mig_wdata[70] = \<const0> ;
  assign mig_wdata[69] = \<const0> ;
  assign mig_wdata[68] = \<const0> ;
  assign mig_wdata[67] = \<const0> ;
  assign mig_wdata[66] = \<const0> ;
  assign mig_wdata[65] = \<const0> ;
  assign mig_wdata[64] = \<const0> ;
  assign mig_wdata[63] = \<const0> ;
  assign mig_wdata[62] = \<const0> ;
  assign mig_wdata[61] = \<const0> ;
  assign mig_wdata[60] = \<const0> ;
  assign mig_wdata[59] = \<const0> ;
  assign mig_wdata[58] = \<const0> ;
  assign mig_wdata[57] = \<const0> ;
  assign mig_wdata[56] = \<const0> ;
  assign mig_wdata[55] = \<const0> ;
  assign mig_wdata[54] = \<const0> ;
  assign mig_wdata[53] = \<const0> ;
  assign mig_wdata[52] = \<const0> ;
  assign mig_wdata[51] = \<const0> ;
  assign mig_wdata[50] = \<const0> ;
  assign mig_wdata[49] = \<const0> ;
  assign mig_wdata[48] = \<const0> ;
  assign mig_wdata[47] = \<const0> ;
  assign mig_wdata[46] = \<const0> ;
  assign mig_wdata[45] = \<const0> ;
  assign mig_wdata[44] = \<const0> ;
  assign mig_wdata[43] = \<const0> ;
  assign mig_wdata[42] = \<const0> ;
  assign mig_wdata[41] = \<const0> ;
  assign mig_wdata[40] = \<const0> ;
  assign mig_wdata[39] = \<const0> ;
  assign mig_wdata[38] = \<const0> ;
  assign mig_wdata[37] = \<const0> ;
  assign mig_wdata[36] = \<const0> ;
  assign mig_wdata[35] = \<const0> ;
  assign mig_wdata[34] = \<const0> ;
  assign mig_wdata[33] = \<const0> ;
  assign mig_wdata[32] = \<const0> ;
  assign mig_wdata[31] = \<const0> ;
  assign mig_wdata[30] = \<const0> ;
  assign mig_wdata[29] = \<const0> ;
  assign mig_wdata[28] = \<const0> ;
  assign mig_wdata[27] = \<const0> ;
  assign mig_wdata[26] = \<const0> ;
  assign mig_wdata[25] = \<const0> ;
  assign mig_wdata[24] = \<const0> ;
  assign mig_wdata[23] = \<const0> ;
  assign mig_wdata[22] = \<const0> ;
  assign mig_wdata[21] = \<const0> ;
  assign mig_wdata[20] = \<const0> ;
  assign mig_wdata[19] = \<const0> ;
  assign mig_wdata[18] = \<const0> ;
  assign mig_wdata[17] = \<const0> ;
  assign mig_wdata[16] = \<const0> ;
  assign mig_wdata[15] = \<const0> ;
  assign mig_wdata[14] = \<const0> ;
  assign mig_wdata[13] = \<const0> ;
  assign mig_wdata[12] = \<const0> ;
  assign mig_wdata[11] = \<const0> ;
  assign mig_wdata[10] = \<const0> ;
  assign mig_wdata[9] = \<const0> ;
  assign mig_wdata[8] = \<const0> ;
  assign mig_wdata[7] = \<const0> ;
  assign mig_wdata[6] = \<const0> ;
  assign mig_wdata[5] = \<const0> ;
  assign mig_wdata[4] = \<const0> ;
  assign mig_wdata[3] = \<const0> ;
  assign mig_wdata[2] = \<const0> ;
  assign mig_wdata[1] = \<const0> ;
  assign mig_wdata[0] = \<const0> ;
  assign mig_wlast = \<const0> ;
  assign mig_wstrb[15] = \<const1> ;
  assign mig_wstrb[14] = \<const1> ;
  assign mig_wstrb[13] = \<const1> ;
  assign mig_wstrb[12] = \<const1> ;
  assign mig_wstrb[11] = \<const1> ;
  assign mig_wstrb[10] = \<const1> ;
  assign mig_wstrb[9] = \<const1> ;
  assign mig_wstrb[8] = \<const1> ;
  assign mig_wstrb[7] = \<const1> ;
  assign mig_wstrb[6] = \<const1> ;
  assign mig_wstrb[5] = \<const1> ;
  assign mig_wstrb[4] = \<const1> ;
  assign mig_wstrb[3] = \<const1> ;
  assign mig_wstrb[2] = \<const1> ;
  assign mig_wstrb[1] = \<const1> ;
  assign mig_wstrb[0] = \<const1> ;
  assign mig_wvalid = \<const0> ;
  assign reset_n = \<const0> ;
  assign uart_araddr[31] = \<const0> ;
  assign uart_araddr[30] = \<const1> ;
  assign uart_araddr[29] = \<const0> ;
  assign uart_araddr[28] = \<const0> ;
  assign uart_araddr[27] = \<const0> ;
  assign uart_araddr[26] = \<const0> ;
  assign uart_araddr[25] = \<const0> ;
  assign uart_araddr[24] = \<const0> ;
  assign uart_araddr[23] = \<const0> ;
  assign uart_araddr[22] = \<const1> ;
  assign uart_araddr[21] = \<const1> ;
  assign uart_araddr[20] = \<const0> ;
  assign uart_araddr[19] = \<const0> ;
  assign uart_araddr[18] = \<const0> ;
  assign uart_araddr[17] = \<const0> ;
  assign uart_araddr[16] = \<const0> ;
  assign uart_araddr[15] = \<const0> ;
  assign uart_araddr[14] = \<const0> ;
  assign uart_araddr[13] = \<const0> ;
  assign uart_araddr[12] = \<const0> ;
  assign uart_araddr[11] = \<const0> ;
  assign uart_araddr[10] = \<const0> ;
  assign uart_araddr[9] = \<const0> ;
  assign uart_araddr[8] = \<const0> ;
  assign uart_araddr[7] = \<const0> ;
  assign uart_araddr[6] = \<const0> ;
  assign uart_araddr[5] = \<const0> ;
  assign uart_araddr[4] = \<const0> ;
  assign uart_araddr[3] = \^uart_araddr [3];
  assign uart_araddr[2] = \<const0> ;
  assign uart_araddr[1] = \<const0> ;
  assign uart_araddr[0] = \<const0> ;
  assign uart_awaddr[31] = \<const0> ;
  assign uart_awaddr[30] = \<const1> ;
  assign uart_awaddr[29] = \<const0> ;
  assign uart_awaddr[28] = \<const0> ;
  assign uart_awaddr[27] = \<const0> ;
  assign uart_awaddr[26] = \<const0> ;
  assign uart_awaddr[25] = \<const0> ;
  assign uart_awaddr[24] = \<const0> ;
  assign uart_awaddr[23] = \<const0> ;
  assign uart_awaddr[22] = \<const1> ;
  assign uart_awaddr[21] = \<const1> ;
  assign uart_awaddr[20] = \<const0> ;
  assign uart_awaddr[19] = \<const0> ;
  assign uart_awaddr[18] = \<const0> ;
  assign uart_awaddr[17] = \<const0> ;
  assign uart_awaddr[16] = \<const0> ;
  assign uart_awaddr[15] = \<const0> ;
  assign uart_awaddr[14] = \<const0> ;
  assign uart_awaddr[13] = \<const0> ;
  assign uart_awaddr[12] = \<const0> ;
  assign uart_awaddr[11] = \<const0> ;
  assign uart_awaddr[10] = \<const0> ;
  assign uart_awaddr[9] = \<const0> ;
  assign uart_awaddr[8] = \<const0> ;
  assign uart_awaddr[7] = \<const0> ;
  assign uart_awaddr[6] = \<const0> ;
  assign uart_awaddr[5] = \<const0> ;
  assign uart_awaddr[4] = \<const0> ;
  assign uart_awaddr[3] = \<const0> ;
  assign uart_awaddr[2] = \<const1> ;
  assign uart_awaddr[1] = \<const0> ;
  assign uart_awaddr[0] = \<const0> ;
  assign uart_bready = uart_awvalid;
  assign uart_wdata[31] = \<const0> ;
  assign uart_wdata[30] = \<const0> ;
  assign uart_wdata[29] = \<const0> ;
  assign uart_wdata[28] = \<const0> ;
  assign uart_wdata[27] = \<const0> ;
  assign uart_wdata[26] = \<const0> ;
  assign uart_wdata[25] = \<const0> ;
  assign uart_wdata[24] = \<const0> ;
  assign uart_wdata[23] = \<const0> ;
  assign uart_wdata[22] = \<const0> ;
  assign uart_wdata[21] = \<const0> ;
  assign uart_wdata[20] = \<const0> ;
  assign uart_wdata[19] = \<const0> ;
  assign uart_wdata[18] = \<const0> ;
  assign uart_wdata[17] = \<const0> ;
  assign uart_wdata[16] = \<const0> ;
  assign uart_wdata[15] = \<const0> ;
  assign uart_wdata[14] = \<const0> ;
  assign uart_wdata[13] = \<const0> ;
  assign uart_wdata[12] = \<const0> ;
  assign uart_wdata[11] = \<const0> ;
  assign uart_wdata[10] = \<const0> ;
  assign uart_wdata[9] = \<const0> ;
  assign uart_wdata[8] = \<const0> ;
  assign uart_wdata[7] = \<const0> ;
  assign uart_wdata[6] = \<const0> ;
  assign uart_wdata[5] = \<const0> ;
  assign uart_wdata[4] = \<const0> ;
  assign uart_wdata[3] = \<const0> ;
  assign uart_wdata[2] = \<const0> ;
  assign uart_wdata[1] = \<const0> ;
  assign uart_wdata[0] = \<const0> ;
  assign uart_wstrb[3] = \<const1> ;
  assign uart_wstrb[2] = \<const1> ;
  assign uart_wstrb[1] = \<const1> ;
  assign uart_wstrb[0] = \<const1> ;
  GND GND
       (.G(\<const0> ));
  VCC VCC
       (.P(\<const1> ));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_axi_core_mig inst
       (.clk(clk),
        .reset(reset),
        .uart_araddr(\^uart_araddr ),
        .uart_arready(uart_arready),
        .uart_arvalid(uart_arvalid),
        .uart_awready(uart_awready),
        .uart_awvalid(uart_awvalid),
        .uart_bresp(uart_bresp),
        .uart_bvalid(uart_bvalid),
        .uart_rdata({uart_rdata[3],uart_rdata[0]}),
        .uart_rready(uart_rready),
        .uart_rresp(uart_rresp),
        .uart_rvalid(uart_rvalid),
        .uart_wready(uart_wready),
        .uart_wvalid(uart_wvalid));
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
