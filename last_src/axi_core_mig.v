`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/30/2025 10:59:22 AM
// Design Name: 
// Module Name: axi_core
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
`define NUM_TEST 58
`define WORD_SIZE 16
`define READ_MAX 216

    
module axi_core_mig (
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
    
    output [15:0] p_w_mem_data,
    output p_w_mem_data_valid,
    output [15:0] p_x_num_q,
    output [2:0] p_state,
    output p_buffer_decrease,
    output p_append,
    output [63:0] p_mem_data,
    output p_mem_ready,
    output p_i_readM,
    output [15:0] p_fill,
    output pp_w_mem_data_valid,
    output [1:0] p_four_word,
    output [1:0] p_rburst_num,
    output [63:0] p_i_data,
    output [63:0] p_d_data,
    output p_i_data_valid,
    output p_d_data_valid,
    output [1:0] p_ls,
    output p_hit,
    output [16*`WORD_SIZE - 1:0] p_data_bank,
    output p_block, 
    output [`WORD_SIZE-1:0] p_c_i_address,
    output [`WORD_SIZE-1:0] p_c_t_cpu_i_data,
    output p_c_i_data_valid,
    output [`WORD_SIZE-1:0] p_d_address,
    output [4*`WORD_SIZE - 1:0] p_f_cpu_d_data,
    output p_d_writeM,
    output p_d_readM
        );
    
    
    
    reg [2:0] state;
    reg [2:0] next_state;
       
    reg cpu_rx_valid;
    reg [7:0] data_to_xmit; // treat it as output for core
    reg [7:0] next_data_to_xmit;
    reg buffer_decrease;
    
    reg [15:0] x_data_reg [`NUM_TEST-1:0];
    
    reg [15:0] next_x_data_reg [`NUM_TEST-1:0];
    
    reg [7:0] x_num_q;
    reg [7:0] next_x_num_q;
    reg [7:0] num_output;
    reg [7:0] next_num_output;
    wire [15:0] num_inst;
    wire [`WORD_SIZE- 1:0] output_port;
    wire [`WORD_SIZE- 1:0] p_next_inc;
    wire output_valid;
    reg [15:0] last_p_next_inc;
    integer i;
    
    reg r_awvalid;
    reg r_wvalid;
    reg [31:0] r_wdata;
    reg [31:0] r_awaddr;
    reg r_bready;
    // channels that i don't care about
    reg r_arvalid;
    reg [3:0] r_wstrb;
    
    reg [31:0] r_araddr;
    reg r_rready;
    reg [1:0] r_state;
    
    reg [15:0] num_of_read;
    reg [15:0] next_num_of_read;
    reg concat;
    reg next_concat;
    reg Tx_concat;
    reg next_Tx_concat;
    reg [15:0] w_mem_data;
    reg w_mem_data_valid;
    reg [15:0] next_w_mem_data;
    reg next_w_mem_data_valid;
    reg [`WORD_SIZE*10 - 1:0] r_queue;
    reg r_ui_sync_reset;
    reg r_ui_sync_reset_n;
    
    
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
    
	// for debuging purpose
	//wire [`WORD_SIZE-1:0] num_inst;		// number of instruction during execution
	//wire [`WORD_SIZE-1:0] output_port;	// this will be used for a "WWD" instruction
	wire is_halted;				// set if the cpu is halted

	// instantiate the unit under test
	cpu UUT (clk, mem_ready, i_readM, i_writeM, i_address, t_cpu_i_data, f_cpu_i_data, i_data_valid, d_readM, d_writeM, d_address, t_cpu_d_data,f_cpu_d_data, 
	d_data_valid, num_inst, output_port,output_valid, is_halted,  p_next_inc, p_ls,p_hit,p_data_bank,p_block,p_c_i_address,p_c_t_cpu_i_data,p_c_i_data_valid);
	
	
	Memory_axi NUUT(clk, reset_n, i_readM, i_writeM, i_address, f_cpu_i_data, t_cpu_i_data, i_data_valid, d_readM, d_writeM, d_address, 
	f_cpu_d_data, t_cpu_d_data, d_data_valid, w_mem_data, w_mem_data_valid, mem_ready,
	mig_awid,mig_awaddr,mig_awlen,mig_awsize,mig_awburst,mig_awlock,mig_awcache,mig_awprot,mig_awqos,mig_awvalid,mig_awready,
	mig_wdata,mig_wstrb, mig_wlast,mig_wvalid,mig_wready,
    mig_bready,mig_bid,mig_bresp,mig_bvalid,
    mig_arid,mig_araddr,mig_arlen,mig_arsize,mig_arburst,mig_arlock,mig_arcache,mig_arprot,mig_arvalid,
    mig_rready,mig_arready,mig_rid,mig_rdata, mig_rresp,mig_rlast,mig_rvalid,p_x_num_q,p_state,p_buffer_decrease,p_append,p_mem_data, p_fill, pp_w_mem_data_valid, p_four_word, p_rburst_num);	

    
    
    parameter READ_STAT_ADDR_Rx = 3'b000;
    parameter READ_STAT_DATA_Rx = 3'b001;
    parameter INPUT_ADDR = 3'b010;
    parameter INPUT_DATA = 3'b011;
    
    parameter IDLE = 3'b100;
    parameter TRANSMITTING = 3'b101;
    parameter READ_STAT_ADDR = 3'b110;
    parameter READ_STAT_DATA = 3'b111;
    
    assign uart_awvalid = r_awvalid;
    assign uart_wvalid = r_wvalid;
    assign uart_wdata = r_wdata;
    assign uart_awaddr = r_awaddr;
    assign uart_bready = r_bready;
    assign uart_arvalid = r_arvalid;
    assign reset_n = ~ reset;
    assign uart_wstrb = r_wstrb;
    assign uart_araddr = r_araddr;
    assign uart_rready = r_rready;
    
    assign p_w_mem_data = w_mem_data;
    assign p_w_mem_data_valid = w_mem_data_valid;
    assign p_mem_ready = mem_ready;
    assign p_i_readM = i_readM; 
    assign p_i_data = t_cpu_i_data;
    assign p_d_data = t_cpu_d_data;
    assign p_i_data_valid = i_data_valid;
    assign p_d_data_valid = d_data_valid;
    assign p_d_address = d_address;
    assign p_f_cpu_d_data = f_cpu_d_data;
    assign p_d_writeM = d_writeM;
    assign p_d_readM = d_readM;
    
    always @(*) begin // next_state and buffer for next edge
        buffer_decrease = 0;
        next_state = state;
        next_num_of_read = num_of_read;
        next_w_mem_data = w_mem_data;
        next_w_mem_data_valid = 0;
        next_concat = concat;
        next_Tx_concat = Tx_concat;
        case(state) 
        READ_STAT_ADDR_Rx: begin 
            if(uart_arready) begin 
               next_state = READ_STAT_DATA_Rx;
            end
        end
        READ_STAT_DATA_Rx: begin
            if(uart_rvalid) begin                
               if(uart_rdata[0] && uart_rresp == 2'b00) begin 
                   next_state =  INPUT_ADDR;
               end 
               else begin 
                   next_state = READ_STAT_ADDR_Rx;
               end 
            end
        end
        INPUT_ADDR: begin 
            if(uart_arready) begin
                next_state = INPUT_DATA;
            end
        end
        INPUT_DATA: begin 
            if(uart_rvalid) begin 
                if(uart_rresp == 2'b00) begin 
                    if(concat) begin 
                        next_w_mem_data_valid = 1;
                        next_w_mem_data = { uart_rdata[7:0],w_mem_data[7:0]};
                        if(num_of_read == `READ_MAX - 1) begin 
                            next_state = IDLE;
                            next_num_of_read = 16'h0;
                        end
                        else begin 
                            next_state = READ_STAT_ADDR_Rx;   
                            next_num_of_read = num_of_read + 16'h1;
                        end
                        next_concat = 0;
                    end
                    else begin 
                        next_w_mem_data = { 8'b0, uart_rdata[7:0]};
                        next_state = READ_STAT_ADDR_Rx; 
                        next_concat = 1;
                    end
                end
                else begin 
                    next_state = INPUT_ADDR;
                end 
            end
        end
        IDLE: begin 
            if(x_num_q >=  8'd1) begin
                if(uart_awready && uart_wready) begin
                    next_state = TRANSMITTING;   
                end
            end
        end
        TRANSMITTING: begin 
            if(uart_bvalid) begin 
                if(uart_bresp == 2'b00 ) begin
                    if(Tx_concat) begin 
                        next_state = READ_STAT_ADDR;            
                        buffer_decrease = 1;     
                        next_Tx_concat = 0;
                    end
                    else begin 
                        next_state = READ_STAT_ADDR;      
                        next_Tx_concat = 1;
                    end   
                end
            end
        end
        READ_STAT_ADDR: begin
            if(uart_arready) begin 
               next_state = READ_STAT_DATA;
            end
        end
        READ_STAT_DATA: begin 
            if(uart_rvalid) begin                
               if(!uart_rdata[3] && uart_rresp == 2'b00) begin 
                   next_state = IDLE;
               end 
               else begin 
                   next_state = READ_STAT_ADDR;
               end 
            end
        end
        endcase
        // buffer decrease edit
       //cpu_rx_valid = output_valid && (last_p_next_inc != p_next_inc) && (num_output <= 8'd58);
       cpu_rx_valid = output_valid && (last_p_next_inc != p_next_inc);
       next_num_output = num_output + cpu_rx_valid;
       next_x_num_q = x_num_q + cpu_rx_valid - buffer_decrease;
       
       if(buffer_decrease && cpu_rx_valid) begin 
           for (i = 0; i < `NUM_TEST - 1; i = i + 1) begin 
                next_x_data_reg[i] = x_data_reg[i+1];
           end
           next_x_data_reg[x_num_q - 1] = output_port;      
       end
       else if (buffer_decrease) begin 
           for (i = 0; i < `NUM_TEST - 1; i = i + 1) begin 
                next_x_data_reg[i] = x_data_reg[i+1];
           end
       end
       else if(cpu_rx_valid) begin 
           for (i = 0; i < `NUM_TEST; i = i + 1) begin 
                next_x_data_reg[i] = x_data_reg[i];
           end
           next_x_data_reg[x_num_q] = output_port;  
       end
       else begin 
           for (i = 0; i < `NUM_TEST; i = i + 1) begin 
                next_x_data_reg[i] = x_data_reg[i];
           end
       end
   end
      
    
   // output decode
   always @(*) begin // output decode 
      if(Tx_concat) begin    
          r_wdata = {24'b0, x_data_reg[0][15:8]};
      end
      else begin 
          r_wdata = {24'b0, x_data_reg[0][7:0]};
      end
      r_awaddr = 32'h4060_0004;
      r_araddr = 32'h4060_0008;     
      r_wstrb = 4'b1111;    
      case(state)
          READ_STAT_ADDR_Rx: begin 
              r_bready = 0;  
              r_arvalid = 1; 
              r_awvalid = 0;  
              r_rready = 0; 
              r_wvalid = 0;
          end
          READ_STAT_DATA_Rx: begin
              r_bready = 0;  
              r_arvalid = 0; 
              r_awvalid = 0;  
              r_rready = 1; 
              r_wvalid = 0;
          end
          INPUT_ADDR: begin 
              r_bready = 0;  
              r_arvalid = 1; 
              r_awvalid = 0;  
              r_rready = 0; 
              r_wvalid = 0;
              r_araddr = 32'h4060_0000;   
          end
          INPUT_DATA: begin 
              r_bready = 0;  
              r_arvalid = 0; 
              r_awvalid = 0;  
              r_rready = 1; 
              r_wvalid = 0;
              r_araddr = 32'h4060_0000;               
          end
          IDLE:  begin                   
              r_bready = 1;
              r_arvalid = 0;  
              r_awvalid = 1;    
              r_rready = 0;   
              if(x_num_q > 8'd0) begin 
                 r_wvalid = 1;
              end
              else begin
                 r_wvalid = 0;
              end                      
          end
          TRANSMITTING: begin       
              r_bready = 1;  
              r_arvalid = 0; 
              r_awvalid = 1;         
              r_rready = 0; 
              if(x_num_q > 8'd0) begin 
                 r_wvalid = 1;
              end
              else begin
                 r_wvalid = 0;
              end     
          end
          READ_STAT_ADDR: begin 
              r_bready = 0;  
              r_arvalid = 1; 
              r_awvalid = 0;  
              r_rready = 0; 
              r_wvalid = 0;
          end
          READ_STAT_DATA: begin 
              r_bready = 0;  
              r_arvalid = 0; 
              r_awvalid = 0;  
              r_rready = 1; 
              r_wvalid = 0;
          end
      endcase
   end

 
    always @(posedge clk) begin 
        if(reset) begin 
            state <= READ_STAT_ADDR_Rx; 
            x_num_q <= 8'd0; 
            last_p_next_inc <= 16'd0;
            concat <= 0;
            w_mem_data_valid = 0;    
            num_of_read <= 16'h0;
            num_output <= 8'd0;
            Tx_concat <= 0;
        end
        else begin 
            state <= next_state;
            x_num_q <= next_x_num_q;
            last_p_next_inc <= p_next_inc;
            for (i = 0; i < `NUM_TEST; i = i + 1) begin 
                x_data_reg[i] <= next_x_data_reg[i];
            end
            w_mem_data <= next_w_mem_data;
            w_mem_data_valid <= next_w_mem_data_valid;
            concat <= next_concat;
            num_of_read <= next_num_of_read;
            num_output <= next_num_output;
            Tx_concat <= next_Tx_concat;
        end  
    end
     
endmodule
