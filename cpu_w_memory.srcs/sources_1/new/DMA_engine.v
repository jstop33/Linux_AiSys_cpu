`timescale 1ns / 1ps
`define WORD_SIZE 16
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/25/2025 04:24:27 PM
// Design Name: 
// Module Name: DMA_engine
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


module DMA_engine(
    input clk, 
    input reset_n,
    
    input [`WORD_SIZE-1:0] host_data, 
    input host_data_valid,
    input write_commit,
    
    output [`WORD_SIZE-1:0] DMA_address, 
    output [4*`WORD_SIZE-1:0] DMA_data, 
    output DMA_data_valid,
    output mem_ready,
    
    output [`WORD_SIZE-1:0] p_mem_boot_cnt,
    output [`WORD_SIZE-1:0] p_length,
    output p_boot,
    output p_length_valid
    );
    
    reg [1:0] four_word;
    reg [1:0] next_four_word;
    reg length_valid;
    reg next_length_valid;
    
    reg boot;
    reg next_boot;
    reg [`WORD_SIZE-1:0] mem_boot_cnt;
    reg [`WORD_SIZE-1:0] next_mem_boot_cnt;
    
    // DMA output parameters
    reg [4*`WORD_SIZE-1:0] next_r_DMA_data;
    reg [4*`WORD_SIZE-1:0] r_DMA_data;
    reg [`WORD_SIZE-1:0] next_r_DMA_address;
    reg [`WORD_SIZE-1:0] r_DMA_address;
    reg r_DMA_data_valid;
    reg next_r_DMA_data_valid;
    
    reg [`WORD_SIZE-1:0] fill;
    reg [`WORD_SIZE-1:0] next_fill;

    reg [`WORD_SIZE-1:0] length;
    reg [`WORD_SIZE-1:0] next_length;

    
    reg r_mem_ready;
    reg next_r_mem_ready;
    
    parameter DMA_ADDR_OFFSET = 16'h100; 
    
    assign DMA_data = r_DMA_data;
    assign DMA_data_valid = r_DMA_data_valid;
    assign DMA_address = r_DMA_address;
    assign mem_ready = r_mem_ready;
    
    assign p_mem_boot_cnt = mem_boot_cnt;
    assign p_boot = boot;
    assign p_length = length;
    assign p_length_valid = length_valid;
    
    always @(*) begin 
        next_length_valid = length_valid;
        next_length = length;
        next_r_DMA_data_valid = 0;
        next_boot = boot;
        next_fill = fill;
        next_four_word = four_word;
        next_r_DMA_data = r_DMA_data;
        if(host_data_valid) begin 
          if(!length_valid) begin 
             next_length_valid= 1;
             next_length = host_data;
          end 
          else begin
              case(four_word) 
                  2'b00: begin
                     next_r_DMA_data = {`WORD_SIZE'b0,`WORD_SIZE'b0,`WORD_SIZE'b0, host_data};                    
                  end
                  2'b01: begin 
                     next_r_DMA_data = {`WORD_SIZE'b0,`WORD_SIZE'b0, host_data, r_DMA_data[`WORD_SIZE - 1: 0]};             
                  end
                  2'b10: begin 
                     next_r_DMA_data = {`WORD_SIZE'b0, host_data, r_DMA_data[2*`WORD_SIZE - 1: 0]}; 
                  end
                  2'b11: begin 
                     next_r_DMA_data = {host_data, r_DMA_data[3*`WORD_SIZE - 1: 0]}; 
                  end
              endcase
              if(4*fill + four_word < length - 1) begin 
                 if(four_word == 2'b11) begin 
                    next_four_word = 2'b00;                   
                    next_r_DMA_data_valid = 1;
                    if(boot) begin 
                       next_r_DMA_address = 4*fill;
                    end
                    else begin 
                       next_r_DMA_address = DMA_ADDR_OFFSET + 4*fill;
                    end
                    next_fill = fill + 1;
                 end
                 else begin                    
                    next_four_word = four_word + 1;
                    next_fill = fill;
                 end                 
              end
              else begin 
                 next_length_valid = 0;
                 next_four_word = 2'b00;    
                 next_fill = 16'b0;
                 next_r_DMA_data_valid = 1;
                 if(boot) begin 
                    next_r_DMA_address = 4*fill;
                    next_boot = 0;
                 end
                 else begin 
                    next_r_DMA_address = DMA_ADDR_OFFSET + 4*fill;
                    next_boot = 1;
                 end
              end  
          end
       end    
    end    
    always @(*) begin
        next_r_mem_ready = r_mem_ready;
        next_mem_boot_cnt = mem_boot_cnt;
        if(!r_mem_ready) begin             
           if(write_commit) begin
              if(length[1:0] == 2'b00) begin
                  if(mem_boot_cnt < (length >> 2) - 1) begin 
                     next_r_mem_ready = 0;
                     next_mem_boot_cnt = mem_boot_cnt + 1;
                  end
                  else begin 
                     next_r_mem_ready = 1;
                     next_mem_boot_cnt = 16'b0;
                  end 
              end     
              else begin 
                 if(mem_boot_cnt < (length >> 2)) begin 
                     next_r_mem_ready = 0;
                     next_mem_boot_cnt = mem_boot_cnt + 1;
                  end
                  else begin 
                     next_r_mem_ready = 1;
                     next_mem_boot_cnt = 16'b0;
                  end   
              end
           end
        end
    end

    always @(posedge clk) begin 
       if(!reset_n) begin 
          r_mem_ready <= 0;
          mem_boot_cnt <= 16'b0; 
          length <= 16'b0;
          length_valid <= 0;
          boot <= 1;
          fill <= 16'b0;
          four_word <= 2'b00;
          r_DMA_data_valid <= 0;
       end
       else begin 
          r_mem_ready <= next_r_mem_ready;
          mem_boot_cnt <= next_mem_boot_cnt; 
          length <= next_length;
          length_valid <= next_length_valid;
          boot <= next_boot;
          fill <= next_fill;
          four_word <= next_four_word;
          r_DMA_data <= next_r_DMA_data;
          r_DMA_address <= next_r_DMA_address;
          r_DMA_data_valid <= next_r_DMA_data_valid;
       end
    end    
endmodule
