//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2023.2 (lin64) Build 4029153 Fri Oct 13 20:13:54 MDT 2023
//Date        : Thu Jul 24 17:55:36 2025
//Host        : fpgatest running 64-bit Ubuntu 20.04.6 LTS
//Command     : generate_target design_1.bd
//Design      : design_1
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "design_1,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=design_1,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=8,numReposBlks=8,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=2,numPkgbdBlks=0,bdsource=USER,synth_mode=Hierarchical}" *) (* HW_HANDOFF = "design_1.hwdef" *) 
module design_1
   (clk_0,
    ddr3_sdram_addr,
    ddr3_sdram_ba,
    ddr3_sdram_cas_n,
    ddr3_sdram_ck_n,
    ddr3_sdram_ck_p,
    ddr3_sdram_cke,
    ddr3_sdram_cs_n,
    ddr3_sdram_dm,
    ddr3_sdram_dq,
    ddr3_sdram_dqs_n,
    ddr3_sdram_dqs_p,
    ddr3_sdram_odt,
    ddr3_sdram_ras_n,
    ddr3_sdram_reset_n,
    ddr3_sdram_we_n,
    reset_0,
    rx_0,
    tx_0);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.CLK_0 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.CLK_0, CLK_DOMAIN design_1_clk_0, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input clk_0;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 ddr3_sdram ADDR" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME ddr3_sdram, AXI_ARBITRATION_SCHEME TDM, BURST_LENGTH 8, CAN_DEBUG false, CAS_LATENCY 11, CAS_WRITE_LATENCY 11, CS_ENABLED true, DATA_MASK_ENABLED true, DATA_WIDTH 8, MEMORY_TYPE COMPONENTS, MEM_ADDR_MAP ROW_COLUMN_BANK, SLOT Single, TIMEPERIOD_PS 1250" *) output [13:0]ddr3_sdram_addr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 ddr3_sdram BA" *) output [2:0]ddr3_sdram_ba;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 ddr3_sdram CAS_N" *) output ddr3_sdram_cas_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 ddr3_sdram CK_N" *) output [0:0]ddr3_sdram_ck_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 ddr3_sdram CK_P" *) output [0:0]ddr3_sdram_ck_p;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 ddr3_sdram CKE" *) output [0:0]ddr3_sdram_cke;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 ddr3_sdram CS_N" *) output [0:0]ddr3_sdram_cs_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 ddr3_sdram DM" *) output [1:0]ddr3_sdram_dm;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 ddr3_sdram DQ" *) inout [15:0]ddr3_sdram_dq;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 ddr3_sdram DQS_N" *) inout [1:0]ddr3_sdram_dqs_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 ddr3_sdram DQS_P" *) inout [1:0]ddr3_sdram_dqs_p;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 ddr3_sdram ODT" *) output [0:0]ddr3_sdram_odt;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 ddr3_sdram RAS_N" *) output ddr3_sdram_ras_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 ddr3_sdram RESET_N" *) output ddr3_sdram_reset_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 ddr3_sdram WE_N" *) output ddr3_sdram_we_n;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.RESET_0 RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.RESET_0, INSERT_VIP 0, POLARITY ACTIVE_HIGH" *) input reset_0;
  input rx_0;
  output tx_0;

  wire [27:0]axi_core_mig_0_mig_ARADDR;
  wire [1:0]axi_core_mig_0_mig_ARBURST;
  wire [3:0]axi_core_mig_0_mig_ARCACHE;
  wire [3:0]axi_core_mig_0_mig_ARID;
  wire [7:0]axi_core_mig_0_mig_ARLEN;
  wire axi_core_mig_0_mig_ARLOCK;
  wire [2:0]axi_core_mig_0_mig_ARPROT;
  wire axi_core_mig_0_mig_ARREADY;
  wire [2:0]axi_core_mig_0_mig_ARSIZE;
  wire axi_core_mig_0_mig_ARVALID;
  wire [27:0]axi_core_mig_0_mig_AWADDR;
  wire [1:0]axi_core_mig_0_mig_AWBURST;
  wire [3:0]axi_core_mig_0_mig_AWCACHE;
  wire [3:0]axi_core_mig_0_mig_AWID;
  wire [7:0]axi_core_mig_0_mig_AWLEN;
  wire axi_core_mig_0_mig_AWLOCK;
  wire [2:0]axi_core_mig_0_mig_AWPROT;
  wire [3:0]axi_core_mig_0_mig_AWQOS;
  wire axi_core_mig_0_mig_AWREADY;
  wire [2:0]axi_core_mig_0_mig_AWSIZE;
  wire axi_core_mig_0_mig_AWVALID;
  wire [3:0]axi_core_mig_0_mig_BID;
  wire axi_core_mig_0_mig_BREADY;
  wire [1:0]axi_core_mig_0_mig_BRESP;
  wire axi_core_mig_0_mig_BVALID;
  wire [63:0]axi_core_mig_0_mig_RDATA;
  wire [3:0]axi_core_mig_0_mig_RID;
  wire axi_core_mig_0_mig_RLAST;
  wire axi_core_mig_0_mig_RREADY;
  wire [1:0]axi_core_mig_0_mig_RRESP;
  wire axi_core_mig_0_mig_RVALID;
  wire [63:0]axi_core_mig_0_mig_WDATA;
  wire axi_core_mig_0_mig_WLAST;
  wire axi_core_mig_0_mig_WREADY;
  wire [7:0]axi_core_mig_0_mig_WSTRB;
  wire axi_core_mig_0_mig_WVALID;
  wire axi_core_mig_0_p_append;
  wire axi_core_mig_0_p_block;
  wire axi_core_mig_0_p_buffer_decrease;
  wire [15:0]axi_core_mig_0_p_c_i_address;
  wire axi_core_mig_0_p_c_i_data_valid;
  wire [15:0]axi_core_mig_0_p_c_t_cpu_i_data;
  wire [63:0]axi_core_mig_0_p_d_data;
  wire axi_core_mig_0_p_d_data_valid;
  wire [255:0]axi_core_mig_0_p_data_bank;
  wire [15:0]axi_core_mig_0_p_fill;
  wire [1:0]axi_core_mig_0_p_four_word;
  wire axi_core_mig_0_p_hit;
  wire [63:0]axi_core_mig_0_p_i_data;
  wire axi_core_mig_0_p_i_data_valid;
  wire axi_core_mig_0_p_i_readM;
  wire [1:0]axi_core_mig_0_p_ls;
  wire [63:0]axi_core_mig_0_p_mem_data;
  wire axi_core_mig_0_p_mem_ready;
  wire [1:0]axi_core_mig_0_p_rburst_num;
  wire [2:0]axi_core_mig_0_p_state;
  wire [15:0]axi_core_mig_0_p_w_mem_data;
  wire axi_core_mig_0_p_w_mem_data_valid;
  wire [15:0]axi_core_mig_0_p_x_num_q;
  wire axi_core_mig_0_pp_w_mem_data_valid;
  wire axi_core_mig_0_reset_n;
  wire [31:0]axi_core_mig_0_uart_ARADDR;
  wire axi_core_mig_0_uart_ARREADY;
  wire axi_core_mig_0_uart_ARVALID;
  wire [31:0]axi_core_mig_0_uart_AWADDR;
  wire axi_core_mig_0_uart_AWREADY;
  wire axi_core_mig_0_uart_AWVALID;
  wire axi_core_mig_0_uart_BREADY;
  wire [1:0]axi_core_mig_0_uart_BRESP;
  wire axi_core_mig_0_uart_BVALID;
  wire [31:0]axi_core_mig_0_uart_RDATA;
  wire axi_core_mig_0_uart_RREADY;
  wire [1:0]axi_core_mig_0_uart_RRESP;
  wire axi_core_mig_0_uart_RVALID;
  wire [31:0]axi_core_mig_0_uart_WDATA;
  wire axi_core_mig_0_uart_WREADY;
  wire [3:0]axi_core_mig_0_uart_WSTRB;
  wire axi_core_mig_0_uart_WVALID;
  wire axi_uartlite_0_tx;
  wire buffer_0_buf_clk1;
  wire buffer_0_buf_clk2;
  wire clk_0_1;
  wire clk_wiz_0_clk_out1;
  wire [13:0]mig_7series_0_DDR3_ADDR;
  wire [2:0]mig_7series_0_DDR3_BA;
  wire mig_7series_0_DDR3_CAS_N;
  wire [0:0]mig_7series_0_DDR3_CKE;
  wire [0:0]mig_7series_0_DDR3_CK_N;
  wire [0:0]mig_7series_0_DDR3_CK_P;
  wire [0:0]mig_7series_0_DDR3_CS_N;
  wire [1:0]mig_7series_0_DDR3_DM;
  wire [15:0]mig_7series_0_DDR3_DQ;
  wire [1:0]mig_7series_0_DDR3_DQS_N;
  wire [1:0]mig_7series_0_DDR3_DQS_P;
  wire [0:0]mig_7series_0_DDR3_ODT;
  wire mig_7series_0_DDR3_RAS_N;
  wire mig_7series_0_DDR3_RESET_N;
  wire mig_7series_0_DDR3_WE_N;
  wire mig_7series_0_ui_clk;
  wire mig_7series_0_ui_clk_sync_rst;
  wire reset_0_1;
  wire rx_0_1;

  assign clk_0_1 = clk_0;
  assign ddr3_sdram_addr[13:0] = mig_7series_0_DDR3_ADDR;
  assign ddr3_sdram_ba[2:0] = mig_7series_0_DDR3_BA;
  assign ddr3_sdram_cas_n = mig_7series_0_DDR3_CAS_N;
  assign ddr3_sdram_ck_n[0] = mig_7series_0_DDR3_CK_N;
  assign ddr3_sdram_ck_p[0] = mig_7series_0_DDR3_CK_P;
  assign ddr3_sdram_cke[0] = mig_7series_0_DDR3_CKE;
  assign ddr3_sdram_cs_n[0] = mig_7series_0_DDR3_CS_N;
  assign ddr3_sdram_dm[1:0] = mig_7series_0_DDR3_DM;
  assign ddr3_sdram_odt[0] = mig_7series_0_DDR3_ODT;
  assign ddr3_sdram_ras_n = mig_7series_0_DDR3_RAS_N;
  assign ddr3_sdram_reset_n = mig_7series_0_DDR3_RESET_N;
  assign ddr3_sdram_we_n = mig_7series_0_DDR3_WE_N;
  assign reset_0_1 = reset_0;
  assign rx_0_1 = rx_0;
  assign tx_0 = axi_uartlite_0_tx;
  design_1_axi_core_mig_0_0 axi_core_mig_0
       (.clk(mig_7series_0_ui_clk),
        .mig_araddr(axi_core_mig_0_mig_ARADDR),
        .mig_arburst(axi_core_mig_0_mig_ARBURST),
        .mig_arcache(axi_core_mig_0_mig_ARCACHE),
        .mig_arid(axi_core_mig_0_mig_ARID),
        .mig_arlen(axi_core_mig_0_mig_ARLEN),
        .mig_arlock(axi_core_mig_0_mig_ARLOCK),
        .mig_arprot(axi_core_mig_0_mig_ARPROT),
        .mig_arready(axi_core_mig_0_mig_ARREADY),
        .mig_arsize(axi_core_mig_0_mig_ARSIZE),
        .mig_arvalid(axi_core_mig_0_mig_ARVALID),
        .mig_awaddr(axi_core_mig_0_mig_AWADDR),
        .mig_awburst(axi_core_mig_0_mig_AWBURST),
        .mig_awcache(axi_core_mig_0_mig_AWCACHE),
        .mig_awid(axi_core_mig_0_mig_AWID),
        .mig_awlen(axi_core_mig_0_mig_AWLEN),
        .mig_awlock(axi_core_mig_0_mig_AWLOCK),
        .mig_awprot(axi_core_mig_0_mig_AWPROT),
        .mig_awqos(axi_core_mig_0_mig_AWQOS),
        .mig_awready(axi_core_mig_0_mig_AWREADY),
        .mig_awsize(axi_core_mig_0_mig_AWSIZE),
        .mig_awvalid(axi_core_mig_0_mig_AWVALID),
        .mig_bid(axi_core_mig_0_mig_BID),
        .mig_bready(axi_core_mig_0_mig_BREADY),
        .mig_bresp(axi_core_mig_0_mig_BRESP),
        .mig_bvalid(axi_core_mig_0_mig_BVALID),
        .mig_rdata(axi_core_mig_0_mig_RDATA),
        .mig_rid(axi_core_mig_0_mig_RID),
        .mig_rlast(axi_core_mig_0_mig_RLAST),
        .mig_rready(axi_core_mig_0_mig_RREADY),
        .mig_rresp(axi_core_mig_0_mig_RRESP),
        .mig_rvalid(axi_core_mig_0_mig_RVALID),
        .mig_wdata(axi_core_mig_0_mig_WDATA),
        .mig_wlast(axi_core_mig_0_mig_WLAST),
        .mig_wready(axi_core_mig_0_mig_WREADY),
        .mig_wstrb(axi_core_mig_0_mig_WSTRB),
        .mig_wvalid(axi_core_mig_0_mig_WVALID),
        .p_append(axi_core_mig_0_p_append),
        .p_block(axi_core_mig_0_p_block),
        .p_buffer_decrease(axi_core_mig_0_p_buffer_decrease),
        .p_c_i_address(axi_core_mig_0_p_c_i_address),
        .p_c_i_data_valid(axi_core_mig_0_p_c_i_data_valid),
        .p_c_t_cpu_i_data(axi_core_mig_0_p_c_t_cpu_i_data),
        .p_d_data(axi_core_mig_0_p_d_data),
        .p_d_data_valid(axi_core_mig_0_p_d_data_valid),
        .p_data_bank(axi_core_mig_0_p_data_bank),
        .p_fill(axi_core_mig_0_p_fill),
        .p_four_word(axi_core_mig_0_p_four_word),
        .p_hit(axi_core_mig_0_p_hit),
        .p_i_data(axi_core_mig_0_p_i_data),
        .p_i_data_valid(axi_core_mig_0_p_i_data_valid),
        .p_i_readM(axi_core_mig_0_p_i_readM),
        .p_ls(axi_core_mig_0_p_ls),
        .p_mem_data(axi_core_mig_0_p_mem_data),
        .p_mem_ready(axi_core_mig_0_p_mem_ready),
        .p_rburst_num(axi_core_mig_0_p_rburst_num),
        .p_state(axi_core_mig_0_p_state),
        .p_w_mem_data(axi_core_mig_0_p_w_mem_data),
        .p_w_mem_data_valid(axi_core_mig_0_p_w_mem_data_valid),
        .p_x_num_q(axi_core_mig_0_p_x_num_q),
        .pp_w_mem_data_valid(axi_core_mig_0_pp_w_mem_data_valid),
        .reset(mig_7series_0_ui_clk_sync_rst),
        .reset_n(axi_core_mig_0_reset_n),
        .uart_araddr(axi_core_mig_0_uart_ARADDR),
        .uart_arready(axi_core_mig_0_uart_ARREADY),
        .uart_arvalid(axi_core_mig_0_uart_ARVALID),
        .uart_awaddr(axi_core_mig_0_uart_AWADDR),
        .uart_awready(axi_core_mig_0_uart_AWREADY),
        .uart_awvalid(axi_core_mig_0_uart_AWVALID),
        .uart_bready(axi_core_mig_0_uart_BREADY),
        .uart_bresp(axi_core_mig_0_uart_BRESP),
        .uart_bvalid(axi_core_mig_0_uart_BVALID),
        .uart_rdata(axi_core_mig_0_uart_RDATA),
        .uart_rready(axi_core_mig_0_uart_RREADY),
        .uart_rresp(axi_core_mig_0_uart_RRESP),
        .uart_rvalid(axi_core_mig_0_uart_RVALID),
        .uart_wdata(axi_core_mig_0_uart_WDATA),
        .uart_wready(axi_core_mig_0_uart_WREADY),
        .uart_wstrb(axi_core_mig_0_uart_WSTRB),
        .uart_wvalid(axi_core_mig_0_uart_WVALID));
  design_1_axi_uartlite_0_0 axi_uartlite_0
       (.rx(rx_0_1),
        .s_axi_aclk(mig_7series_0_ui_clk),
        .s_axi_araddr(axi_core_mig_0_uart_ARADDR[3:0]),
        .s_axi_aresetn(axi_core_mig_0_reset_n),
        .s_axi_arready(axi_core_mig_0_uart_ARREADY),
        .s_axi_arvalid(axi_core_mig_0_uart_ARVALID),
        .s_axi_awaddr(axi_core_mig_0_uart_AWADDR[3:0]),
        .s_axi_awready(axi_core_mig_0_uart_AWREADY),
        .s_axi_awvalid(axi_core_mig_0_uart_AWVALID),
        .s_axi_bready(axi_core_mig_0_uart_BREADY),
        .s_axi_bresp(axi_core_mig_0_uart_BRESP),
        .s_axi_bvalid(axi_core_mig_0_uart_BVALID),
        .s_axi_rdata(axi_core_mig_0_uart_RDATA),
        .s_axi_rready(axi_core_mig_0_uart_RREADY),
        .s_axi_rresp(axi_core_mig_0_uart_RRESP),
        .s_axi_rvalid(axi_core_mig_0_uart_RVALID),
        .s_axi_wdata(axi_core_mig_0_uart_WDATA),
        .s_axi_wready(axi_core_mig_0_uart_WREADY),
        .s_axi_wstrb(axi_core_mig_0_uart_WSTRB),
        .s_axi_wvalid(axi_core_mig_0_uart_WVALID),
        .tx(axi_uartlite_0_tx));
  design_1_buffer_0_0 buffer_0
       (.buf_clk1(buffer_0_buf_clk1),
        .buf_clk2(buffer_0_buf_clk2),
        .clk(clk_0_1));
  design_1_clk_wiz_0_1 clk_wiz_0
       (.clk_in1(buffer_0_buf_clk2),
        .clk_out1(clk_wiz_0_clk_out1),
        .reset(reset_0_1));
  design_1_ila_0_0 ila_0
       (.clk(mig_7series_0_ui_clk),
        .probe0(axi_core_mig_0_mig_WREADY),
        .probe1(axi_core_mig_0_mig_AWADDR),
        .probe10(axi_core_mig_0_mig_RDATA),
        .probe11(axi_core_mig_0_mig_AWVALID),
        .probe12(axi_core_mig_0_mig_AWREADY),
        .probe13(axi_core_mig_0_mig_RRESP),
        .probe14(axi_core_mig_0_mig_WDATA),
        .probe15(axi_core_mig_0_mig_WSTRB),
        .probe16(axi_core_mig_0_mig_RVALID),
        .probe17(axi_core_mig_0_mig_ARPROT),
        .probe18(axi_core_mig_0_mig_AWPROT),
        .probe19(axi_core_mig_0_mig_AWID),
        .probe2(axi_core_mig_0_mig_BRESP),
        .probe20(axi_core_mig_0_mig_BID),
        .probe21(axi_core_mig_0_mig_AWLEN),
        .probe22(1'b0),
        .probe23(axi_core_mig_0_mig_AWSIZE),
        .probe24(axi_core_mig_0_mig_AWBURST),
        .probe25(axi_core_mig_0_mig_ARID),
        .probe26(axi_core_mig_0_mig_AWLOCK),
        .probe27(axi_core_mig_0_mig_ARLEN),
        .probe28(axi_core_mig_0_mig_ARSIZE),
        .probe29(axi_core_mig_0_mig_ARBURST),
        .probe3(axi_core_mig_0_mig_BVALID),
        .probe30(axi_core_mig_0_mig_ARLOCK),
        .probe31(axi_core_mig_0_mig_ARCACHE),
        .probe32(axi_core_mig_0_mig_AWCACHE),
        .probe33({1'b0,1'b0,1'b0,1'b0}),
        .probe34({1'b0,1'b0,1'b0,1'b0}),
        .probe35(1'b0),
        .probe36({1'b0,1'b0,1'b0,1'b0}),
        .probe37(axi_core_mig_0_mig_AWQOS),
        .probe38(axi_core_mig_0_mig_RID),
        .probe39(1'b0),
        .probe4(axi_core_mig_0_mig_BREADY),
        .probe40(axi_core_mig_0_mig_RLAST),
        .probe41(1'b0),
        .probe42(axi_core_mig_0_mig_WLAST),
        .probe43(1'b0),
        .probe5(axi_core_mig_0_mig_ARADDR),
        .probe6(axi_core_mig_0_mig_RREADY),
        .probe7(axi_core_mig_0_mig_WVALID),
        .probe8(axi_core_mig_0_mig_ARVALID),
        .probe9(axi_core_mig_0_mig_ARREADY));
  design_1_ila_1_1 ila_1
       (.clk(mig_7series_0_ui_clk),
        .probe0(axi_core_mig_0_uart_WREADY),
        .probe1(axi_core_mig_0_uart_AWADDR),
        .probe10(axi_core_mig_0_uart_RDATA),
        .probe11(axi_core_mig_0_uart_AWVALID),
        .probe12(axi_core_mig_0_uart_AWREADY),
        .probe13(axi_core_mig_0_uart_RRESP),
        .probe14(axi_core_mig_0_uart_WDATA),
        .probe15(axi_core_mig_0_uart_WSTRB),
        .probe16(axi_core_mig_0_uart_RVALID),
        .probe17({1'b0,1'b0,1'b0}),
        .probe18({1'b0,1'b0,1'b0}),
        .probe2(axi_core_mig_0_uart_BRESP),
        .probe3(axi_core_mig_0_uart_BVALID),
        .probe4(axi_core_mig_0_uart_BREADY),
        .probe5(axi_core_mig_0_uart_ARADDR),
        .probe6(axi_core_mig_0_uart_RREADY),
        .probe7(axi_core_mig_0_uart_WVALID),
        .probe8(axi_core_mig_0_uart_ARVALID),
        .probe9(axi_core_mig_0_uart_ARREADY));
  design_1_ila_2_1 ila_2
       (.clk(mig_7series_0_ui_clk),
        .probe0(axi_core_mig_0_p_w_mem_data),
        .probe1(axi_core_mig_0_p_w_mem_data_valid),
        .probe10(axi_core_mig_0_pp_w_mem_data_valid),
        .probe11(axi_core_mig_0_p_four_word),
        .probe12(axi_core_mig_0_p_rburst_num),
        .probe13(axi_core_mig_0_p_i_data),
        .probe14(axi_core_mig_0_p_d_data),
        .probe15(axi_core_mig_0_p_i_data_valid),
        .probe16(axi_core_mig_0_p_d_data_valid),
        .probe17(axi_core_mig_0_p_ls),
        .probe18(axi_core_mig_0_p_hit),
        .probe19(axi_core_mig_0_p_data_bank),
        .probe2(axi_core_mig_0_p_x_num_q),
        .probe20(axi_core_mig_0_p_block),
        .probe21(axi_core_mig_0_p_c_i_address),
        .probe22(axi_core_mig_0_p_c_t_cpu_i_data),
        .probe23(axi_core_mig_0_p_c_i_data_valid),
        .probe3(axi_core_mig_0_p_state),
        .probe4(axi_core_mig_0_p_buffer_decrease),
        .probe5(axi_core_mig_0_p_append),
        .probe6(axi_core_mig_0_p_mem_data),
        .probe7(axi_core_mig_0_p_mem_ready),
        .probe8(axi_core_mig_0_p_i_readM),
        .probe9(axi_core_mig_0_p_fill));
  design_1_mig_7series_0_0 mig_7series_0
       (.aresetn(axi_core_mig_0_reset_n),
        .clk_ref_i(clk_wiz_0_clk_out1),
        .ddr3_addr(mig_7series_0_DDR3_ADDR),
        .ddr3_ba(mig_7series_0_DDR3_BA),
        .ddr3_cas_n(mig_7series_0_DDR3_CAS_N),
        .ddr3_ck_n(mig_7series_0_DDR3_CK_N),
        .ddr3_ck_p(mig_7series_0_DDR3_CK_P),
        .ddr3_cke(mig_7series_0_DDR3_CKE),
        .ddr3_cs_n(mig_7series_0_DDR3_CS_N),
        .ddr3_dm(mig_7series_0_DDR3_DM),
        .ddr3_dq(ddr3_sdram_dq[15:0]),
        .ddr3_dqs_n(ddr3_sdram_dqs_n[1:0]),
        .ddr3_dqs_p(ddr3_sdram_dqs_p[1:0]),
        .ddr3_odt(mig_7series_0_DDR3_ODT),
        .ddr3_ras_n(mig_7series_0_DDR3_RAS_N),
        .ddr3_reset_n(mig_7series_0_DDR3_RESET_N),
        .ddr3_we_n(mig_7series_0_DDR3_WE_N),
        .s_axi_araddr(axi_core_mig_0_mig_ARADDR),
        .s_axi_arburst(axi_core_mig_0_mig_ARBURST),
        .s_axi_arcache(axi_core_mig_0_mig_ARCACHE),
        .s_axi_arid(axi_core_mig_0_mig_ARID),
        .s_axi_arlen(axi_core_mig_0_mig_ARLEN),
        .s_axi_arlock(axi_core_mig_0_mig_ARLOCK),
        .s_axi_arprot(axi_core_mig_0_mig_ARPROT),
        .s_axi_arqos({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arready(axi_core_mig_0_mig_ARREADY),
        .s_axi_arsize(axi_core_mig_0_mig_ARSIZE),
        .s_axi_arvalid(axi_core_mig_0_mig_ARVALID),
        .s_axi_awaddr(axi_core_mig_0_mig_AWADDR),
        .s_axi_awburst(axi_core_mig_0_mig_AWBURST),
        .s_axi_awcache(axi_core_mig_0_mig_AWCACHE),
        .s_axi_awid(axi_core_mig_0_mig_AWID),
        .s_axi_awlen(axi_core_mig_0_mig_AWLEN),
        .s_axi_awlock(axi_core_mig_0_mig_AWLOCK),
        .s_axi_awprot(axi_core_mig_0_mig_AWPROT),
        .s_axi_awqos(axi_core_mig_0_mig_AWQOS),
        .s_axi_awready(axi_core_mig_0_mig_AWREADY),
        .s_axi_awsize(axi_core_mig_0_mig_AWSIZE),
        .s_axi_awvalid(axi_core_mig_0_mig_AWVALID),
        .s_axi_bid(axi_core_mig_0_mig_BID),
        .s_axi_bready(axi_core_mig_0_mig_BREADY),
        .s_axi_bresp(axi_core_mig_0_mig_BRESP),
        .s_axi_bvalid(axi_core_mig_0_mig_BVALID),
        .s_axi_rdata(axi_core_mig_0_mig_RDATA),
        .s_axi_rid(axi_core_mig_0_mig_RID),
        .s_axi_rlast(axi_core_mig_0_mig_RLAST),
        .s_axi_rready(axi_core_mig_0_mig_RREADY),
        .s_axi_rresp(axi_core_mig_0_mig_RRESP),
        .s_axi_rvalid(axi_core_mig_0_mig_RVALID),
        .s_axi_wdata(axi_core_mig_0_mig_WDATA),
        .s_axi_wlast(axi_core_mig_0_mig_WLAST),
        .s_axi_wready(axi_core_mig_0_mig_WREADY),
        .s_axi_wstrb(axi_core_mig_0_mig_WSTRB),
        .s_axi_wvalid(axi_core_mig_0_mig_WVALID),
        .sys_clk_i(buffer_0_buf_clk1),
        .sys_rst(reset_0_1),
        .ui_clk(mig_7series_0_ui_clk),
        .ui_clk_sync_rst(mig_7series_0_ui_clk_sync_rst));
endmodule
