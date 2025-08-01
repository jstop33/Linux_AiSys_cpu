//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2023.2 (lin64) Build 4029153 Fri Oct 13 20:13:54 MDT 2023
//Date        : Fri Aug  1 21:12:05 2025
//Host        : fpgatest running 64-bit Ubuntu 20.04.6 LTS
//Command     : generate_target design_2_wrapper.bd
//Design      : design_2_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module design_2_wrapper
   (Clk_0,
    Reset_N_0,
    is_halted_0,
    num_inst_0,
    output_port_0,
    output_valid_0,
    p_next_inc_0);
  input Clk_0;
  input Reset_N_0;
  output is_halted_0;
  output [15:0]num_inst_0;
  output [15:0]output_port_0;
  output output_valid_0;
  output [15:0]p_next_inc_0;

  wire Clk_0;
  wire Reset_N_0;
  wire is_halted_0;
  wire [15:0]num_inst_0;
  wire [15:0]output_port_0;
  wire output_valid_0;
  wire [15:0]p_next_inc_0;

  design_2 design_2_i
       (.Clk_0(Clk_0),
        .Reset_N_0(Reset_N_0),
        .is_halted_0(is_halted_0),
        .num_inst_0(num_inst_0),
        .output_port_0(output_port_0),
        .output_valid_0(output_valid_0),
        .p_next_inc_0(p_next_inc_0));
endmodule
