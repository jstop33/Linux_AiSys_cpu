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
    
    input [`WORD_SIZE- 1:0] output_port,
    input output_valid,
    input [`WORD_SIZE- 1:0]  p_next_inc,
    
    output [`WORD_SIZE- 1:0] out_w_mem_data,
    output out_w_mem_data_valid
        );
    
    
    
    reg [3:0] state;
    reg [3:0] next_state;
       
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

    
    parameter IDLE = 4'd0;
    
    parameter READ_STAT_ADDR_Tx = 4'd1;
    parameter READ_STAT_DATA_Tx = 4'd2;
    parameter WAIT_TRANSMIT = 4'd3;
    parameter TRANSMITTING = 4'd4;
    
    parameter READ_STAT_ADDR_Rx = 4'd5;
    parameter READ_STAT_DATA_Rx = 4'd7;
    parameter INPUT_ADDR = 4'd8;
    parameter INPUT_DATA = 4'd9;
    
    
    
    
    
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
    
    assign out_w_mem_data = w_mem_data;
    assign out_w_mem_data_valid = w_mem_data_valid;
    
    // if read status empty, go to idle
    
    always @(*) begin // next_state and buffer for next edge
        buffer_decrease = 0;
        next_state = state;
        next_w_mem_data = w_mem_data;
        next_w_mem_data_valid = 0;
        next_concat = concat;
        next_Tx_concat = Tx_concat;
        case(state) 
        
        IDLE: begin 
            if(x_num_q >=  8'd1) begin
               next_state = READ_STAT_ADDR_Tx;
            end
            else begin 
               next_state = READ_STAT_ADDR_Rx; 
            end
        end
        
        READ_STAT_ADDR_Tx: begin
            if(uart_arready) begin 
               next_state = READ_STAT_DATA_Tx;
            end
        end
        READ_STAT_DATA_Tx: begin 
            if(uart_rvalid) begin                
               if(!uart_rdata[3] && uart_rresp == 2'b00) begin 
                   next_state = WAIT_TRANSMIT;
               end 
               else begin 
                   next_state = READ_STAT_ADDR_Tx;
               end 
            end
        end
        
        WAIT_TRANSMIT: begin 
            if(uart_awready && uart_wready) begin
                next_state = TRANSMITTING;   
            end
        end
        
        TRANSMITTING: begin 
            if(uart_bvalid) begin 
                if(uart_bresp == 2'b00 ) begin
                    if(Tx_concat) begin 
                        next_state = IDLE;            
                        buffer_decrease = 1;     
                        next_Tx_concat = 0;
                    end
                    else begin 
                        next_state = READ_STAT_ADDR_Tx;      
                        next_Tx_concat = 1;
                    end   
                end
            end
        end
        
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
                   next_state = IDLE;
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
                        next_state = IDLE;   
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
          IDLE: begin 
              r_bready = 0;  
              r_arvalid = 0; 
              r_awvalid = 0;  
              r_rready = 0; 
              r_wvalid = 0;
          end
          // transmit
          READ_STAT_ADDR_Tx: begin 
              r_bready = 0;  
              r_arvalid = 1; 
              r_awvalid = 0;  
              r_rready = 0; 
              r_wvalid = 0;
          end
          READ_STAT_DATA_Tx: begin 
              r_bready = 0;  
              r_arvalid = 0; 
              r_awvalid = 0;  
              r_rready = 1; 
              r_wvalid = 0;
          end
           WAIT_TRANSMIT:  begin                   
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
          
          // read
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
         
          
      endcase
   end

 
    always @(posedge clk) begin 
        if(reset) begin 
            state <= IDLE; 
            x_num_q <= 8'd0; 
            last_p_next_inc <= 16'd0;
            concat <= 0;
            w_mem_data_valid = 0;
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
            num_output <= next_num_output;
            Tx_concat <= next_Tx_concat;
        end  
    end
     
endmodule
