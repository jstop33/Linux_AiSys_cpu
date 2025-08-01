// (c) Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// (c) Copyright 2022-2025 Advanced Micro Devices, Inc. All rights reserved.
// 
// This file contains confidential and proprietary information
// of AMD and is protected under U.S. and international copyright
// and other intellectual property laws.
// 
// DISCLAIMER
// This disclaimer is not a license and does not grant any
// rights to the materials distributed herewith. Except as
// otherwise provided in a valid license issued to you by
// AMD, and to the maximum extent permitted by applicable
// law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
// WITH ALL FAULTS, AND AMD HEREBY DISCLAIMS ALL WARRANTIES
// AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
// BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
// INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
// (2) AMD shall not be liable (whether in contract or tort,
// including negligence, or under any other theory of
// liability) for any loss or damage of any kind or nature
// related to, arising under or in connection with these
// materials, including for any direct, or any indirect,
// special, incidental, or consequential loss or damage
// (including loss of data, profits, goodwill, or any type of
// loss or damage suffered as a result of any action brought
// by a third party) even if such damage or loss was
// reasonably foreseeable or AMD had been advised of the
// possibility of the same.
// 
// CRITICAL APPLICATIONS
// AMD products are not designed or intended to be fail-
// safe, or for use in any application requiring fail-safe
// performance, such as life-support or safety devices or
// systems, Class III medical devices, nuclear facilities,
// applications related to the deployment of airbags, or any
// other applications that could lead to death, personal
// injury, or severe property or environmental damage
// (individually and collectively, "Critical
// Applications"). Customer assumes the sole risk and
// liability of any use of AMD products in Critical
// Applications, subject only to applicable laws and
// regulations governing limitations on product liability.
// 
// THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
// PART OF THIS FILE AT ALL TIMES.
// 
// DO NOT MODIFY THIS FILE.


// IP VLNV: xilinx.com:module_ref:cpu:1.0
// IP Revision: 1

`timescale 1ns/1ps

(* IP_DEFINITION_SOURCE = "module_ref" *)
(* DowngradeIPIdentifiedWarnings = "yes" *)
module design_2_cpu_0_0 (
  Clk,
  Reset_N,
  i_readM,
  i_writeM,
  i_address,
  in_i_data,
  out_i_data,
  i_data_valid,
  d_readM,
  d_writeM,
  d_address,
  in_d_data,
  out_d_data,
  d_data_valid,
  num_inst,
  output_port,
  output_valid,
  is_halted,
  p_next_inc,
  d_data_addra,
  d_data_clka,
  d_data_dina,
  d_data_douta,
  d_data_ena,
  d_data_wea,
  d_tag_addra,
  d_tag_clka,
  d_tag_dina,
  d_tag_douta,
  d_tag_ena,
  d_tag_wea,
  i_data_addra,
  i_data_clka,
  i_data_dina,
  i_data_douta,
  i_data_ena,
  i_data_wea,
  i_tag_addra,
  i_tag_clka,
  i_tag_dina,
  i_tag_douta,
  i_tag_ena,
  i_tag_wea,
  p_c_t_cpu_i_data,
  p_c_i_address,
  p_c_i_readM,
  p_c_i_data_valid,
  p_IFflush,
  p_data_douta_buf,
  p_tag_douta_buf,
  p_bo,
  p_address
);

(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME Clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_2_Clk_0, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 Clk CLK" *)
input wire Clk;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME Reset_N, POLARITY ACTIVE_LOW, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 Reset_N RST" *)
input wire Reset_N;
output wire i_readM;
output wire i_writeM;
output wire [15 : 0] i_address;
input wire [63 : 0] in_i_data;
output wire [63 : 0] out_i_data;
input wire i_data_valid;
output wire d_readM;
output wire d_writeM;
output wire [15 : 0] d_address;
input wire [63 : 0] in_d_data;
output wire [63 : 0] out_d_data;
input wire d_data_valid;
output wire [15 : 0] num_inst;
output wire [15 : 0] output_port;
output wire output_valid;
output wire is_halted;
output wire [15 : 0] p_next_inc;
output wire [12 : 0] d_data_addra;
output wire d_data_clka;
output wire [63 : 0] d_data_dina;
input wire [63 : 0] d_data_douta;
output wire d_data_ena;
output wire d_data_wea;
output wire [12 : 0] d_tag_addra;
output wire d_tag_clka;
output wire [11 : 0] d_tag_dina;
input wire [11 : 0] d_tag_douta;
output wire d_tag_ena;
output wire d_tag_wea;
output wire [12 : 0] i_data_addra;
output wire i_data_clka;
output wire [63 : 0] i_data_dina;
input wire [63 : 0] i_data_douta;
output wire i_data_ena;
output wire i_data_wea;
output wire [12 : 0] i_tag_addra;
output wire i_tag_clka;
output wire [11 : 0] i_tag_dina;
input wire [11 : 0] i_tag_douta;
output wire i_tag_ena;
output wire i_tag_wea;
output wire [15 : 0] p_c_t_cpu_i_data;
output wire [15 : 0] p_c_i_address;
output wire p_c_i_readM;
output wire p_c_i_data_valid;
output wire p_IFflush;
output wire [63 : 0] p_data_douta_buf;
output wire [11 : 0] p_tag_douta_buf;
output wire [1 : 0] p_bo;
output wire [15 : 0] p_address;

  cpu inst (
    .Clk(Clk),
    .Reset_N(Reset_N),
    .i_readM(i_readM),
    .i_writeM(i_writeM),
    .i_address(i_address),
    .in_i_data(in_i_data),
    .out_i_data(out_i_data),
    .i_data_valid(i_data_valid),
    .d_readM(d_readM),
    .d_writeM(d_writeM),
    .d_address(d_address),
    .in_d_data(in_d_data),
    .out_d_data(out_d_data),
    .d_data_valid(d_data_valid),
    .num_inst(num_inst),
    .output_port(output_port),
    .output_valid(output_valid),
    .is_halted(is_halted),
    .p_next_inc(p_next_inc),
    .d_data_addra(d_data_addra),
    .d_data_clka(d_data_clka),
    .d_data_dina(d_data_dina),
    .d_data_douta(d_data_douta),
    .d_data_ena(d_data_ena),
    .d_data_wea(d_data_wea),
    .d_tag_addra(d_tag_addra),
    .d_tag_clka(d_tag_clka),
    .d_tag_dina(d_tag_dina),
    .d_tag_douta(d_tag_douta),
    .d_tag_ena(d_tag_ena),
    .d_tag_wea(d_tag_wea),
    .i_data_addra(i_data_addra),
    .i_data_clka(i_data_clka),
    .i_data_dina(i_data_dina),
    .i_data_douta(i_data_douta),
    .i_data_ena(i_data_ena),
    .i_data_wea(i_data_wea),
    .i_tag_addra(i_tag_addra),
    .i_tag_clka(i_tag_clka),
    .i_tag_dina(i_tag_dina),
    .i_tag_douta(i_tag_douta),
    .i_tag_ena(i_tag_ena),
    .i_tag_wea(i_tag_wea),
    .p_c_t_cpu_i_data(p_c_t_cpu_i_data),
    .p_c_i_address(p_c_i_address),
    .p_c_i_readM(p_c_i_readM),
    .p_c_i_data_valid(p_c_i_data_valid),
    .p_IFflush(p_IFflush),
    .p_data_douta_buf(p_data_douta_buf),
    .p_tag_douta_buf(p_tag_douta_buf),
    .p_bo(p_bo),
    .p_address(p_address)
  );
endmodule
