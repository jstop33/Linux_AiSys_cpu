// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.2 (lin64) Build 4029153 Fri Oct 13 20:13:54 MDT 2023
// Date        : Fri Jul 25 16:04:40 2025
// Host        : fpgatest running 64-bit Ubuntu 20.04.6 LTS
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_1_cpu_io_top_0_0_sim_netlist.v
// Design      : design_1_cpu_io_top_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_Memory_axi
   (mig_awvalid,
    mig_wlast,
    mig_bready,
    mig_arvalid,
    mig_rready,
    reset,
    clk,
    mig_bresp,
    mig_bvalid,
    mig_awready,
    mig_wready,
    mig_arready,
    mig_rresp,
    mig_rvalid);
  output mig_awvalid;
  output mig_wlast;
  output mig_bready;
  output mig_arvalid;
  output mig_rready;
  input reset;
  input clk;
  input [1:0]mig_bresp;
  input mig_bvalid;
  input mig_awready;
  input mig_wready;
  input mig_arready;
  input [1:0]mig_rresp;
  input mig_rvalid;

  wire \FSM_sequential_state[0]_i_1_n_0 ;
  wire \FSM_sequential_state[1]_i_1_n_0 ;
  wire \FSM_sequential_state[1]_i_2_n_0 ;
  wire \FSM_sequential_state[1]_i_3_n_0 ;
  wire \FSM_sequential_state[2]_i_1_n_0 ;
  wire \FSM_sequential_state[2]_i_2_n_0 ;
  wire \FSM_sequential_state[2]_i_3_n_0 ;
  wire \FSM_sequential_state[2]_i_4_n_0 ;
  wire \FSM_sequential_state[2]_i_5_n_0 ;
  wire \FSM_sequential_state[2]_i_6_n_0 ;
  wire \FSM_sequential_state[2]_i_7_n_0 ;
  wire \FSM_sequential_state[2]_i_8_n_0 ;
  wire \FSM_sequential_state[2]_i_9_n_0 ;
  wire clk;
  wire mig_arready;
  wire mig_arvalid;
  wire mig_awready;
  wire mig_awvalid;
  wire mig_bready;
  wire [1:0]mig_bresp;
  wire mig_bvalid;
  wire mig_rready;
  wire [1:0]mig_rresp;
  wire mig_rvalid;
  wire mig_wlast;
  wire mig_wready;
  wire r_arvalid;
  wire r_awvalid;
  wire r_awvalid_reg_i_2_n_0;
  wire r_bready;
  wire r_rready_reg_i_1_n_0;
  wire r_wvalid_reg_i_1_n_0;
  wire reset;
  wire [2:0]state;
  wire [7:0]x_num_q;
  wire \x_num_q[3]_i_2_n_0 ;
  wire \x_num_q[3]_i_3_n_0 ;
  wire \x_num_q[3]_i_4_n_0 ;
  wire \x_num_q[3]_i_5__0_n_0 ;
  wire \x_num_q[3]_i_6_n_0 ;
  wire \x_num_q[3]_i_7_n_0 ;
  wire \x_num_q[7]_i_2_n_0 ;
  wire \x_num_q[7]_i_3_n_0 ;
  wire \x_num_q[7]_i_4_n_0 ;
  wire \x_num_q[7]_i_5_n_0 ;
  wire \x_num_q_reg[3]_i_1_n_0 ;
  wire \x_num_q_reg[3]_i_1_n_1 ;
  wire \x_num_q_reg[3]_i_1_n_2 ;
  wire \x_num_q_reg[3]_i_1_n_3 ;
  wire \x_num_q_reg[3]_i_1_n_4 ;
  wire \x_num_q_reg[3]_i_1_n_5 ;
  wire \x_num_q_reg[3]_i_1_n_6 ;
  wire \x_num_q_reg[3]_i_1_n_7 ;
  wire \x_num_q_reg[7]_i_1_n_1 ;
  wire \x_num_q_reg[7]_i_1_n_2 ;
  wire \x_num_q_reg[7]_i_1_n_3 ;
  wire \x_num_q_reg[7]_i_1_n_4 ;
  wire \x_num_q_reg[7]_i_1_n_5 ;
  wire \x_num_q_reg[7]_i_1_n_6 ;
  wire \x_num_q_reg[7]_i_1_n_7 ;
  wire [3:3]\NLW_x_num_q_reg[7]_i_1_CO_UNCONNECTED ;

  LUT6 #(
    .INIT(64'hFFFF00FF00003E00)) 
    \FSM_sequential_state[0]_i_1 
       (.I0(\FSM_sequential_state[2]_i_2_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(\FSM_sequential_state[2]_i_3_n_0 ),
        .I4(\FSM_sequential_state[2]_i_4_n_0 ),
        .I5(state[0]),
        .O(\FSM_sequential_state[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h1FFF1F1FC000C0C0)) 
    \FSM_sequential_state[1]_i_1 
       (.I0(state[2]),
        .I1(state[0]),
        .I2(\FSM_sequential_state[2]_i_3_n_0 ),
        .I3(\FSM_sequential_state[1]_i_2_n_0 ),
        .I4(\FSM_sequential_state[1]_i_3_n_0 ),
        .I5(state[1]),
        .O(\FSM_sequential_state[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h3A3A3A3A3A7A3A3A)) 
    \FSM_sequential_state[1]_i_2 
       (.I0(state[1]),
        .I1(state[2]),
        .I2(state[0]),
        .I3(mig_rresp[0]),
        .I4(mig_rvalid),
        .I5(mig_rresp[1]),
        .O(\FSM_sequential_state[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h44FFFF44FF0F0F44)) 
    \FSM_sequential_state[1]_i_3 
       (.I0(\FSM_sequential_state[2]_i_9_n_0 ),
        .I1(\FSM_sequential_state[2]_i_5_n_0 ),
        .I2(mig_arready),
        .I3(state[1]),
        .I4(state[2]),
        .I5(state[0]),
        .O(\FSM_sequential_state[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF0FFF00000100)) 
    \FSM_sequential_state[2]_i_1 
       (.I0(\FSM_sequential_state[2]_i_2_n_0 ),
        .I1(state[0]),
        .I2(state[1]),
        .I3(\FSM_sequential_state[2]_i_3_n_0 ),
        .I4(\FSM_sequential_state[2]_i_4_n_0 ),
        .I5(state[2]),
        .O(\FSM_sequential_state[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hFFFEFFFF)) 
    \FSM_sequential_state[2]_i_2 
       (.I0(x_num_q[1]),
        .I1(x_num_q[3]),
        .I2(x_num_q[2]),
        .I3(x_num_q[0]),
        .I4(\FSM_sequential_state[2]_i_5_n_0 ),
        .O(\FSM_sequential_state[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFAFCFFF0FAFCFF)) 
    \FSM_sequential_state[2]_i_3 
       (.I0(mig_awready),
        .I1(mig_wready),
        .I2(state[2]),
        .I3(state[1]),
        .I4(state[0]),
        .I5(\FSM_sequential_state[2]_i_6_n_0 ),
        .O(\FSM_sequential_state[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h00000000ABABEFAB)) 
    \FSM_sequential_state[2]_i_4 
       (.I0(\FSM_sequential_state[2]_i_7_n_0 ),
        .I1(\FSM_sequential_state[2]_i_8_n_0 ),
        .I2(mig_arready),
        .I3(\FSM_sequential_state[2]_i_5_n_0 ),
        .I4(\FSM_sequential_state[2]_i_9_n_0 ),
        .I5(\FSM_sequential_state[1]_i_2_n_0 ),
        .O(\FSM_sequential_state[2]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h0001)) 
    \FSM_sequential_state[2]_i_5 
       (.I0(x_num_q[6]),
        .I1(x_num_q[7]),
        .I2(x_num_q[5]),
        .I3(x_num_q[4]),
        .O(\FSM_sequential_state[2]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'h04)) 
    \FSM_sequential_state[2]_i_6 
       (.I0(mig_bresp[1]),
        .I1(mig_bvalid),
        .I2(mig_bresp[0]),
        .O(\FSM_sequential_state[2]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'h68)) 
    \FSM_sequential_state[2]_i_7 
       (.I0(state[1]),
        .I1(state[2]),
        .I2(state[0]),
        .O(\FSM_sequential_state[2]_i_7_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'hAB)) 
    \FSM_sequential_state[2]_i_8 
       (.I0(state[0]),
        .I1(state[2]),
        .I2(state[1]),
        .O(\FSM_sequential_state[2]_i_8_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'hFFFE)) 
    \FSM_sequential_state[2]_i_9 
       (.I0(x_num_q[0]),
        .I1(x_num_q[2]),
        .I2(x_num_q[3]),
        .I3(x_num_q[1]),
        .O(\FSM_sequential_state[2]_i_9_n_0 ));
  (* FSM_ENCODED_STATES = "IDLE:000,INPUT_DATA:101,INPUT_VALID:110,OUTPUT_DATA:010,OUTPUT_RESP:011,INPUT_ADDR:100,OUTPUT_ADDR:001" *) 
  FDRE \FSM_sequential_state_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\FSM_sequential_state[0]_i_1_n_0 ),
        .Q(state[0]),
        .R(reset));
  (* FSM_ENCODED_STATES = "IDLE:000,INPUT_DATA:101,INPUT_VALID:110,OUTPUT_DATA:010,OUTPUT_RESP:011,INPUT_ADDR:100,OUTPUT_ADDR:001" *) 
  FDRE \FSM_sequential_state_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\FSM_sequential_state[1]_i_1_n_0 ),
        .Q(state[1]),
        .R(reset));
  (* FSM_ENCODED_STATES = "IDLE:000,INPUT_DATA:101,INPUT_VALID:110,OUTPUT_DATA:010,OUTPUT_RESP:011,INPUT_ADDR:100,OUTPUT_ADDR:001" *) 
  FDRE \FSM_sequential_state_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\FSM_sequential_state[2]_i_1_n_0 ),
        .Q(state[2]),
        .R(reset));
  (* XILINX_LEGACY_PRIM = "LD" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE GND:CLR" *) 
  LDCE #(
    .INIT(1'b0)) 
    r_arvalid_reg
       (.CLR(1'b0),
        .D(r_arvalid),
        .G(r_awvalid_reg_i_2_n_0),
        .GE(1'b1),
        .Q(mig_arvalid));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'h04)) 
    r_arvalid_reg_i_1
       (.I0(state[1]),
        .I1(state[2]),
        .I2(state[0]),
        .O(r_arvalid));
  (* XILINX_LEGACY_PRIM = "LD" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE GND:CLR" *) 
  LDCE #(
    .INIT(1'b0)) 
    r_awvalid_reg
       (.CLR(1'b0),
        .D(r_awvalid),
        .G(r_awvalid_reg_i_2_n_0),
        .GE(1'b1),
        .Q(mig_awvalid));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'h04)) 
    r_awvalid_reg_i_1
       (.I0(state[1]),
        .I1(state[0]),
        .I2(state[2]),
        .O(r_awvalid));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'h7F)) 
    r_awvalid_reg_i_2
       (.I0(state[2]),
        .I1(state[1]),
        .I2(state[0]),
        .O(r_awvalid_reg_i_2_n_0));
  (* XILINX_LEGACY_PRIM = "LD" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE GND:CLR" *) 
  LDCE #(
    .INIT(1'b0)) 
    r_bready_reg
       (.CLR(1'b0),
        .D(r_bready),
        .G(r_awvalid_reg_i_2_n_0),
        .GE(1'b1),
        .Q(mig_bready));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'h20)) 
    r_bready_reg_i_1
       (.I0(state[0]),
        .I1(state[2]),
        .I2(state[1]),
        .O(r_bready));
  (* XILINX_LEGACY_PRIM = "LD" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE GND:CLR" *) 
  LDCE #(
    .INIT(1'b0)) 
    r_rready_reg
       (.CLR(1'b0),
        .D(r_rready_reg_i_1_n_0),
        .G(r_awvalid_reg_i_2_n_0),
        .GE(1'b1),
        .Q(mig_rready));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'h40)) 
    r_rready_reg_i_1
       (.I0(state[1]),
        .I1(state[2]),
        .I2(state[0]),
        .O(r_rready_reg_i_1_n_0));
  (* XILINX_LEGACY_PRIM = "LD" *) 
  (* XILINX_TRANSFORM_PINMAP = "VCC:GE GND:CLR" *) 
  LDCE #(
    .INIT(1'b0)) 
    r_wvalid_reg
       (.CLR(1'b0),
        .D(r_wvalid_reg_i_1_n_0),
        .G(r_awvalid_reg_i_2_n_0),
        .GE(1'b1),
        .Q(mig_wlast));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'h04)) 
    r_wvalid_reg_i_1
       (.I0(state[0]),
        .I1(state[1]),
        .I2(state[2]),
        .O(r_wvalid_reg_i_1_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFDFFFFF)) 
    \x_num_q[3]_i_2 
       (.I0(state[1]),
        .I1(state[2]),
        .I2(state[0]),
        .I3(mig_bresp[1]),
        .I4(mig_bvalid),
        .I5(mig_bresp[0]),
        .O(\x_num_q[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000040000000000)) 
    \x_num_q[3]_i_3 
       (.I0(mig_bresp[0]),
        .I1(mig_bvalid),
        .I2(mig_bresp[1]),
        .I3(state[0]),
        .I4(state[2]),
        .I5(state[1]),
        .O(\x_num_q[3]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \x_num_q[3]_i_4 
       (.I0(x_num_q[2]),
        .I1(x_num_q[3]),
        .O(\x_num_q[3]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \x_num_q[3]_i_5__0 
       (.I0(x_num_q[1]),
        .I1(x_num_q[2]),
        .O(\x_num_q[3]_i_5__0_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_num_q[3]_i_6 
       (.I0(\x_num_q[3]_i_3_n_0 ),
        .I1(x_num_q[1]),
        .O(\x_num_q[3]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_num_q[3]_i_7 
       (.I0(\x_num_q[3]_i_3_n_0 ),
        .I1(x_num_q[0]),
        .O(\x_num_q[3]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \x_num_q[7]_i_2 
       (.I0(x_num_q[7]),
        .I1(x_num_q[6]),
        .O(\x_num_q[7]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \x_num_q[7]_i_3 
       (.I0(x_num_q[5]),
        .I1(x_num_q[6]),
        .O(\x_num_q[7]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \x_num_q[7]_i_4 
       (.I0(x_num_q[4]),
        .I1(x_num_q[5]),
        .O(\x_num_q[7]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \x_num_q[7]_i_5 
       (.I0(x_num_q[3]),
        .I1(x_num_q[4]),
        .O(\x_num_q[7]_i_5_n_0 ));
  FDRE \x_num_q_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\x_num_q_reg[3]_i_1_n_7 ),
        .Q(x_num_q[0]),
        .R(reset));
  FDRE \x_num_q_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\x_num_q_reg[3]_i_1_n_6 ),
        .Q(x_num_q[1]),
        .R(reset));
  FDRE \x_num_q_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\x_num_q_reg[3]_i_1_n_5 ),
        .Q(x_num_q[2]),
        .R(reset));
  FDRE \x_num_q_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(\x_num_q_reg[3]_i_1_n_4 ),
        .Q(x_num_q[3]),
        .R(reset));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \x_num_q_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\x_num_q_reg[3]_i_1_n_0 ,\x_num_q_reg[3]_i_1_n_1 ,\x_num_q_reg[3]_i_1_n_2 ,\x_num_q_reg[3]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({x_num_q[2:1],\x_num_q[3]_i_2_n_0 ,\x_num_q[3]_i_3_n_0 }),
        .O({\x_num_q_reg[3]_i_1_n_4 ,\x_num_q_reg[3]_i_1_n_5 ,\x_num_q_reg[3]_i_1_n_6 ,\x_num_q_reg[3]_i_1_n_7 }),
        .S({\x_num_q[3]_i_4_n_0 ,\x_num_q[3]_i_5__0_n_0 ,\x_num_q[3]_i_6_n_0 ,\x_num_q[3]_i_7_n_0 }));
  FDRE \x_num_q_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(\x_num_q_reg[7]_i_1_n_7 ),
        .Q(x_num_q[4]),
        .R(reset));
  FDRE \x_num_q_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(\x_num_q_reg[7]_i_1_n_6 ),
        .Q(x_num_q[5]),
        .R(reset));
  FDRE \x_num_q_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(\x_num_q_reg[7]_i_1_n_5 ),
        .Q(x_num_q[6]),
        .R(reset));
  FDRE \x_num_q_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(\x_num_q_reg[7]_i_1_n_4 ),
        .Q(x_num_q[7]),
        .R(reset));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \x_num_q_reg[7]_i_1 
       (.CI(\x_num_q_reg[3]_i_1_n_0 ),
        .CO({\NLW_x_num_q_reg[7]_i_1_CO_UNCONNECTED [3],\x_num_q_reg[7]_i_1_n_1 ,\x_num_q_reg[7]_i_1_n_2 ,\x_num_q_reg[7]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,x_num_q[5:3]}),
        .O({\x_num_q_reg[7]_i_1_n_4 ,\x_num_q_reg[7]_i_1_n_5 ,\x_num_q_reg[7]_i_1_n_6 ,\x_num_q_reg[7]_i_1_n_7 }),
        .S({\x_num_q[7]_i_2_n_0 ,\x_num_q[7]_i_3_n_0 ,\x_num_q[7]_i_4_n_0 ,\x_num_q[7]_i_5_n_0 }));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_axi_core_mig
   (concat,
    Tx_concat,
    state,
    \FSM_sequential_state_reg[1]_0 ,
    uart_arvalid,
    uart_wvalid,
    uart_awvalid,
    uart_rresp_1_sp_1,
    uart_araddr,
    uart_rready,
    reset,
    concat_reg_0,
    clk,
    Tx_concat_reg_0,
    uart_bvalid,
    uart_bresp,
    uart_arready,
    uart_rvalid,
    uart_rdata,
    uart_wready,
    uart_awready,
    uart_rresp);
  output concat;
  output Tx_concat;
  output [2:0]state;
  output \FSM_sequential_state_reg[1]_0 ;
  output uart_arvalid;
  output uart_wvalid;
  output uart_awvalid;
  output uart_rresp_1_sp_1;
  output [0:0]uart_araddr;
  output uart_rready;
  input reset;
  input concat_reg_0;
  input clk;
  input Tx_concat_reg_0;
  input uart_bvalid;
  input [1:0]uart_bresp;
  input uart_arready;
  input uart_rvalid;
  input [1:0]uart_rdata;
  input uart_wready;
  input uart_awready;
  input [1:0]uart_rresp;

  wire \FSM_sequential_state[0]_i_1__0_n_0 ;
  wire \FSM_sequential_state[1]_i_1__0_n_0 ;
  wire \FSM_sequential_state[1]_i_2__0_n_0 ;
  wire \FSM_sequential_state[2]_i_10_n_0 ;
  wire \FSM_sequential_state[2]_i_11_n_0 ;
  wire \FSM_sequential_state[2]_i_1__0_n_0 ;
  wire \FSM_sequential_state[2]_i_2__0_n_0 ;
  wire \FSM_sequential_state[2]_i_3__0_n_0 ;
  wire \FSM_sequential_state[2]_i_4__0_n_0 ;
  wire \FSM_sequential_state[2]_i_5__0_n_0 ;
  wire \FSM_sequential_state[2]_i_6__0_n_0 ;
  wire \FSM_sequential_state[2]_i_7__0_n_0 ;
  wire \FSM_sequential_state[2]_i_8__0_n_0 ;
  wire \FSM_sequential_state[2]_i_9__0_n_0 ;
  wire \FSM_sequential_state_reg[1]_0 ;
  wire Tx_concat;
  wire Tx_concat_reg_0;
  wire clk;
  wire concat;
  wire concat_reg_0;
  wire next_Tx_concat;
  wire [15:0]num_of_read;
  wire \num_of_read[0]_i_1_n_0 ;
  wire \num_of_read[10]_i_1_n_0 ;
  wire \num_of_read[11]_i_1_n_0 ;
  wire \num_of_read[12]_i_1_n_0 ;
  wire \num_of_read[13]_i_1_n_0 ;
  wire \num_of_read[14]_i_1_n_0 ;
  wire \num_of_read[15]_i_1_n_0 ;
  wire \num_of_read[15]_i_2_n_0 ;
  wire \num_of_read[15]_i_5_n_0 ;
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
  wire uart_rresp_1_sn_1;
  wire uart_rvalid;
  wire uart_wready;
  wire uart_wvalid;
  wire uart_wvalid_INST_0_i_1_n_0;
  wire [7:0]x_num_q;
  wire \x_num_q[3]_i_2__0_n_0 ;
  wire \x_num_q[3]_i_3__0_n_0 ;
  wire \x_num_q[3]_i_4__0_n_0 ;
  wire \x_num_q[3]_i_5_n_0 ;
  wire \x_num_q[3]_i_6__0_n_0 ;
  wire \x_num_q[7]_i_2__0_n_0 ;
  wire \x_num_q[7]_i_3__0_n_0 ;
  wire \x_num_q[7]_i_4__0_n_0 ;
  wire \x_num_q[7]_i_5__0_n_0 ;
  wire \x_num_q_reg[3]_i_1_n_0 ;
  wire \x_num_q_reg[3]_i_1_n_1 ;
  wire \x_num_q_reg[3]_i_1_n_2 ;
  wire \x_num_q_reg[3]_i_1_n_3 ;
  wire \x_num_q_reg[3]_i_1_n_4 ;
  wire \x_num_q_reg[3]_i_1_n_5 ;
  wire \x_num_q_reg[3]_i_1_n_6 ;
  wire \x_num_q_reg[3]_i_1_n_7 ;
  wire \x_num_q_reg[7]_i_1_n_1 ;
  wire \x_num_q_reg[7]_i_1_n_2 ;
  wire \x_num_q_reg[7]_i_1_n_3 ;
  wire \x_num_q_reg[7]_i_1_n_4 ;
  wire \x_num_q_reg[7]_i_1_n_5 ;
  wire \x_num_q_reg[7]_i_1_n_6 ;
  wire \x_num_q_reg[7]_i_1_n_7 ;
  wire [3:2]\NLW_num_of_read_reg[15]_i_4_CO_UNCONNECTED ;
  wire [3:3]\NLW_num_of_read_reg[15]_i_4_O_UNCONNECTED ;
  wire [3:3]\NLW_x_num_q_reg[7]_i_1_CO_UNCONNECTED ;

  assign uart_rresp_1_sp_1 = uart_rresp_1_sn_1;
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT5 #(
    .INIT(32'h00FFBF00)) 
    \FSM_sequential_state[0]_i_1__0 
       (.I0(uart_arready),
        .I1(state[1]),
        .I2(state[2]),
        .I3(\FSM_sequential_state[2]_i_5__0_n_0 ),
        .I4(state[0]),
        .O(\FSM_sequential_state[0]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'hFF80FFFFFFC00000)) 
    \FSM_sequential_state[1]_i_1__0 
       (.I0(uart_rdata[1]),
        .I1(state[2]),
        .I2(state[0]),
        .I3(\FSM_sequential_state[1]_i_2__0_n_0 ),
        .I4(\FSM_sequential_state[2]_i_5__0_n_0 ),
        .I5(state[1]),
        .O(\FSM_sequential_state[1]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'hEF00EF0000FF0000)) 
    \FSM_sequential_state[1]_i_2__0 
       (.I0(state[0]),
        .I1(uart_arready),
        .I2(state[2]),
        .I3(uart_rresp_1_sn_1),
        .I4(uart_rdata[0]),
        .I5(state[1]),
        .O(\FSM_sequential_state[1]_i_2__0_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \FSM_sequential_state[2]_i_10 
       (.I0(x_num_q[6]),
        .I1(x_num_q[7]),
        .I2(x_num_q[4]),
        .I3(x_num_q[1]),
        .O(\FSM_sequential_state[2]_i_10_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'hDDD000D0)) 
    \FSM_sequential_state[2]_i_11 
       (.I0(state[2]),
        .I1(state[1]),
        .I2(uart_arready),
        .I3(state[0]),
        .I4(uart_rvalid),
        .O(\FSM_sequential_state[2]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'h0000004000000000)) 
    \FSM_sequential_state[2]_i_12 
       (.I0(state[1]),
        .I1(state[2]),
        .I2(state[0]),
        .I3(uart_bresp[1]),
        .I4(uart_bresp[0]),
        .I5(uart_bvalid),
        .O(next_Tx_concat));
  LUT6 #(
    .INIT(64'hDFDDFFFF0F000000)) 
    \FSM_sequential_state[2]_i_1__0 
       (.I0(state[1]),
        .I1(\FSM_sequential_state[2]_i_2__0_n_0 ),
        .I2(\FSM_sequential_state[2]_i_3__0_n_0 ),
        .I3(\FSM_sequential_state[2]_i_4__0_n_0 ),
        .I4(\FSM_sequential_state[2]_i_5__0_n_0 ),
        .I5(state[2]),
        .O(\FSM_sequential_state[2]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \FSM_sequential_state[2]_i_2__0 
       (.I0(state[0]),
        .I1(uart_arready),
        .O(\FSM_sequential_state[2]_i_2__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT5 #(
    .INIT(32'hFFFFFBFF)) 
    \FSM_sequential_state[2]_i_3__0 
       (.I0(\FSM_sequential_state[2]_i_6__0_n_0 ),
        .I1(state[1]),
        .I2(state[2]),
        .I3(concat),
        .I4(uart_rresp_1_sn_1),
        .O(\FSM_sequential_state[2]_i_3__0_n_0 ));
  LUT5 #(
    .INIT(32'h00000040)) 
    \FSM_sequential_state[2]_i_4__0 
       (.I0(num_of_read[15]),
        .I1(num_of_read[4]),
        .I2(num_of_read[6]),
        .I3(\FSM_sequential_state[2]_i_7__0_n_0 ),
        .I4(\FSM_sequential_state[2]_i_8__0_n_0 ),
        .O(\FSM_sequential_state[2]_i_4__0_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFF0051)) 
    \FSM_sequential_state[2]_i_5__0 
       (.I0(\FSM_sequential_state[2]_i_9__0_n_0 ),
        .I1(uart_wvalid_INST_0_i_1_n_0),
        .I2(\FSM_sequential_state[2]_i_10_n_0 ),
        .I3(\FSM_sequential_state_reg[1]_0 ),
        .I4(\FSM_sequential_state[2]_i_11_n_0 ),
        .I5(next_Tx_concat),
        .O(\FSM_sequential_state[2]_i_5__0_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \FSM_sequential_state[2]_i_6__0 
       (.I0(num_of_read[5]),
        .I1(num_of_read[8]),
        .I2(num_of_read[11]),
        .I3(num_of_read[13]),
        .I4(num_of_read[10]),
        .I5(num_of_read[9]),
        .O(\FSM_sequential_state[2]_i_6__0_n_0 ));
  LUT4 #(
    .INIT(16'hFFEF)) 
    \FSM_sequential_state[2]_i_7__0 
       (.I0(num_of_read[3]),
        .I1(num_of_read[12]),
        .I2(num_of_read[7]),
        .I3(num_of_read[14]),
        .O(\FSM_sequential_state[2]_i_7__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'h7F)) 
    \FSM_sequential_state[2]_i_8__0 
       (.I0(num_of_read[1]),
        .I1(num_of_read[2]),
        .I2(num_of_read[0]),
        .O(\FSM_sequential_state[2]_i_8__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hDF)) 
    \FSM_sequential_state[2]_i_9__0 
       (.I0(uart_wready),
        .I1(state[0]),
        .I2(uart_awready),
        .O(\FSM_sequential_state[2]_i_9__0_n_0 ));
  (* FSM_ENCODED_STATES = "READ_STAT_DATA_Rx:001,INPUT_DATA:011,TRANSMITTING:101,INPUT_ADDR:010,READ_STAT_ADDR_Rx:000,READ_STAT_DATA:111,READ_STAT_ADDR:110,IDLE:100" *) 
  FDRE \FSM_sequential_state_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\FSM_sequential_state[0]_i_1__0_n_0 ),
        .Q(state[0]),
        .R(reset));
  (* FSM_ENCODED_STATES = "READ_STAT_DATA_Rx:001,INPUT_DATA:011,TRANSMITTING:101,INPUT_ADDR:010,READ_STAT_ADDR_Rx:000,READ_STAT_DATA:111,READ_STAT_ADDR:110,IDLE:100" *) 
  FDRE \FSM_sequential_state_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\FSM_sequential_state[1]_i_1__0_n_0 ),
        .Q(state[1]),
        .R(reset));
  (* FSM_ENCODED_STATES = "READ_STAT_DATA_Rx:001,INPUT_DATA:011,TRANSMITTING:101,INPUT_ADDR:010,READ_STAT_ADDR_Rx:000,READ_STAT_DATA:111,READ_STAT_ADDR:110,IDLE:100" *) 
  FDRE \FSM_sequential_state_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\FSM_sequential_state[2]_i_1__0_n_0 ),
        .Q(state[2]),
        .R(reset));
  FDRE Tx_concat_reg
       (.C(clk),
        .CE(1'b1),
        .D(Tx_concat_reg_0),
        .Q(Tx_concat),
        .R(reset));
  FDRE concat_reg
       (.C(clk),
        .CE(1'b1),
        .D(concat_reg_0),
        .Q(concat),
        .R(reset));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \num_of_read[0]_i_1 
       (.I0(num_of_read[0]),
        .O(\num_of_read[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \num_of_read[10]_i_1 
       (.I0(\num_of_read_reg[12]_i_2_n_6 ),
        .I1(\num_of_read[15]_i_5_n_0 ),
        .O(\num_of_read[10]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \num_of_read[11]_i_1 
       (.I0(\num_of_read_reg[12]_i_2_n_5 ),
        .I1(\num_of_read[15]_i_5_n_0 ),
        .O(\num_of_read[11]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \num_of_read[12]_i_1 
       (.I0(\num_of_read_reg[12]_i_2_n_4 ),
        .I1(\num_of_read[15]_i_5_n_0 ),
        .O(\num_of_read[12]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \num_of_read[13]_i_1 
       (.I0(\num_of_read_reg[15]_i_4_n_7 ),
        .I1(\num_of_read[15]_i_5_n_0 ),
        .O(\num_of_read[13]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \num_of_read[14]_i_1 
       (.I0(\num_of_read_reg[15]_i_4_n_6 ),
        .I1(\num_of_read[15]_i_5_n_0 ),
        .O(\num_of_read[14]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00200000)) 
    \num_of_read[15]_i_1 
       (.I0(state[1]),
        .I1(state[2]),
        .I2(uart_rvalid),
        .I3(uart_rresp_1_sn_1),
        .I4(concat),
        .O(\num_of_read[15]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \num_of_read[15]_i_2 
       (.I0(\num_of_read_reg[15]_i_4_n_5 ),
        .I1(\num_of_read[15]_i_5_n_0 ),
        .O(\num_of_read[15]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'hEF)) 
    \num_of_read[15]_i_3 
       (.I0(uart_rresp[1]),
        .I1(uart_rresp[0]),
        .I2(state[0]),
        .O(uart_rresp_1_sn_1));
  LUT6 #(
    .INIT(64'h0000000000001000)) 
    \num_of_read[15]_i_5 
       (.I0(\FSM_sequential_state[2]_i_8__0_n_0 ),
        .I1(\FSM_sequential_state[2]_i_7__0_n_0 ),
        .I2(num_of_read[6]),
        .I3(num_of_read[4]),
        .I4(num_of_read[15]),
        .I5(\FSM_sequential_state[2]_i_6__0_n_0 ),
        .O(\num_of_read[15]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \num_of_read[1]_i_1 
       (.I0(\num_of_read_reg[4]_i_2_n_7 ),
        .I1(\num_of_read[15]_i_5_n_0 ),
        .O(\num_of_read[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \num_of_read[2]_i_1 
       (.I0(\num_of_read_reg[4]_i_2_n_6 ),
        .I1(\num_of_read[15]_i_5_n_0 ),
        .O(\num_of_read[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \num_of_read[3]_i_1 
       (.I0(\num_of_read_reg[4]_i_2_n_5 ),
        .I1(\num_of_read[15]_i_5_n_0 ),
        .O(\num_of_read[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \num_of_read[4]_i_1 
       (.I0(\num_of_read_reg[4]_i_2_n_4 ),
        .I1(\num_of_read[15]_i_5_n_0 ),
        .O(\num_of_read[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \num_of_read[5]_i_1 
       (.I0(\num_of_read_reg[8]_i_2_n_7 ),
        .I1(\num_of_read[15]_i_5_n_0 ),
        .O(\num_of_read[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \num_of_read[6]_i_1 
       (.I0(\num_of_read_reg[8]_i_2_n_6 ),
        .I1(\num_of_read[15]_i_5_n_0 ),
        .O(\num_of_read[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \num_of_read[7]_i_1 
       (.I0(\num_of_read_reg[8]_i_2_n_5 ),
        .I1(\num_of_read[15]_i_5_n_0 ),
        .O(\num_of_read[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \num_of_read[8]_i_1 
       (.I0(\num_of_read_reg[8]_i_2_n_4 ),
        .I1(\num_of_read[15]_i_5_n_0 ),
        .O(\num_of_read[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \num_of_read[9]_i_1 
       (.I0(\num_of_read_reg[12]_i_2_n_7 ),
        .I1(\num_of_read[15]_i_5_n_0 ),
        .O(\num_of_read[9]_i_1_n_0 ));
  FDRE \num_of_read_reg[0] 
       (.C(clk),
        .CE(\num_of_read[15]_i_1_n_0 ),
        .D(\num_of_read[0]_i_1_n_0 ),
        .Q(num_of_read[0]),
        .R(reset));
  FDRE \num_of_read_reg[10] 
       (.C(clk),
        .CE(\num_of_read[15]_i_1_n_0 ),
        .D(\num_of_read[10]_i_1_n_0 ),
        .Q(num_of_read[10]),
        .R(reset));
  FDRE \num_of_read_reg[11] 
       (.C(clk),
        .CE(\num_of_read[15]_i_1_n_0 ),
        .D(\num_of_read[11]_i_1_n_0 ),
        .Q(num_of_read[11]),
        .R(reset));
  FDRE \num_of_read_reg[12] 
       (.C(clk),
        .CE(\num_of_read[15]_i_1_n_0 ),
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
        .CE(\num_of_read[15]_i_1_n_0 ),
        .D(\num_of_read[13]_i_1_n_0 ),
        .Q(num_of_read[13]),
        .R(reset));
  FDRE \num_of_read_reg[14] 
       (.C(clk),
        .CE(\num_of_read[15]_i_1_n_0 ),
        .D(\num_of_read[14]_i_1_n_0 ),
        .Q(num_of_read[14]),
        .R(reset));
  FDRE \num_of_read_reg[15] 
       (.C(clk),
        .CE(\num_of_read[15]_i_1_n_0 ),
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
        .CE(\num_of_read[15]_i_1_n_0 ),
        .D(\num_of_read[1]_i_1_n_0 ),
        .Q(num_of_read[1]),
        .R(reset));
  FDRE \num_of_read_reg[2] 
       (.C(clk),
        .CE(\num_of_read[15]_i_1_n_0 ),
        .D(\num_of_read[2]_i_1_n_0 ),
        .Q(num_of_read[2]),
        .R(reset));
  FDRE \num_of_read_reg[3] 
       (.C(clk),
        .CE(\num_of_read[15]_i_1_n_0 ),
        .D(\num_of_read[3]_i_1_n_0 ),
        .Q(num_of_read[3]),
        .R(reset));
  FDRE \num_of_read_reg[4] 
       (.C(clk),
        .CE(\num_of_read[15]_i_1_n_0 ),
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
        .CE(\num_of_read[15]_i_1_n_0 ),
        .D(\num_of_read[5]_i_1_n_0 ),
        .Q(num_of_read[5]),
        .R(reset));
  FDRE \num_of_read_reg[6] 
       (.C(clk),
        .CE(\num_of_read[15]_i_1_n_0 ),
        .D(\num_of_read[6]_i_1_n_0 ),
        .Q(num_of_read[6]),
        .R(reset));
  FDRE \num_of_read_reg[7] 
       (.C(clk),
        .CE(\num_of_read[15]_i_1_n_0 ),
        .D(\num_of_read[7]_i_1_n_0 ),
        .Q(num_of_read[7]),
        .R(reset));
  FDRE \num_of_read_reg[8] 
       (.C(clk),
        .CE(\num_of_read[15]_i_1_n_0 ),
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
        .CE(\num_of_read[15]_i_1_n_0 ),
        .D(\num_of_read[9]_i_1_n_0 ),
        .Q(num_of_read[9]),
        .R(reset));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \uart_araddr[3]_INST_0 
       (.I0(state[2]),
        .I1(state[1]),
        .O(uart_araddr));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'h0D)) 
    uart_arvalid_INST_0
       (.I0(state[2]),
        .I1(state[1]),
        .I2(state[0]),
        .O(uart_arvalid));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT2 #(
    .INIT(4'h2)) 
    uart_bready_INST_0
       (.I0(state[2]),
        .I1(state[1]),
        .O(uart_awvalid));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hD0)) 
    uart_rready_INST_0
       (.I0(state[2]),
        .I1(state[1]),
        .I2(state[0]),
        .O(uart_rready));
  LUT6 #(
    .INIT(64'h00000000FFFFFFFD)) 
    uart_wvalid_INST_0
       (.I0(uart_wvalid_INST_0_i_1_n_0),
        .I1(x_num_q[6]),
        .I2(x_num_q[7]),
        .I3(x_num_q[4]),
        .I4(x_num_q[1]),
        .I5(\FSM_sequential_state_reg[1]_0 ),
        .O(uart_wvalid));
  LUT4 #(
    .INIT(16'h0001)) 
    uart_wvalid_INST_0_i_1
       (.I0(x_num_q[0]),
        .I1(x_num_q[5]),
        .I2(x_num_q[3]),
        .I3(x_num_q[2]),
        .O(uart_wvalid_INST_0_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'hB)) 
    uart_wvalid_INST_0_i_2
       (.I0(state[1]),
        .I1(state[2]),
        .O(\FSM_sequential_state_reg[1]_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFF7FFFF)) 
    \x_num_q[3]_i_2__0 
       (.I0(Tx_concat),
        .I1(uart_bvalid),
        .I2(uart_bresp[0]),
        .I3(uart_bresp[1]),
        .I4(state[0]),
        .I5(\FSM_sequential_state_reg[1]_0 ),
        .O(\x_num_q[3]_i_2__0_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \x_num_q[3]_i_3__0 
       (.I0(x_num_q[2]),
        .I1(x_num_q[3]),
        .O(\x_num_q[3]_i_3__0_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \x_num_q[3]_i_4__0 
       (.I0(x_num_q[1]),
        .I1(x_num_q[2]),
        .O(\x_num_q[3]_i_4__0_n_0 ));
  LUT3 #(
    .INIT(8'h78)) 
    \x_num_q[3]_i_5 
       (.I0(next_Tx_concat),
        .I1(Tx_concat),
        .I2(x_num_q[1]),
        .O(\x_num_q[3]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'h78)) 
    \x_num_q[3]_i_6__0 
       (.I0(next_Tx_concat),
        .I1(Tx_concat),
        .I2(x_num_q[0]),
        .O(\x_num_q[3]_i_6__0_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \x_num_q[7]_i_2__0 
       (.I0(x_num_q[7]),
        .I1(x_num_q[6]),
        .O(\x_num_q[7]_i_2__0_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \x_num_q[7]_i_3__0 
       (.I0(x_num_q[5]),
        .I1(x_num_q[6]),
        .O(\x_num_q[7]_i_3__0_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \x_num_q[7]_i_4__0 
       (.I0(x_num_q[4]),
        .I1(x_num_q[5]),
        .O(\x_num_q[7]_i_4__0_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \x_num_q[7]_i_5__0 
       (.I0(x_num_q[3]),
        .I1(x_num_q[4]),
        .O(\x_num_q[7]_i_5__0_n_0 ));
  FDRE \x_num_q_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\x_num_q_reg[3]_i_1_n_7 ),
        .Q(x_num_q[0]),
        .R(reset));
  FDRE \x_num_q_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\x_num_q_reg[3]_i_1_n_6 ),
        .Q(x_num_q[1]),
        .R(reset));
  FDRE \x_num_q_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\x_num_q_reg[3]_i_1_n_5 ),
        .Q(x_num_q[2]),
        .R(reset));
  FDRE \x_num_q_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(\x_num_q_reg[3]_i_1_n_4 ),
        .Q(x_num_q[3]),
        .R(reset));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \x_num_q_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\x_num_q_reg[3]_i_1_n_0 ,\x_num_q_reg[3]_i_1_n_1 ,\x_num_q_reg[3]_i_1_n_2 ,\x_num_q_reg[3]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({x_num_q[2:1],\x_num_q[3]_i_2__0_n_0 ,x_num_q[0]}),
        .O({\x_num_q_reg[3]_i_1_n_4 ,\x_num_q_reg[3]_i_1_n_5 ,\x_num_q_reg[3]_i_1_n_6 ,\x_num_q_reg[3]_i_1_n_7 }),
        .S({\x_num_q[3]_i_3__0_n_0 ,\x_num_q[3]_i_4__0_n_0 ,\x_num_q[3]_i_5_n_0 ,\x_num_q[3]_i_6__0_n_0 }));
  FDRE \x_num_q_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(\x_num_q_reg[7]_i_1_n_7 ),
        .Q(x_num_q[4]),
        .R(reset));
  FDRE \x_num_q_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(\x_num_q_reg[7]_i_1_n_6 ),
        .Q(x_num_q[5]),
        .R(reset));
  FDRE \x_num_q_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(\x_num_q_reg[7]_i_1_n_5 ),
        .Q(x_num_q[6]),
        .R(reset));
  FDRE \x_num_q_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(\x_num_q_reg[7]_i_1_n_4 ),
        .Q(x_num_q[7]),
        .R(reset));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \x_num_q_reg[7]_i_1 
       (.CI(\x_num_q_reg[3]_i_1_n_0 ),
        .CO({\NLW_x_num_q_reg[7]_i_1_CO_UNCONNECTED [3],\x_num_q_reg[7]_i_1_n_1 ,\x_num_q_reg[7]_i_1_n_2 ,\x_num_q_reg[7]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,x_num_q[5:3]}),
        .O({\x_num_q_reg[7]_i_1_n_4 ,\x_num_q_reg[7]_i_1_n_5 ,\x_num_q_reg[7]_i_1_n_6 ,\x_num_q_reg[7]_i_1_n_7 }),
        .S({\x_num_q[7]_i_2__0_n_0 ,\x_num_q[7]_i_3__0_n_0 ,\x_num_q[7]_i_4__0_n_0 ,\x_num_q[7]_i_5__0_n_0 }));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_cpu_io_top
   (mig_awvalid,
    mig_wlast,
    mig_bready,
    mig_arvalid,
    mig_rready,
    uart_arvalid,
    uart_wvalid,
    uart_awvalid,
    uart_araddr,
    uart_rready,
    uart_bvalid,
    uart_bresp,
    uart_rvalid,
    reset,
    clk,
    uart_arready,
    uart_rdata,
    uart_wready,
    uart_awready,
    uart_rresp,
    mig_bresp,
    mig_bvalid,
    mig_awready,
    mig_wready,
    mig_arready,
    mig_rresp,
    mig_rvalid);
  output mig_awvalid;
  output mig_wlast;
  output mig_bready;
  output mig_arvalid;
  output mig_rready;
  output uart_arvalid;
  output uart_wvalid;
  output uart_awvalid;
  output [0:0]uart_araddr;
  output uart_rready;
  input uart_bvalid;
  input [1:0]uart_bresp;
  input uart_rvalid;
  input reset;
  input clk;
  input uart_arready;
  input [1:0]uart_rdata;
  input uart_wready;
  input uart_awready;
  input [1:0]uart_rresp;
  input [1:0]mig_bresp;
  input mig_bvalid;
  input mig_awready;
  input mig_wready;
  input mig_arready;
  input [1:0]mig_rresp;
  input mig_rvalid;

  wire Tx_concat;
  wire Tx_concat_i_1_n_0;
  wire clk;
  wire concat;
  wire concat_i_1_n_0;
  wire mig_arready;
  wire mig_arvalid;
  wire mig_awready;
  wire mig_awvalid;
  wire mig_bready;
  wire [1:0]mig_bresp;
  wire mig_bvalid;
  wire mig_rready;
  wire [1:0]mig_rresp;
  wire mig_rvalid;
  wire mig_wlast;
  wire mig_wready;
  wire nolabel_line136_n_5;
  wire nolabel_line136_n_9;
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

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_Memory_axi NUUT
       (.clk(clk),
        .mig_arready(mig_arready),
        .mig_arvalid(mig_arvalid),
        .mig_awready(mig_awready),
        .mig_awvalid(mig_awvalid),
        .mig_bready(mig_bready),
        .mig_bresp(mig_bresp),
        .mig_bvalid(mig_bvalid),
        .mig_rready(mig_rready),
        .mig_rresp(mig_rresp),
        .mig_rvalid(mig_rvalid),
        .mig_wlast(mig_wlast),
        .mig_wready(mig_wready),
        .reset(reset));
  LUT6 #(
    .INIT(64'hFFFFFDFF00000200)) 
    Tx_concat_i_1
       (.I0(uart_bvalid),
        .I1(uart_bresp[0]),
        .I2(uart_bresp[1]),
        .I3(state[0]),
        .I4(nolabel_line136_n_5),
        .I5(Tx_concat),
        .O(Tx_concat_i_1_n_0));
  LUT5 #(
    .INIT(32'hFFDF0020)) 
    concat_i_1
       (.I0(state[1]),
        .I1(state[2]),
        .I2(uart_rvalid),
        .I3(nolabel_line136_n_9),
        .I4(concat),
        .O(concat_i_1_n_0));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_axi_core_mig nolabel_line136
       (.\FSM_sequential_state_reg[1]_0 (nolabel_line136_n_5),
        .Tx_concat(Tx_concat),
        .Tx_concat_reg_0(Tx_concat_i_1_n_0),
        .clk(clk),
        .concat(concat),
        .concat_reg_0(concat_i_1_n_0),
        .reset(reset),
        .state(state),
        .uart_araddr(uart_araddr),
        .uart_arready(uart_arready),
        .uart_arvalid(uart_arvalid),
        .uart_awready(uart_awready),
        .uart_awvalid(uart_awvalid),
        .uart_bresp(uart_bresp),
        .uart_bvalid(uart_bvalid),
        .uart_rdata(uart_rdata),
        .uart_rready(uart_rready),
        .uart_rresp(uart_rresp),
        .uart_rresp_1_sp_1(nolabel_line136_n_9),
        .uart_rvalid(uart_rvalid),
        .uart_wready(uart_wready),
        .uart_wvalid(uart_wvalid));
endmodule

(* CHECK_LICENSE_TYPE = "design_1_cpu_io_top_0_0,cpu_io_top,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "cpu_io_top,Vivado 2023.2" *) 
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
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig WDATA" *) output [63:0]mig_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig WSTRB" *) output [7:0]mig_wstrb;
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
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig RDATA" *) input [63:0]mig_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig RRESP" *) input [1:0]mig_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig RLAST" *) input mig_rlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig RVALID" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME mig, DATA_WIDTH 64, PROTOCOL AXI4, FREQ_HZ 81247969, ID_WIDTH 4, ADDR_WIDTH 28, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 2, NUM_WRITE_OUTSTANDING 2, MAX_BURST_LENGTH 256, PHASE 0, CLK_DOMAIN design_1_mig_7series_0_0_ui_clk, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *) input mig_rvalid;

  wire \<const0> ;
  wire \<const1> ;
  wire clk;
  wire mig_arready;
  wire mig_arvalid;
  wire mig_awready;
  wire mig_awvalid;
  wire mig_bready;
  wire [1:0]mig_bresp;
  wire mig_bvalid;
  wire mig_rready;
  wire [1:0]mig_rresp;
  wire mig_rvalid;
  wire mig_wlast;
  wire mig_wready;
  wire reset;
  wire reset_n;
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
  assign mig_arlen[2] = \<const0> ;
  assign mig_arlen[1] = \<const0> ;
  assign mig_arlen[0] = \<const0> ;
  assign mig_arlock = \<const0> ;
  assign mig_arprot[2] = \<const0> ;
  assign mig_arprot[1] = \<const0> ;
  assign mig_arprot[0] = \<const0> ;
  assign mig_arsize[2] = \<const0> ;
  assign mig_arsize[1] = \<const1> ;
  assign mig_arsize[0] = \<const1> ;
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
  assign mig_awcache[3] = \<const1> ;
  assign mig_awcache[2] = \<const1> ;
  assign mig_awcache[1] = \<const1> ;
  assign mig_awcache[0] = \<const1> ;
  assign mig_awid[3] = \<const0> ;
  assign mig_awid[2] = \<const0> ;
  assign mig_awid[1] = \<const0> ;
  assign mig_awid[0] = \<const0> ;
  assign mig_awlen[7] = \<const0> ;
  assign mig_awlen[6] = \<const0> ;
  assign mig_awlen[5] = \<const0> ;
  assign mig_awlen[4] = \<const0> ;
  assign mig_awlen[3] = \<const0> ;
  assign mig_awlen[2] = \<const0> ;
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
  assign mig_awsize[1] = \<const1> ;
  assign mig_awsize[0] = \<const1> ;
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
  assign mig_wstrb[7] = \<const1> ;
  assign mig_wstrb[6] = \<const1> ;
  assign mig_wstrb[5] = \<const1> ;
  assign mig_wstrb[4] = \<const1> ;
  assign mig_wstrb[3] = \<const1> ;
  assign mig_wstrb[2] = \<const1> ;
  assign mig_wstrb[1] = \<const1> ;
  assign mig_wstrb[0] = \<const1> ;
  assign mig_wvalid = mig_wlast;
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
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_cpu_io_top inst
       (.clk(clk),
        .mig_arready(mig_arready),
        .mig_arvalid(mig_arvalid),
        .mig_awready(mig_awready),
        .mig_awvalid(mig_awvalid),
        .mig_bready(mig_bready),
        .mig_bresp(mig_bresp),
        .mig_bvalid(mig_bvalid),
        .mig_rready(mig_rready),
        .mig_rresp(mig_rresp),
        .mig_rvalid(mig_rvalid),
        .mig_wlast(mig_wlast),
        .mig_wready(mig_wready),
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
  LUT1 #(
    .INIT(2'h1)) 
    reset_n_INST_0
       (.I0(reset),
        .O(reset_n));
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
