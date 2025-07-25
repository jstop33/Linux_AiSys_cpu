-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2023.2 (lin64) Build 4029153 Fri Oct 13 20:13:54 MDT 2023
-- Date        : Fri Jul 25 14:18:51 2025
-- Host        : fpgatest running 64-bit Ubuntu 20.04.6 LTS
-- Command     : write_vhdl -force -mode synth_stub -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_1_axi_core_mig_0_0_stub.vhdl
-- Design      : design_1_axi_core_mig_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7a100tcsg324-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  Port ( 
    uart_araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    uart_arready : in STD_LOGIC;
    uart_arvalid : out STD_LOGIC;
    uart_awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    uart_awready : in STD_LOGIC;
    uart_awvalid : out STD_LOGIC;
    uart_bready : out STD_LOGIC;
    uart_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    uart_bvalid : in STD_LOGIC;
    uart_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    uart_rready : out STD_LOGIC;
    uart_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    uart_rvalid : in STD_LOGIC;
    uart_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    uart_wready : in STD_LOGIC;
    uart_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    uart_wvalid : out STD_LOGIC;
    clk : in STD_LOGIC;
    reset : in STD_LOGIC;
    reset_n : out STD_LOGIC;
    mig_awid : out STD_LOGIC_VECTOR ( 3 downto 0 );
    mig_awaddr : out STD_LOGIC_VECTOR ( 27 downto 0 );
    mig_awlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    mig_awsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    mig_awburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    mig_awlock : out STD_LOGIC;
    mig_awcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    mig_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    mig_awqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    mig_awvalid : out STD_LOGIC;
    mig_awready : in STD_LOGIC;
    mig_wdata : out STD_LOGIC_VECTOR ( 63 downto 0 );
    mig_wstrb : out STD_LOGIC_VECTOR ( 7 downto 0 );
    mig_wlast : out STD_LOGIC;
    mig_wvalid : out STD_LOGIC;
    mig_wready : in STD_LOGIC;
    mig_bready : out STD_LOGIC;
    mig_bid : in STD_LOGIC_VECTOR ( 3 downto 0 );
    mig_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    mig_bvalid : in STD_LOGIC;
    mig_arid : out STD_LOGIC_VECTOR ( 3 downto 0 );
    mig_araddr : out STD_LOGIC_VECTOR ( 27 downto 0 );
    mig_arlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    mig_arsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    mig_arburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    mig_arlock : out STD_LOGIC;
    mig_arcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    mig_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    mig_arvalid : out STD_LOGIC;
    mig_rready : out STD_LOGIC;
    mig_arready : in STD_LOGIC;
    mig_rid : in STD_LOGIC_VECTOR ( 3 downto 0 );
    mig_rdata : in STD_LOGIC_VECTOR ( 63 downto 0 );
    mig_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    mig_rlast : in STD_LOGIC;
    mig_rvalid : in STD_LOGIC;
    p_w_mem_data : out STD_LOGIC_VECTOR ( 15 downto 0 );
    p_w_mem_data_valid : out STD_LOGIC;
    p_x_num_q : out STD_LOGIC_VECTOR ( 15 downto 0 );
    p_state : out STD_LOGIC_VECTOR ( 2 downto 0 );
    p_buffer_decrease : out STD_LOGIC;
    p_append : out STD_LOGIC;
    p_mem_data : out STD_LOGIC_VECTOR ( 63 downto 0 );
    p_mem_ready : out STD_LOGIC;
    p_i_readM : out STD_LOGIC;
    p_fill : out STD_LOGIC_VECTOR ( 15 downto 0 );
    pp_w_mem_data_valid : out STD_LOGIC;
    p_four_word : out STD_LOGIC_VECTOR ( 1 downto 0 );
    p_rburst_num : out STD_LOGIC_VECTOR ( 1 downto 0 );
    p_i_data : out STD_LOGIC_VECTOR ( 63 downto 0 );
    p_d_data : out STD_LOGIC_VECTOR ( 63 downto 0 );
    p_i_data_valid : out STD_LOGIC;
    p_d_data_valid : out STD_LOGIC;
    p_ls : out STD_LOGIC_VECTOR ( 1 downto 0 );
    p_hit : out STD_LOGIC;
    p_data_bank : out STD_LOGIC_VECTOR ( 255 downto 0 );
    p_block : out STD_LOGIC;
    p_c_i_address : out STD_LOGIC_VECTOR ( 15 downto 0 );
    p_c_t_cpu_i_data : out STD_LOGIC_VECTOR ( 15 downto 0 );
    p_c_i_data_valid : out STD_LOGIC;
    p_d_address : out STD_LOGIC_VECTOR ( 15 downto 0 );
    p_f_cpu_d_data : out STD_LOGIC_VECTOR ( 63 downto 0 );
    p_d_writeM : out STD_LOGIC;
    p_d_readM : out STD_LOGIC
  );

end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture stub of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "uart_araddr[31:0],uart_arready,uart_arvalid,uart_awaddr[31:0],uart_awready,uart_awvalid,uart_bready,uart_bresp[1:0],uart_bvalid,uart_rdata[31:0],uart_rready,uart_rresp[1:0],uart_rvalid,uart_wdata[31:0],uart_wready,uart_wstrb[3:0],uart_wvalid,clk,reset,reset_n,mig_awid[3:0],mig_awaddr[27:0],mig_awlen[7:0],mig_awsize[2:0],mig_awburst[1:0],mig_awlock,mig_awcache[3:0],mig_awprot[2:0],mig_awqos[3:0],mig_awvalid,mig_awready,mig_wdata[63:0],mig_wstrb[7:0],mig_wlast,mig_wvalid,mig_wready,mig_bready,mig_bid[3:0],mig_bresp[1:0],mig_bvalid,mig_arid[3:0],mig_araddr[27:0],mig_arlen[7:0],mig_arsize[2:0],mig_arburst[1:0],mig_arlock,mig_arcache[3:0],mig_arprot[2:0],mig_arvalid,mig_rready,mig_arready,mig_rid[3:0],mig_rdata[63:0],mig_rresp[1:0],mig_rlast,mig_rvalid,p_w_mem_data[15:0],p_w_mem_data_valid,p_x_num_q[15:0],p_state[2:0],p_buffer_decrease,p_append,p_mem_data[63:0],p_mem_ready,p_i_readM,p_fill[15:0],pp_w_mem_data_valid,p_four_word[1:0],p_rburst_num[1:0],p_i_data[63:0],p_d_data[63:0],p_i_data_valid,p_d_data_valid,p_ls[1:0],p_hit,p_data_bank[255:0],p_block,p_c_i_address[15:0],p_c_t_cpu_i_data[15:0],p_c_i_data_valid,p_d_address[15:0],p_f_cpu_d_data[63:0],p_d_writeM,p_d_readM";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "axi_core_mig,Vivado 2023.2";
begin
end;
