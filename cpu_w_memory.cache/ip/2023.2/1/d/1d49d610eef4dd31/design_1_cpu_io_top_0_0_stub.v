// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.2 (lin64) Build 4029153 Fri Oct 13 20:13:54 MDT 2023
// Date        : Fri Aug  1 20:30:19 2025
// Host        : fpgatest running 64-bit Ubuntu 20.04.6 LTS
// Command     : write_verilog -force -mode synth_stub -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_1_cpu_io_top_0_0_stub.v
// Design      : design_1_cpu_io_top_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7a100tcsg324-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "cpu_io_top,Vivado 2023.2" *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix(uart_araddr, uart_arready, uart_arvalid, 
  uart_awaddr, uart_awready, uart_awvalid, uart_bready, uart_bresp, uart_bvalid, uart_rdata, 
  uart_rready, uart_rresp, uart_rvalid, uart_wdata, uart_wready, uart_wstrb, uart_wvalid, clk, 
  reset, reset_n, mig_awid, mig_awaddr, mig_awlen, mig_awsize, mig_awburst, mig_awlock, 
  mig_awcache, mig_awprot, mig_awqos, mig_awvalid, mig_awready, mig_wdata, mig_wstrb, mig_wlast, 
  mig_wvalid, mig_wready, mig_bready, mig_bid, mig_bresp, mig_bvalid, mig_arid, mig_araddr, 
  mig_arlen, mig_arsize, mig_arburst, mig_arlock, mig_arcache, mig_arprot, mig_arvalid, 
  mig_rready, mig_arready, mig_rid, mig_rdata, mig_rresp, mig_rlast, mig_rvalid, d_data_addra, 
  d_data_clka, d_data_dina, d_data_douta, d_data_ena, d_data_wea, d_tag_addra, d_tag_clka, 
  d_tag_dina, d_tag_douta, d_tag_ena, d_tag_wea, i_data_addra, i_data_clka, i_data_dina, 
  i_data_douta, i_data_ena, i_data_wea, i_tag_addra, i_tag_clka, i_tag_dina, i_tag_douta, 
  i_tag_ena, i_tag_wea, p_i_address, p_t_cpu_i_data, p_i_readM, p_i_data_valid, 
  p_c_t_cpu_i_data, p_c_i_address, p_c_i_readM, p_c_i_data_valid, p_IFflush, 
  p_data_douta_buf, p_tag_douta_buf, p_bo, p_address)
/* synthesis syn_black_box black_box_pad_pin="uart_araddr[31:0],uart_arready,uart_arvalid,uart_awaddr[31:0],uart_awready,uart_awvalid,uart_bready,uart_bresp[1:0],uart_bvalid,uart_rdata[31:0],uart_rready,uart_rresp[1:0],uart_rvalid,uart_wdata[31:0],uart_wready,uart_wstrb[3:0],uart_wvalid,reset,reset_n,mig_awid[3:0],mig_awaddr[27:0],mig_awlen[7:0],mig_awsize[2:0],mig_awburst[1:0],mig_awlock,mig_awcache[3:0],mig_awprot[2:0],mig_awqos[3:0],mig_awvalid,mig_awready,mig_wdata[63:0],mig_wstrb[7:0],mig_wlast,mig_wvalid,mig_wready,mig_bready,mig_bid[3:0],mig_bresp[1:0],mig_bvalid,mig_arid[3:0],mig_araddr[27:0],mig_arlen[7:0],mig_arsize[2:0],mig_arburst[1:0],mig_arlock,mig_arcache[3:0],mig_arprot[2:0],mig_arvalid,mig_rready,mig_arready,mig_rid[3:0],mig_rdata[63:0],mig_rresp[1:0],mig_rlast,mig_rvalid,d_data_addra[12:0],d_data_dina[63:0],d_data_douta[63:0],d_data_ena,d_tag_addra[12:0],d_tag_dina[11:0],d_tag_douta[11:0],d_tag_ena,d_tag_wea,i_data_addra[12:0],i_data_dina[63:0],i_data_douta[63:0],i_data_ena,i_tag_addra[12:0],i_tag_dina[11:0],i_tag_douta[11:0],i_tag_ena,i_tag_wea,p_i_address[15:0],p_t_cpu_i_data[63:0],p_i_readM,p_i_data_valid,p_c_t_cpu_i_data[15:0],p_c_i_address[15:0],p_c_i_readM,p_c_i_data_valid,p_IFflush,p_data_douta_buf[63:0],p_tag_douta_buf[11:0],p_bo[1:0],p_address[15:0]" */
/* synthesis syn_force_seq_prim="clk" */
/* synthesis syn_force_seq_prim="d_data_clka" */
/* synthesis syn_force_seq_prim="d_data_wea" */
/* synthesis syn_force_seq_prim="d_tag_clka" */
/* synthesis syn_force_seq_prim="i_data_clka" */
/* synthesis syn_force_seq_prim="i_data_wea" */
/* synthesis syn_force_seq_prim="i_tag_clka" */;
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
  output [12:0]d_data_addra;
  output d_data_clka /* synthesis syn_isclock = 1 */;
  output [63:0]d_data_dina;
  input [63:0]d_data_douta;
  output d_data_ena;
  output d_data_wea /* synthesis syn_isclock = 1 */;
  output [12:0]d_tag_addra;
  output d_tag_clka /* synthesis syn_isclock = 1 */;
  output [11:0]d_tag_dina;
  input [11:0]d_tag_douta;
  output d_tag_ena;
  output d_tag_wea;
  output [12:0]i_data_addra;
  output i_data_clka /* synthesis syn_isclock = 1 */;
  output [63:0]i_data_dina;
  input [63:0]i_data_douta;
  output i_data_ena;
  output i_data_wea /* synthesis syn_isclock = 1 */;
  output [12:0]i_tag_addra;
  output i_tag_clka /* synthesis syn_isclock = 1 */;
  output [11:0]i_tag_dina;
  input [11:0]i_tag_douta;
  output i_tag_ena;
  output i_tag_wea;
  output [15:0]p_i_address;
  output [63:0]p_t_cpu_i_data;
  output p_i_readM;
  output p_i_data_valid;
  output [15:0]p_c_t_cpu_i_data;
  output [15:0]p_c_i_address;
  output p_c_i_readM;
  output p_c_i_data_valid;
  output p_IFflush;
  output [63:0]p_data_douta_buf;
  output [11:0]p_tag_douta_buf;
  output [1:0]p_bo;
  output [15:0]p_address;
endmodule
