// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.2 (lin64) Build 4029153 Fri Oct 13 20:13:54 MDT 2023
// Date        : Fri Jul 25 14:18:51 2025
// Host        : fpgatest running 64-bit Ubuntu 20.04.6 LTS
// Command     : write_verilog -force -mode synth_stub -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_1_axi_core_mig_0_0_stub.v
// Design      : design_1_axi_core_mig_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "axi_core_mig,Vivado 2023.2" *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix(uart_araddr, uart_arready, uart_arvalid, 
  uart_awaddr, uart_awready, uart_awvalid, uart_bready, uart_bresp, uart_bvalid, uart_rdata, 
  uart_rready, uart_rresp, uart_rvalid, uart_wdata, uart_wready, uart_wstrb, uart_wvalid, clk, 
  reset, reset_n, mig_awid, mig_awaddr, mig_awlen, mig_awsize, mig_awburst, mig_awlock, 
  mig_awcache, mig_awprot, mig_awqos, mig_awvalid, mig_awready, mig_wdata, mig_wstrb, mig_wlast, 
  mig_wvalid, mig_wready, mig_bready, mig_bid, mig_bresp, mig_bvalid, mig_arid, mig_araddr, 
  mig_arlen, mig_arsize, mig_arburst, mig_arlock, mig_arcache, mig_arprot, mig_arvalid, 
  mig_rready, mig_arready, mig_rid, mig_rdata, mig_rresp, mig_rlast, mig_rvalid, p_w_mem_data, 
  p_w_mem_data_valid, p_x_num_q, p_state, p_buffer_decrease, p_append, p_mem_data, p_mem_ready, 
  p_i_readM, p_fill, pp_w_mem_data_valid, p_four_word, p_rburst_num, p_i_data, p_d_data, 
  p_i_data_valid, p_d_data_valid, p_ls, p_hit, p_data_bank, p_block, p_c_i_address, 
  p_c_t_cpu_i_data, p_c_i_data_valid, p_d_address, p_f_cpu_d_data, p_d_writeM, p_d_readM)
/* synthesis syn_black_box black_box_pad_pin="uart_araddr[31:0],uart_arready,uart_arvalid,uart_awaddr[31:0],uart_awready,uart_awvalid,uart_bready,uart_bresp[1:0],uart_bvalid,uart_rdata[31:0],uart_rready,uart_rresp[1:0],uart_rvalid,uart_wdata[31:0],uart_wready,uart_wstrb[3:0],uart_wvalid,reset,reset_n,mig_awid[3:0],mig_awaddr[27:0],mig_awlen[7:0],mig_awsize[2:0],mig_awburst[1:0],mig_awlock,mig_awcache[3:0],mig_awprot[2:0],mig_awqos[3:0],mig_awvalid,mig_awready,mig_wdata[63:0],mig_wstrb[7:0],mig_wlast,mig_wvalid,mig_wready,mig_bready,mig_bid[3:0],mig_bresp[1:0],mig_bvalid,mig_arid[3:0],mig_araddr[27:0],mig_arlen[7:0],mig_arsize[2:0],mig_arburst[1:0],mig_arlock,mig_arcache[3:0],mig_arprot[2:0],mig_arvalid,mig_rready,mig_arready,mig_rid[3:0],mig_rdata[63:0],mig_rresp[1:0],mig_rlast,mig_rvalid,p_w_mem_data[15:0],p_w_mem_data_valid,p_x_num_q[15:0],p_state[2:0],p_buffer_decrease,p_append,p_mem_data[63:0],p_mem_ready,p_i_readM,p_fill[15:0],pp_w_mem_data_valid,p_four_word[1:0],p_rburst_num[1:0],p_i_data[63:0],p_d_data[63:0],p_i_data_valid,p_d_data_valid,p_ls[1:0],p_hit,p_data_bank[255:0],p_c_i_address[15:0],p_c_t_cpu_i_data[15:0],p_c_i_data_valid,p_d_address[15:0],p_f_cpu_d_data[63:0],p_d_writeM,p_d_readM" */
/* synthesis syn_force_seq_prim="clk" */
/* synthesis syn_force_seq_prim="p_block" */;
  output [31:0]uart_araddr;
  input uart_arready;
  output uart_arvalid;
  output [31:0]uart_awaddr;
  input uart_awready;
  output uart_awvalid;
  output uart_bready;
  input [1:0]uart_bresp;
  input uart_bvalid;
  input [31:0]uart_rdata;
  output uart_rready;
  input [1:0]uart_rresp;
  input uart_rvalid;
  output [31:0]uart_wdata;
  input uart_wready;
  output [3:0]uart_wstrb;
  output uart_wvalid;
  input clk /* synthesis syn_isclock = 1 */;
  input reset;
  output reset_n;
  output [3:0]mig_awid;
  output [27:0]mig_awaddr;
  output [7:0]mig_awlen;
  output [2:0]mig_awsize;
  output [1:0]mig_awburst;
  output mig_awlock;
  output [3:0]mig_awcache;
  output [2:0]mig_awprot;
  output [3:0]mig_awqos;
  output mig_awvalid;
  input mig_awready;
  output [63:0]mig_wdata;
  output [7:0]mig_wstrb;
  output mig_wlast;
  output mig_wvalid;
  input mig_wready;
  output mig_bready;
  input [3:0]mig_bid;
  input [1:0]mig_bresp;
  input mig_bvalid;
  output [3:0]mig_arid;
  output [27:0]mig_araddr;
  output [7:0]mig_arlen;
  output [2:0]mig_arsize;
  output [1:0]mig_arburst;
  output mig_arlock;
  output [3:0]mig_arcache;
  output [2:0]mig_arprot;
  output mig_arvalid;
  output mig_rready;
  input mig_arready;
  input [3:0]mig_rid;
  input [63:0]mig_rdata;
  input [1:0]mig_rresp;
  input mig_rlast;
  input mig_rvalid;
  output [15:0]p_w_mem_data;
  output p_w_mem_data_valid;
  output [15:0]p_x_num_q;
  output [2:0]p_state;
  output p_buffer_decrease;
  output p_append;
  output [63:0]p_mem_data;
  output p_mem_ready;
  output p_i_readM;
  output [15:0]p_fill;
  output pp_w_mem_data_valid;
  output [1:0]p_four_word;
  output [1:0]p_rburst_num;
  output [63:0]p_i_data;
  output [63:0]p_d_data;
  output p_i_data_valid;
  output p_d_data_valid;
  output [1:0]p_ls;
  output p_hit;
  output [255:0]p_data_bank;
  output p_block /* synthesis syn_isclock = 1 */;
  output [15:0]p_c_i_address;
  output [15:0]p_c_t_cpu_i_data;
  output p_c_i_data_valid;
  output [15:0]p_d_address;
  output [63:0]p_f_cpu_d_data;
  output p_d_writeM;
  output p_d_readM;
endmodule
