//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2023.2 (lin64) Build 4029153 Fri Oct 13 20:13:54 MDT 2023
//Date        : Fri Aug  1 15:59:23 2025
//Host        : fpgatest running 64-bit Ubuntu 20.04.6 LTS
//Command     : generate_target design_2.bd
//Design      : design_2
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "design_2,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=design_2,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=6,numReposBlks=6,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=2,numPkgbdBlks=0,bdsource=USER,synth_mode=Hierarchical}" *) (* HW_HANDOFF = "design_2.hwdef" *) 
module design_2
   (Clk_0,
    Reset_N_0,
    is_halted_0,
    num_inst_0,
    output_port_0,
    output_valid_0,
    p_next_inc_0);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.CLK_0 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.CLK_0, CLK_DOMAIN design_2_Clk_0, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input Clk_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.RESET_N_0 RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.RESET_N_0, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input Reset_N_0;
  output is_halted_0;
  output [15:0]num_inst_0;
  output [15:0]output_port_0;
  output output_valid_0;
  output [15:0]p_next_inc_0;

  wire Clk_0_1;
  wire Memory_sim_0_d_data_valid;
  wire Memory_sim_0_i_data_valid;
  wire [63:0]Memory_sim_0_out_d_data;
  wire [63:0]Memory_sim_0_out_i_data;
  wire Reset_N_0_1;
  wire [63:0]blk_mem_gen_0_douta;
  wire [11:0]blk_mem_gen_1_douta;
  wire [63:0]blk_mem_gen_2_douta;
  wire [11:0]blk_mem_gen_3_douta;
  wire [15:0]cpu_0_d_address;
  wire [12:0]cpu_0_d_data_addra;
  wire cpu_0_d_data_clka;
  wire [63:0]cpu_0_d_data_dina;
  wire cpu_0_d_data_ena;
  wire cpu_0_d_data_wea;
  wire cpu_0_d_readM;
  wire [12:0]cpu_0_d_tag_addra;
  wire cpu_0_d_tag_clka;
  wire [11:0]cpu_0_d_tag_dina;
  wire cpu_0_d_tag_ena;
  wire cpu_0_d_tag_wea;
  wire cpu_0_d_writeM;
  wire [15:0]cpu_0_i_address;
  wire [12:0]cpu_0_i_data_addra;
  wire cpu_0_i_data_clka;
  wire [63:0]cpu_0_i_data_dina;
  wire cpu_0_i_data_ena;
  wire cpu_0_i_data_wea;
  wire cpu_0_i_readM;
  wire [12:0]cpu_0_i_tag_addra;
  wire cpu_0_i_tag_clka;
  wire [11:0]cpu_0_i_tag_dina;
  wire cpu_0_i_tag_ena;
  wire cpu_0_i_tag_wea;
  wire cpu_0_i_writeM;
  wire cpu_0_is_halted;
  wire [15:0]cpu_0_num_inst;
  wire [63:0]cpu_0_out_d_data;
  wire [63:0]cpu_0_out_i_data;
  wire [15:0]cpu_0_output_port;
  wire cpu_0_output_valid;
  wire [15:0]cpu_0_p_next_inc;

  assign Clk_0_1 = Clk_0;
  assign Reset_N_0_1 = Reset_N_0;
  assign is_halted_0 = cpu_0_is_halted;
  assign num_inst_0[15:0] = cpu_0_num_inst;
  assign output_port_0[15:0] = cpu_0_output_port;
  assign output_valid_0 = cpu_0_output_valid;
  assign p_next_inc_0[15:0] = cpu_0_p_next_inc;
  design_2_Memory_sim_0_0 Memory_sim_0
       (.clk(Clk_0_1),
        .d_address(cpu_0_d_address),
        .d_data_valid(Memory_sim_0_d_data_valid),
        .d_readM(cpu_0_d_readM),
        .d_writeM(cpu_0_d_writeM),
        .i_address(cpu_0_i_address),
        .i_data_valid(Memory_sim_0_i_data_valid),
        .i_readM(cpu_0_i_readM),
        .i_writeM(cpu_0_i_writeM),
        .in_d_data(cpu_0_out_d_data),
        .in_i_data(cpu_0_out_i_data),
        .out_d_data(Memory_sim_0_out_d_data),
        .out_i_data(Memory_sim_0_out_i_data),
        .reset_n(Reset_N_0_1));
  design_2_blk_mem_gen_0_0 blk_mem_gen_0
       (.addra(cpu_0_d_data_addra),
        .clka(cpu_0_d_data_clka),
        .dina(cpu_0_d_data_dina),
        .douta(blk_mem_gen_0_douta),
        .ena(cpu_0_d_data_ena),
        .wea(cpu_0_d_data_wea));
  design_2_blk_mem_gen_1_0 blk_mem_gen_1
       (.addra(cpu_0_d_tag_addra),
        .clka(cpu_0_d_tag_clka),
        .dina(cpu_0_d_tag_dina),
        .douta(blk_mem_gen_1_douta),
        .ena(cpu_0_d_tag_ena),
        .wea(cpu_0_d_tag_wea));
  design_2_blk_mem_gen_2_0 blk_mem_gen_2
       (.addra(cpu_0_i_data_addra),
        .clka(cpu_0_i_data_clka),
        .dina(cpu_0_i_data_dina),
        .douta(blk_mem_gen_2_douta),
        .ena(cpu_0_i_data_ena),
        .wea(cpu_0_i_data_wea));
  design_2_blk_mem_gen_3_0 blk_mem_gen_3
       (.addra(cpu_0_i_tag_addra),
        .clka(cpu_0_i_tag_clka),
        .dina(cpu_0_i_tag_dina),
        .douta(blk_mem_gen_3_douta),
        .ena(cpu_0_i_tag_ena),
        .wea(cpu_0_i_tag_wea));
  design_2_cpu_0_0 cpu_0
       (.Clk(Clk_0_1),
        .Reset_N(Reset_N_0_1),
        .d_address(cpu_0_d_address),
        .d_data_addra(cpu_0_d_data_addra),
        .d_data_clka(cpu_0_d_data_clka),
        .d_data_dina(cpu_0_d_data_dina),
        .d_data_douta(blk_mem_gen_0_douta),
        .d_data_ena(cpu_0_d_data_ena),
        .d_data_valid(Memory_sim_0_d_data_valid),
        .d_data_wea(cpu_0_d_data_wea),
        .d_readM(cpu_0_d_readM),
        .d_tag_addra(cpu_0_d_tag_addra),
        .d_tag_clka(cpu_0_d_tag_clka),
        .d_tag_dina(cpu_0_d_tag_dina),
        .d_tag_douta(blk_mem_gen_1_douta),
        .d_tag_ena(cpu_0_d_tag_ena),
        .d_tag_wea(cpu_0_d_tag_wea),
        .d_writeM(cpu_0_d_writeM),
        .i_address(cpu_0_i_address),
        .i_data_addra(cpu_0_i_data_addra),
        .i_data_clka(cpu_0_i_data_clka),
        .i_data_dina(cpu_0_i_data_dina),
        .i_data_douta(blk_mem_gen_2_douta),
        .i_data_ena(cpu_0_i_data_ena),
        .i_data_valid(Memory_sim_0_i_data_valid),
        .i_data_wea(cpu_0_i_data_wea),
        .i_readM(cpu_0_i_readM),
        .i_tag_addra(cpu_0_i_tag_addra),
        .i_tag_clka(cpu_0_i_tag_clka),
        .i_tag_dina(cpu_0_i_tag_dina),
        .i_tag_douta(blk_mem_gen_3_douta),
        .i_tag_ena(cpu_0_i_tag_ena),
        .i_tag_wea(cpu_0_i_tag_wea),
        .i_writeM(cpu_0_i_writeM),
        .in_d_data(Memory_sim_0_out_d_data),
        .in_i_data(Memory_sim_0_out_i_data),
        .is_halted(cpu_0_is_halted),
        .num_inst(cpu_0_num_inst),
        .out_d_data(cpu_0_out_d_data),
        .out_i_data(cpu_0_out_i_data),
        .output_port(cpu_0_output_port),
        .output_valid(cpu_0_output_valid),
        .p_next_inc(cpu_0_p_next_inc));
endmodule
