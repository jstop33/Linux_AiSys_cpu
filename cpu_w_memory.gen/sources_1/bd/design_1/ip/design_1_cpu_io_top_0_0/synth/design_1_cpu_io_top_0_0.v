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


// IP VLNV: xilinx.com:module_ref:cpu_io_top:1.0
// IP Revision: 1

(* X_CORE_INFO = "cpu_io_top,Vivado 2023.2" *)
(* CHECK_LICENSE_TYPE = "design_1_cpu_io_top_0_0,cpu_io_top,{}" *)
(* CORE_GENERATION_INFO = "design_1_cpu_io_top_0_0,cpu_io_top,{x_ipProduct=Vivado 2023.2,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=cpu_io_top,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED}" *)
(* IP_DEFINITION_SOURCE = "module_ref" *)
(* DowngradeIPIdentifiedWarnings = "yes" *)
module design_1_cpu_io_top_0_0 (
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
  p_i_address,
  p_t_cpu_i_data,
  p_i_readM,
  p_i_data_valid,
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
output wire [15 : 0] p_i_address;
output wire [63 : 0] p_t_cpu_i_data;
output wire p_i_readM;
output wire p_i_data_valid;
output wire [15 : 0] p_c_t_cpu_i_data;
output wire [15 : 0] p_c_i_address;
output wire p_c_i_readM;
output wire p_c_i_data_valid;
output wire p_IFflush;
output wire [63 : 0] p_data_douta_buf;
output wire [11 : 0] p_tag_douta_buf;
output wire [1 : 0] p_bo;
output wire [15 : 0] p_address;

  cpu_io_top inst (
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
    .p_i_address(p_i_address),
    .p_t_cpu_i_data(p_t_cpu_i_data),
    .p_i_readM(p_i_readM),
    .p_i_data_valid(p_i_data_valid),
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
