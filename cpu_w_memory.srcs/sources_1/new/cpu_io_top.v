`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/25/2025 03:34:44 PM
// Design Name: 
// Module Name: cpu_io_top
// Project Name:  
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module cpu_io_top(  
    output [31:0] uart_araddr,
    input uart_arready, 
    output uart_arvalid,
    output [31:0] uart_awaddr,
    input uart_awready,
    output uart_awvalid,    
    output uart_bready,
    input [1:0] uart_bresp,
    input uart_bvalid,
    input [31:0] uart_rdata,
    output uart_rready,
    input [1:0] uart_rresp,
    input uart_rvalid,
    output [31:0] uart_wdata, 
    input uart_wready,
    output [3:0] uart_wstrb, 
    output uart_wvalid,
    
    input clk,
    input reset,
    output reset_n,
    
    
    // write address
    output [3:0] mig_awid,
    output [27:0] mig_awaddr,
    output [7:0] mig_awlen,
    output [2:0] mig_awsize,
    output [1:0] mig_awburst,
    output mig_awlock, 
    output [3:0] mig_awcache,
    output [2:0] mig_awprot,
    output [3:0] mig_awqos,
    output mig_awvalid,
    input mig_awready,
    // write  
    output [63:0] mig_wdata,
    output [7:0] mig_wstrb, 
    output mig_wlast,
    output mig_wvalid,
    input mig_wready,
          
    // write response
    output mig_bready,
    input [3:0] mig_bid,
    input [1:0] mig_bresp,
    input mig_bvalid,
         
    // read address
    output [3:0] mig_arid,
    output [27:0] mig_araddr,
    output [7:0] mig_arlen,
    output [2:0] mig_arsize,
    output [1:0] mig_arburst,
    output mig_arlock,
    output  [3:0] mig_arcache,
    output [2:0] mig_arprot,
    output mig_arvalid,
            
    // read
    output mig_rready,
    input mig_arready,
    input [3:0] mig_rid,
    input [63:0] mig_rdata,             
    input [1:0] mig_rresp,
    input mig_rlast,   
    input mig_rvalid,
    output p_mem_ready,
    output p_DMA_data_valid,
    output [15:0] p_DMA_address,
    output [63:0] p_DMA_data, 
    output p_write_commit,
    
    output [`WORD_SIZE-1:0] p_mem_boot_cnt,
    output [`WORD_SIZE-1:0] p_length,
    output p_boot,
    output p_length_valid,
    output p_d_readM,
	output p_d_writeM,
	output [`WORD_SIZE-1:0] p_d_address,
	output [4*`WORD_SIZE-1:0] p_f_cpu_d_data,
	output [4*`WORD_SIZE-1:0] p_t_cpu_d_data,
    output p_d_data_valid,
    output [`WORD_SIZE-1:0] p_i_address,
	output [4*`WORD_SIZE-1:0] p_t_cpu_i_data,
    output p_i_data_valid,
    output p_i_readM,
    output p_is_halted,
    output [15:0] p_p_next_inc,
    output [`WORD_SIZE-1:0] p_output_port,
    output p_output_valid
        ); 
        
    wire i_readM;  
	wire i_writeM;
	wire [`WORD_SIZE-1:0] i_address;
	wire [4*`WORD_SIZE-1:0] f_cpu_i_data;		
	wire [4*`WORD_SIZE-1:0] t_cpu_i_data;	
	
	// Data memory interface
	wire d_readM;
	wire d_writeM;
	wire [`WORD_SIZE-1:0] d_address;
	wire [4*`WORD_SIZE-1:0] f_cpu_d_data;
	wire [4*`WORD_SIZE-1:0] t_cpu_d_data;
    wire i_data_valid;
    wire d_data_valid;  
    wire mem_ready;  
    
	wire is_halted;				// set if the cpu is halted 
	wire host_data_valid;
	wire [`WORD_SIZE-1:0] host_data;  
	
	wire DMA_data_valid; 
	wire [`WORD_SIZE-1:0] DMA_address;
	wire [4*`WORD_SIZE-1:0] DMA_data;  
	 
	wire [`WORD_SIZE-1:0] output_port;  
	wire output_valid;
	 
	wire [15:0] num_inst;
    
    wire [`WORD_SIZE- 1:0] p_next_inc;
    wire write_commit;
     
    assign p_DMA_address = DMA_address;
    assign p_DMA_data = DMA_data;
    assign p_DMA_data_valid = DMA_data_valid;
    assign p_write_commit = write_commit;
    assign p_mem_ready = mem_ready;
    assign p_d_writeM = d_writeM;
    assign p_d_readM = d_readM; 
    assign p_f_cpu_d_data = f_cpu_d_data;
    assign p_t_cpu_d_data = t_cpu_d_data;
    assign p_d_address = d_address;
    assign p_d_data_valid = d_data_valid;
    assign p_t_cpu_i_data = t_cpu_i_data;
    assign p_i_data_valid = i_data_valid;
    assign p_i_address = i_address; 
    assign p_i_readM = i_readM;
    assign p_is_halted = is_halted; 
    assign p_p_next_inc = p_next_inc;
    assign p_output_port = output_port; 
    assign p_output_valid = output_valid;
    
        
    cpu MAIN_CPU (clk, mem_ready, i_readM, i_writeM, i_address, t_cpu_i_data, f_cpu_i_data, i_data_valid, d_readM, d_writeM, d_address, t_cpu_d_data,f_cpu_d_data, 
	d_data_valid, num_inst, output_port,output_valid, is_halted,  p_next_inc);
	
	axi_core_mig UART_INTERFACE (uart_araddr,uart_arready, uart_arvalid,uart_awaddr,uart_awready,uart_awvalid,uart_bready,uart_bresp,uart_bvalid,uart_rdata,uart_rready,
    uart_rresp,uart_rvalid,uart_wdata,uart_wready,uart_wstrb,uart_wvalid,clk,reset,reset_n, output_port, output_valid, p_next_inc, host_data, host_data_valid
        );
        
    DMA_engine DMA_ENGINE( clk, reset_n,host_data, host_data_valid,write_commit,DMA_address,DMA_data,DMA_data_valid,mem_ready, p_mem_boot_cnt,p_length,p_boot,
    p_length_valid);
	
	Memory_axi MEMORY_INTERFACE (clk, reset_n, i_readM, i_writeM, i_address, f_cpu_i_data, t_cpu_i_data, i_data_valid, d_readM, d_writeM, d_address, 
	f_cpu_d_data, t_cpu_d_data, d_data_valid, DMA_address, DMA_data, DMA_data_valid, write_commit,
	mig_awid,mig_awaddr,mig_awlen,mig_awsize,mig_awburst,mig_awlock,mig_awcache,mig_awprot,mig_awqos,mig_awvalid,mig_awready,
	mig_wdata,mig_wstrb, mig_wlast,mig_wvalid,mig_wready,
    mig_bready,mig_bid,mig_bresp,mig_bvalid,
    mig_arid,mig_araddr,mig_arlen,mig_arsize,mig_arburst,mig_arlock,mig_arcache,mig_arprot,mig_arvalid,
    mig_rready,mig_arready,mig_rid,mig_rdata, mig_rresp,mig_rlast,mig_rvalid);	
    
    
       
endmodule
