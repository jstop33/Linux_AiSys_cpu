//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2023.2 (lin64) Build 4029153 Fri Oct 13 20:13:54 MDT 2023
//Date        : Fri Aug  1 15:51:22 2025
//Host        : fpgatest running 64-bit Ubuntu 20.04.6 LTS
//Command     : generate_target design_1.bd
//Design      : design_1
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "design_1,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=design_1,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=10,numReposBlks=10,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=2,numPkgbdBlks=0,bdsource=USER,synth_mode=Hierarchical}" *) (* HW_HANDOFF = "design_1.hwdef" *) 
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
  wire axi_core_mig_0_reset_n;
  wire axi_uartlite_0_tx;
  wire [63:0]blk_mem_gen_0_douta;
  wire [11:0]blk_mem_gen_1_douta;
  wire [63:0]blk_mem_gen_2_douta;
  wire [11:0]blk_mem_gen_3_douta;
  wire buffer_0_buf_clk1;
  wire buffer_0_buf_clk2;
  wire clk_0_1;
  wire clk_wiz_0_clk_out1;
  wire [15:0]cpu_io_top_0_cpu_p_f_cpu_d_data;
  wire [15:0]cpu_io_top_0_cpu_p_t_cpu_d_data;
  wire [12:0]cpu_io_top_0_d_data_addra;
  wire cpu_io_top_0_d_data_clka;
  wire [63:0]cpu_io_top_0_d_data_dina;
  wire cpu_io_top_0_d_data_ena;
  wire cpu_io_top_0_d_data_wea;
  wire [12:0]cpu_io_top_0_d_tag_addra;
  wire cpu_io_top_0_d_tag_clka;
  wire [11:0]cpu_io_top_0_d_tag_dina;
  wire cpu_io_top_0_d_tag_ena;
  wire cpu_io_top_0_d_tag_wea;
  wire [12:0]cpu_io_top_0_i_data_addra;
  wire cpu_io_top_0_i_data_clka;
  wire [63:0]cpu_io_top_0_i_data_dina;
  wire cpu_io_top_0_i_data_ena;
  wire cpu_io_top_0_i_data_wea;
  wire [12:0]cpu_io_top_0_i_tag_addra;
  wire cpu_io_top_0_i_tag_clka;
  wire [11:0]cpu_io_top_0_i_tag_dina;
  wire cpu_io_top_0_i_tag_ena;
  wire cpu_io_top_0_i_tag_wea;
  wire cpu_io_top_0_p_c_d_readM;
  wire cpu_io_top_0_p_c_d_writeM;
  wire [15:0]cpu_io_top_0_p_d_address;
  wire cpu_io_top_0_p_d_readM;
  wire cpu_io_top_0_p_d_writeM;
  wire [63:0]cpu_io_top_0_p_f_cpu_d_data;
  wire cpu_io_top_0_p_hit;
  wire [1:0]cpu_io_top_0_p_ls;
  wire [2:0]cpu_io_top_0_p_num_q;
  wire [63:0]cpu_io_top_0_p_t_cpu_d_data;
  wire [31:0]cpu_io_top_0_uart_ARADDR;
  wire cpu_io_top_0_uart_ARREADY;
  wire cpu_io_top_0_uart_ARVALID;
  wire [31:0]cpu_io_top_0_uart_AWADDR;
  wire cpu_io_top_0_uart_AWREADY;
  wire cpu_io_top_0_uart_AWVALID;
  wire cpu_io_top_0_uart_BREADY;
  wire [1:0]cpu_io_top_0_uart_BRESP;
  wire cpu_io_top_0_uart_BVALID;
  wire [31:0]cpu_io_top_0_uart_RDATA;
  wire cpu_io_top_0_uart_RREADY;
  wire [1:0]cpu_io_top_0_uart_RRESP;
  wire cpu_io_top_0_uart_RVALID;
  wire [31:0]cpu_io_top_0_uart_WDATA;
  wire cpu_io_top_0_uart_WREADY;
  wire [3:0]cpu_io_top_0_uart_WSTRB;
  wire cpu_io_top_0_uart_WVALID;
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
  design_1_axi_uartlite_0_0 axi_uartlite_0
       (.rx(rx_0_1),
        .s_axi_aclk(mig_7series_0_ui_clk),
        .s_axi_araddr(cpu_io_top_0_uart_ARADDR[3:0]),
        .s_axi_aresetn(axi_core_mig_0_reset_n),
        .s_axi_arready(cpu_io_top_0_uart_ARREADY),
        .s_axi_arvalid(cpu_io_top_0_uart_ARVALID),
        .s_axi_awaddr(cpu_io_top_0_uart_AWADDR[3:0]),
        .s_axi_awready(cpu_io_top_0_uart_AWREADY),
        .s_axi_awvalid(cpu_io_top_0_uart_AWVALID),
        .s_axi_bready(cpu_io_top_0_uart_BREADY),
        .s_axi_bresp(cpu_io_top_0_uart_BRESP),
        .s_axi_bvalid(cpu_io_top_0_uart_BVALID),
        .s_axi_rdata(cpu_io_top_0_uart_RDATA),
        .s_axi_rready(cpu_io_top_0_uart_RREADY),
        .s_axi_rresp(cpu_io_top_0_uart_RRESP),
        .s_axi_rvalid(cpu_io_top_0_uart_RVALID),
        .s_axi_wdata(cpu_io_top_0_uart_WDATA),
        .s_axi_wready(cpu_io_top_0_uart_WREADY),
        .s_axi_wstrb(cpu_io_top_0_uart_WSTRB),
        .s_axi_wvalid(cpu_io_top_0_uart_WVALID),
        .tx(axi_uartlite_0_tx));
  design_1_blk_mem_gen_0_0 blk_mem_gen_0
       (.addra(cpu_io_top_0_d_data_addra),
        .clka(cpu_io_top_0_d_data_clka),
        .dina(cpu_io_top_0_d_data_dina),
        .douta(blk_mem_gen_0_douta),
        .ena(cpu_io_top_0_d_data_ena),
        .wea(cpu_io_top_0_d_data_wea));
  design_1_blk_mem_gen_1_0 blk_mem_gen_1
       (.addra(cpu_io_top_0_d_tag_addra),
        .clka(cpu_io_top_0_d_tag_clka),
        .dina(cpu_io_top_0_d_tag_dina),
        .douta(blk_mem_gen_1_douta),
        .ena(cpu_io_top_0_d_tag_ena),
        .wea(cpu_io_top_0_d_tag_wea));
  design_1_blk_mem_gen_2_0 blk_mem_gen_2
       (.addra(cpu_io_top_0_i_data_addra),
        .clka(cpu_io_top_0_i_data_clka),
        .dina(cpu_io_top_0_i_data_dina),
        .douta(blk_mem_gen_2_douta),
        .ena(cpu_io_top_0_i_data_ena),
        .wea(cpu_io_top_0_i_data_wea));
  design_1_blk_mem_gen_3_0 blk_mem_gen_3
       (.addra(cpu_io_top_0_i_tag_addra),
        .clka(cpu_io_top_0_i_tag_clka),
        .dina(cpu_io_top_0_i_tag_dina),
        .douta(blk_mem_gen_3_douta),
        .ena(cpu_io_top_0_i_tag_ena),
        .wea(cpu_io_top_0_i_tag_wea));
  design_1_buffer_0_0 buffer_0
       (.buf_clk1(buffer_0_buf_clk1),
        .buf_clk2(buffer_0_buf_clk2),
        .clk(clk_0_1));
  design_1_clk_wiz_0_1 clk_wiz_0
       (.clk_in1(buffer_0_buf_clk2),
        .clk_out1(clk_wiz_0_clk_out1),
        .reset(reset_0_1));
  design_1_cpu_io_top_0_0 cpu_io_top_0
       (.clk(mig_7series_0_ui_clk),
        .cpu_p_f_cpu_d_data(cpu_io_top_0_cpu_p_f_cpu_d_data),
        .cpu_p_t_cpu_d_data(cpu_io_top_0_cpu_p_t_cpu_d_data),
        .d_data_addra(cpu_io_top_0_d_data_addra),
        .d_data_clka(cpu_io_top_0_d_data_clka),
        .d_data_dina(cpu_io_top_0_d_data_dina),
        .d_data_douta(blk_mem_gen_0_douta),
        .d_data_ena(cpu_io_top_0_d_data_ena),
        .d_data_wea(cpu_io_top_0_d_data_wea),
        .d_tag_addra(cpu_io_top_0_d_tag_addra),
        .d_tag_clka(cpu_io_top_0_d_tag_clka),
        .d_tag_dina(cpu_io_top_0_d_tag_dina),
        .d_tag_douta(blk_mem_gen_1_douta),
        .d_tag_ena(cpu_io_top_0_d_tag_ena),
        .d_tag_wea(cpu_io_top_0_d_tag_wea),
        .i_data_addra(cpu_io_top_0_i_data_addra),
        .i_data_clka(cpu_io_top_0_i_data_clka),
        .i_data_dina(cpu_io_top_0_i_data_dina),
        .i_data_douta(blk_mem_gen_2_douta),
        .i_data_ena(cpu_io_top_0_i_data_ena),
        .i_data_wea(cpu_io_top_0_i_data_wea),
        .i_tag_addra(cpu_io_top_0_i_tag_addra),
        .i_tag_clka(cpu_io_top_0_i_tag_clka),
        .i_tag_dina(cpu_io_top_0_i_tag_dina),
        .i_tag_douta(blk_mem_gen_3_douta),
        .i_tag_ena(cpu_io_top_0_i_tag_ena),
        .i_tag_wea(cpu_io_top_0_i_tag_wea),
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
        .p_c_d_readM(cpu_io_top_0_p_c_d_readM),
        .p_c_d_writeM(cpu_io_top_0_p_c_d_writeM),
        .p_d_address(cpu_io_top_0_p_d_address),
        .p_d_readM(cpu_io_top_0_p_d_readM),
        .p_d_writeM(cpu_io_top_0_p_d_writeM),
        .p_f_cpu_d_data(cpu_io_top_0_p_f_cpu_d_data),
        .p_hit(cpu_io_top_0_p_hit),
        .p_ls(cpu_io_top_0_p_ls),
        .p_num_q(cpu_io_top_0_p_num_q),
        .p_t_cpu_d_data(cpu_io_top_0_p_t_cpu_d_data),
        .reset(mig_7series_0_ui_clk_sync_rst),
        .reset_n(axi_core_mig_0_reset_n),
        .uart_araddr(cpu_io_top_0_uart_ARADDR),
        .uart_arready(cpu_io_top_0_uart_ARREADY),
        .uart_arvalid(cpu_io_top_0_uart_ARVALID),
        .uart_awaddr(cpu_io_top_0_uart_AWADDR),
        .uart_awready(cpu_io_top_0_uart_AWREADY),
        .uart_awvalid(cpu_io_top_0_uart_AWVALID),
        .uart_bready(cpu_io_top_0_uart_BREADY),
        .uart_bresp(cpu_io_top_0_uart_BRESP),
        .uart_bvalid(cpu_io_top_0_uart_BVALID),
        .uart_rdata(cpu_io_top_0_uart_RDATA),
        .uart_rready(cpu_io_top_0_uart_RREADY),
        .uart_rresp(cpu_io_top_0_uart_RRESP),
        .uart_rvalid(cpu_io_top_0_uart_RVALID),
        .uart_wdata(cpu_io_top_0_uart_WDATA),
        .uart_wready(cpu_io_top_0_uart_WREADY),
        .uart_wstrb(cpu_io_top_0_uart_WSTRB),
        .uart_wvalid(cpu_io_top_0_uart_WVALID));
  design_1_ila_0_0 ila_0
       (.clk(mig_7series_0_ui_clk),
        .probe0(cpu_io_top_0_p_d_writeM),
        .probe1(cpu_io_top_0_p_d_readM),
        .probe10(cpu_io_top_0_d_data_wea),
        .probe11(cpu_io_top_0_d_tag_addra),
        .probe12(cpu_io_top_0_d_tag_clka),
        .probe13(cpu_io_top_0_d_tag_dina),
        .probe14(blk_mem_gen_1_douta),
        .probe15(cpu_io_top_0_d_tag_ena),
        .probe16(cpu_io_top_0_d_tag_wea),
        .probe17(cpu_io_top_0_p_hit),
        .probe18(cpu_io_top_0_p_ls),
        .probe19(cpu_io_top_0_p_num_q),
        .probe2(cpu_io_top_0_p_t_cpu_d_data),
        .probe20(cpu_io_top_0_p_c_d_writeM),
        .probe21(cpu_io_top_0_p_c_d_readM),
        .probe22(cpu_io_top_0_cpu_p_f_cpu_d_data),
        .probe23(cpu_io_top_0_cpu_p_t_cpu_d_data),
        .probe3(cpu_io_top_0_p_f_cpu_d_data),
        .probe4(cpu_io_top_0_p_d_address),
        .probe5(cpu_io_top_0_d_data_addra),
        .probe6(cpu_io_top_0_d_data_clka),
        .probe7(cpu_io_top_0_d_data_dina),
        .probe8(blk_mem_gen_0_douta),
        .probe9(cpu_io_top_0_d_data_ena));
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
