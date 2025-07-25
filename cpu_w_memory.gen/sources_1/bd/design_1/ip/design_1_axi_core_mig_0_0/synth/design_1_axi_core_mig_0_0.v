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


// IP VLNV: xilinx.com:module_ref:axi_core_mig:1.0
// IP Revision: 1

(* X_CORE_INFO = "axi_core_mig,Vivado 2023.2" *)
(* CHECK_LICENSE_TYPE = "design_1_axi_core_mig_0_0,axi_core_mig,{}" *)
(* CORE_GENERATION_INFO = "design_1_axi_core_mig_0_0,axi_core_mig,{x_ipProduct=Vivado 2023.2,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=axi_core_mig,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED,READ_STAT_ADDR_Rx=000,READ_STAT_DATA_Rx=001,INPUT_ADDR=010,INPUT_DATA=011,IDLE=100,TRANSMITTING=101,READ_STAT_ADDR=110,READ_STAT_DATA=111}" *)
(* IP_DEFINITION_SOURCE = "module_ref" *)
(* DowngradeIPIdentifiedWarnings = "yes" *)
module design_1_axi_core_mig_0_0 (
  uart_araddr,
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
  mig_rvalid,
  p_w_mem_data,
  p_w_mem_data_valid,
  p_x_num_q,
  p_state,
  p_buffer_decrease,
  p_append,
  p_mem_data,
  p_mem_ready,
  p_i_readM,
  p_fill,
  pp_w_mem_data_valid,
  p_four_word,
  p_rburst_num,
  p_i_data,
  p_d_data,
  p_i_data_valid,
  p_d_data_valid,
  p_ls,
  p_hit,
  p_data_bank,
  p_block,
  p_c_i_address,
  p_c_t_cpu_i_data,
  p_c_i_data_valid,
  p_d_address,
  p_f_cpu_d_data,
  p_d_writeM,
  p_d_readM
);

(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 uart ARADDR" *)
output wire [31 : 0] uart_araddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 uart ARREADY" *)
input wire uart_arready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 uart ARVALID" *)
output wire uart_arvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 uart AWADDR" *)
output wire [31 : 0] uart_awaddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 uart AWREADY" *)
input wire uart_awready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 uart AWVALID" *)
output wire uart_awvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 uart BREADY" *)
output wire uart_bready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 uart BRESP" *)
input wire [1 : 0] uart_bresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 uart BVALID" *)
input wire uart_bvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 uart RDATA" *)
input wire [31 : 0] uart_rdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 uart RREADY" *)
output wire uart_rready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 uart RRESP" *)
input wire [1 : 0] uart_rresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 uart RVALID" *)
input wire uart_rvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 uart WDATA" *)
output wire [31 : 0] uart_wdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 uart WREADY" *)
input wire uart_wready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 uart WSTRB" *)
output wire [3 : 0] uart_wstrb;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME uart, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 81247969, ID_WIDTH 0, ADDR_WIDTH 32, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 0, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0, CLK_DOMAIN design_1_mig_7series_0_0_ui_clk, NUM_READ_THREADS 1, NUM_WRITE_T\
HREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 uart WVALID" *)
output wire uart_wvalid;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, ASSOCIATED_BUSIF mig:uart, ASSOCIATED_RESET reset, FREQ_HZ 81247969, FREQ_TOLERANCE_HZ 0, PHASE 0, CLK_DOMAIN design_1_mig_7series_0_0_ui_clk, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *)
input wire clk;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME reset, POLARITY ACTIVE_HIGH, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 reset RST" *)
input wire reset;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME reset_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 reset_n RST" *)
output wire reset_n;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig AWID" *)
output wire [3 : 0] mig_awid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig AWADDR" *)
output wire [27 : 0] mig_awaddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig AWLEN" *)
output wire [7 : 0] mig_awlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig AWSIZE" *)
output wire [2 : 0] mig_awsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig AWBURST" *)
output wire [1 : 0] mig_awburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig AWLOCK" *)
output wire mig_awlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig AWCACHE" *)
output wire [3 : 0] mig_awcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig AWPROT" *)
output wire [2 : 0] mig_awprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig AWQOS" *)
output wire [3 : 0] mig_awqos;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig AWVALID" *)
output wire mig_awvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig AWREADY" *)
input wire mig_awready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig WDATA" *)
output wire [63 : 0] mig_wdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig WSTRB" *)
output wire [7 : 0] mig_wstrb;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig WLAST" *)
output wire mig_wlast;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig WVALID" *)
output wire mig_wvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig WREADY" *)
input wire mig_wready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig BREADY" *)
output wire mig_bready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig BID" *)
input wire [3 : 0] mig_bid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig BRESP" *)
input wire [1 : 0] mig_bresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig BVALID" *)
input wire mig_bvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig ARID" *)
output wire [3 : 0] mig_arid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig ARADDR" *)
output wire [27 : 0] mig_araddr;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig ARLEN" *)
output wire [7 : 0] mig_arlen;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig ARSIZE" *)
output wire [2 : 0] mig_arsize;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig ARBURST" *)
output wire [1 : 0] mig_arburst;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig ARLOCK" *)
output wire mig_arlock;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig ARCACHE" *)
output wire [3 : 0] mig_arcache;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig ARPROT" *)
output wire [2 : 0] mig_arprot;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig ARVALID" *)
output wire mig_arvalid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig RREADY" *)
output wire mig_rready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig ARREADY" *)
input wire mig_arready;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig RID" *)
input wire [3 : 0] mig_rid;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig RDATA" *)
input wire [63 : 0] mig_rdata;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig RRESP" *)
input wire [1 : 0] mig_rresp;
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig RLAST" *)
input wire mig_rlast;
(* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME mig, DATA_WIDTH 64, PROTOCOL AXI4, FREQ_HZ 81247969, ID_WIDTH 4, ADDR_WIDTH 28, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 2, NUM_WRITE_OUTSTANDING 2, MAX_BURST_LENGTH 256, PHASE 0, CLK_DOMAIN design_1_mig_7series_0_0_ui_clk, NUM_READ_THREADS 1, NUM_WRITE_THRE\
ADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *)
(* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 mig RVALID" *)
input wire mig_rvalid;
output wire [15 : 0] p_w_mem_data;
output wire p_w_mem_data_valid;
output wire [15 : 0] p_x_num_q;
output wire [2 : 0] p_state;
output wire p_buffer_decrease;
output wire p_append;
output wire [63 : 0] p_mem_data;
output wire p_mem_ready;
output wire p_i_readM;
output wire [15 : 0] p_fill;
output wire pp_w_mem_data_valid;
output wire [1 : 0] p_four_word;
output wire [1 : 0] p_rburst_num;
output wire [63 : 0] p_i_data;
output wire [63 : 0] p_d_data;
output wire p_i_data_valid;
output wire p_d_data_valid;
output wire [1 : 0] p_ls;
output wire p_hit;
output wire [255 : 0] p_data_bank;
output wire p_block;
output wire [15 : 0] p_c_i_address;
output wire [15 : 0] p_c_t_cpu_i_data;
output wire p_c_i_data_valid;
output wire [15 : 0] p_d_address;
output wire [63 : 0] p_f_cpu_d_data;
output wire p_d_writeM;
output wire p_d_readM;

  axi_core_mig #(
    .READ_STAT_ADDR_Rx(3'B000),
    .READ_STAT_DATA_Rx(3'B001),
    .INPUT_ADDR(3'B010),
    .INPUT_DATA(3'B011),
    .IDLE(3'B100),
    .TRANSMITTING(3'B101),
    .READ_STAT_ADDR(3'B110),
    .READ_STAT_DATA(3'B111)
  ) inst (
    .uart_araddr(uart_araddr),
    .uart_arready(uart_arready),
    .uart_arvalid(uart_arvalid),
    .uart_awaddr(uart_awaddr),
    .uart_awready(uart_awready),
    .uart_awvalid(uart_awvalid),
    .uart_bready(uart_bready),
    .uart_bresp(uart_bresp),
    .uart_bvalid(uart_bvalid),
    .uart_rdata(uart_rdata),
    .uart_rready(uart_rready),
    .uart_rresp(uart_rresp),
    .uart_rvalid(uart_rvalid),
    .uart_wdata(uart_wdata),
    .uart_wready(uart_wready),
    .uart_wstrb(uart_wstrb),
    .uart_wvalid(uart_wvalid),
    .clk(clk),
    .reset(reset),
    .reset_n(reset_n),
    .mig_awid(mig_awid),
    .mig_awaddr(mig_awaddr),
    .mig_awlen(mig_awlen),
    .mig_awsize(mig_awsize),
    .mig_awburst(mig_awburst),
    .mig_awlock(mig_awlock),
    .mig_awcache(mig_awcache),
    .mig_awprot(mig_awprot),
    .mig_awqos(mig_awqos),
    .mig_awvalid(mig_awvalid),
    .mig_awready(mig_awready),
    .mig_wdata(mig_wdata),
    .mig_wstrb(mig_wstrb),
    .mig_wlast(mig_wlast),
    .mig_wvalid(mig_wvalid),
    .mig_wready(mig_wready),
    .mig_bready(mig_bready),
    .mig_bid(mig_bid),
    .mig_bresp(mig_bresp),
    .mig_bvalid(mig_bvalid),
    .mig_arid(mig_arid),
    .mig_araddr(mig_araddr),
    .mig_arlen(mig_arlen),
    .mig_arsize(mig_arsize),
    .mig_arburst(mig_arburst),
    .mig_arlock(mig_arlock),
    .mig_arcache(mig_arcache),
    .mig_arprot(mig_arprot),
    .mig_arvalid(mig_arvalid),
    .mig_rready(mig_rready),
    .mig_arready(mig_arready),
    .mig_rid(mig_rid),
    .mig_rdata(mig_rdata),
    .mig_rresp(mig_rresp),
    .mig_rlast(mig_rlast),
    .mig_rvalid(mig_rvalid),
    .p_w_mem_data(p_w_mem_data),
    .p_w_mem_data_valid(p_w_mem_data_valid),
    .p_x_num_q(p_x_num_q),
    .p_state(p_state),
    .p_buffer_decrease(p_buffer_decrease),
    .p_append(p_append),
    .p_mem_data(p_mem_data),
    .p_mem_ready(p_mem_ready),
    .p_i_readM(p_i_readM),
    .p_fill(p_fill),
    .pp_w_mem_data_valid(pp_w_mem_data_valid),
    .p_four_word(p_four_word),
    .p_rburst_num(p_rburst_num),
    .p_i_data(p_i_data),
    .p_d_data(p_d_data),
    .p_i_data_valid(p_i_data_valid),
    .p_d_data_valid(p_d_data_valid),
    .p_ls(p_ls),
    .p_hit(p_hit),
    .p_data_bank(p_data_bank),
    .p_block(p_block),
    .p_c_i_address(p_c_i_address),
    .p_c_t_cpu_i_data(p_c_t_cpu_i_data),
    .p_c_i_data_valid(p_c_i_data_valid),
    .p_d_address(p_d_address),
    .p_f_cpu_d_data(p_f_cpu_d_data),
    .p_d_writeM(p_d_writeM),
    .p_d_readM(p_d_readM)
  );
endmodule
