`timescale 1ns / 1ps
`define WORD_SIZE 16  
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/05/24 15:00:20
// Design Name: 
// Module Name: cache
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
// C = 16 words B = 4 words C/B = 4 idx = 2bit, bo = 2bit, G = 1, t = 12

module cache(
    input [15:0] f_cpu_address,
    input f_cpu_Read,
    input f_cpu_Write,
    input clk,
    input reset_n,
   
    output [`WORD_SIZE - 1:0] t_mem_address,
    output t_mem_Read,
    output t_mem_Write,
    
    input [`WORD_SIZE - 1:0] f_cpu_data,
    output [`WORD_SIZE - 1:0] t_cpu_data,
    output t_cpu_data_valid,
    input [4*`WORD_SIZE - 1:0] f_mem_data,
    output [4*`WORD_SIZE - 1:0] t_mem_data,
    input mem_data_valid,
    
    output [12:0] data_addra,
    output data_clka,
    output [63:0] data_dina,
    input [63:0] data_douta,
    output data_ena,
    output data_wea,
    
    output [12:0] tag_addra,
    output tag_clka,
    output [11:0] tag_dina,
    input [11:0] tag_douta,
    output tag_ena,
    output tag_wea,
    
    output [63:0] p_data_douta_buf,
    output [11:0] p_tag_douta_buf,
    
    output [1:0] p_bo,
    output [15:0] p_address
    );
    reg [15:0] addr_store [0:5];
    reg [15:0] data_store [0:5];
    
    reg [11:0] tag_bank;
    reg valid [0:3];
    reg dirty [0:3];
    //reg [4*`WORD_SIZE-1:0] data_bank [0:3];
    reg [4*`WORD_SIZE-1:0] data_bank;
    wire [1:0] idx;
    wire [11:0] tag;
    wire [1:0] bo;
    reg hit;
    
    reg r_t_mem_Read;
    reg r_t_mem_Write;
    reg [`WORD_SIZE - 1:0] r_cpu_data;
    reg [4*`WORD_SIZE - 1:0] r_mem_data;
    reg [4*`WORD_SIZE - 1:0] next_r_mem_data;
    reg next_t_mem_Write;
    reg next_t_mem_Read;
    reg next_dirty;
    //reg [4*`WORD_SIZE - 1:0] next_data_bank;
    reg [11:0] next_tag;
    reg [`WORD_SIZE - 1:0] r_t_mem_address;
    reg [`WORD_SIZE - 1:0] next_r_t_mem_address;
    reg next_valid;
    
    reg [2:0] num_q;
    reg [2:0] next_num_q;
    reg [`WORD_SIZE - 1:0] address;
    reg [`WORD_SIZE - 1:0] data;
    reg [`WORD_SIZE - 1:0]  next_data_store [0:5];
    reg [`WORD_SIZE - 1:0]  next_addr_store [0:5];
    
    reg [63:0] data_douta_buf;
    reg [11:0] tag_douta_buf;
    
    
    reg [2:0] next_ls; // 0 -> load, 1 -> store, 2 -> idle , 3-> bypass_lw 4-> bypass_sw  
    reg [2:0] ls; // 0 -> load, 1 -> store, 2 -> idle , 3-> bypass_lw 4-> bypass_sw
    //reg writeReady;
    
    reg r_t_cpu_data_valid;
    
    reg r_data_wea;
    reg  r_data_ena;
    
    reg r_tag_wea;
    reg r_tag_ena;
    

    parameter IDLE = 3'b00;
    parameter LOAD = 3'b001;
    parameter STORE = 3'b010;
    
    parameter BYPASS_LW = 3'b011;
    parameter BYPASS_SW = 3'b100;
    
    parameter DMA_ADDR_OFFSET = 16'h100; 
    parameter DMA_STAT_OFFSET = 16'h120; 
    reg [`WORD_SIZE - 1:0] stay_address;
    reg [`WORD_SIZE - 1:0] next_stay_address;
    
    
    assign tag = address [15:4];
    assign idx = address [3:2];
    assign bo = address [1:0];
    assign t_cpu_data = r_cpu_data; 
    assign t_mem_data = r_mem_data;
    assign t_mem_address = r_t_mem_address;
    assign t_mem_Read = r_t_mem_Read;
    assign t_mem_Write = r_t_mem_Write;
    assign t_cpu_data_valid = r_t_cpu_data_valid;
    
    assign data_addra = {11'b0, idx};
    assign data_clka = clk;
    assign data_dina = data_bank;
    assign data_wea = r_data_wea;
    assign data_ena = r_data_ena;
    
    assign tag_addra = {11'b0, idx};
    assign tag_clka = clk;
    assign tag_dina = tag_bank;
    assign tag_wea = r_tag_wea;
    assign tag_ena = r_tag_ena;
     
    assign p_data_douta_buf = data_douta_buf;
    assign p_tag_douta_buf = tag_douta_buf;
    
    assign p_bo = bo;
    assign p_address = address;

    // maybe change hit to initial hit only
    
    always @(*) begin 
        data_douta_buf = data_douta;
        tag_douta_buf = tag_douta;
    end
    always @(*) begin 
            if (ls == LOAD || ls == STORE ) begin 
                hit = (tag_douta_buf == tag) && valid[idx];
            end
            else if (ls == BYPASS_SW) begin 
                hit = t_mem_Write;
            end
            else if (ls == BYPASS_LW) begin 
                hit = mem_data_valid;
            end
            else begin 
                hit = 0;
            end
            if(ls == BYPASS_LW) begin 
                case (bo)
                    2'b00: r_cpu_data = f_mem_data[`WORD_SIZE-1:0];
                    2'b01: r_cpu_data = f_mem_data[2*`WORD_SIZE-1:`WORD_SIZE];
                    2'b10: r_cpu_data = f_mem_data[3*`WORD_SIZE-1:2*`WORD_SIZE];     
                    2'b11: r_cpu_data = f_mem_data[4*`WORD_SIZE-1:3*`WORD_SIZE];                 
                endcase
            end
            else begin 
                case (bo)
                    2'b00: r_cpu_data = data_douta_buf[`WORD_SIZE-1:0];
                    2'b01: r_cpu_data = data_douta_buf[2*`WORD_SIZE-1:`WORD_SIZE];
                    2'b10: r_cpu_data = data_douta_buf[3*`WORD_SIZE-1:2*`WORD_SIZE];     
                    2'b11: r_cpu_data = data_douta_buf[4*`WORD_SIZE-1:3*`WORD_SIZE];                 
                endcase
            end           
    end 

    always @(*) begin // bram output decode
       // read think about it      
       r_tag_ena = 1;
       r_data_ena = 1;
       
       
       r_data_wea = 0;                               
       r_tag_wea = 0;
       
       if(t_mem_Read) begin  // write data that was read from cpu
          if(mem_data_valid) begin
             if (ls != BYPASS_LW) begin
                 r_data_wea = 1;                               
                 r_tag_wea = 1;
                 data_bank = f_mem_data;
             end
          end
       end    
       
       tag_bank = address[15:4];
      
       if(hit && ls == STORE) begin
          r_data_wea = 1;
          case(bo)                  
              2'b00: data_bank = {data_douta_buf[4*`WORD_SIZE-1:`WORD_SIZE], data};    
              2'b01: data_bank = {data_douta_buf[4*`WORD_SIZE-1:2*`WORD_SIZE], data, data_douta_buf[`WORD_SIZE-1:0]};
              2'b10: data_bank = {data_douta_buf[4*`WORD_SIZE-1:3*`WORD_SIZE], data, data_douta_buf[2*`WORD_SIZE-1:0]};
              2'b11: data_bank =  {data, data_douta_buf[3*`WORD_SIZE-1:0]};
           endcase         
       end           
    end
    always @(*) begin 
        case(ls)
            IDLE: begin 
                if(num_q == 3'd0) begin 
                    address = f_cpu_address;
                end
                else begin 
                    data = data_store[0];
                    address = addr_store[0];
                end
            end
            LOAD, BYPASS_LW: begin 
                address = stay_address;
            end
            STORE, BYPASS_SW: begin 
                data = data_store[0];
                address = stay_address;
            end        
        endcase
    end
    always @(*) begin 
    
        next_ls = ls;
        next_stay_address = stay_address;
        if (ls == IDLE) begin 
            next_ls = IDLE;
            if(num_q == 3'd0) begin 
                if(f_cpu_Read) begin 
                    next_stay_address = f_cpu_address; 
                    if(f_cpu_address >= DMA_ADDR_OFFSET || f_cpu_address >= DMA_STAT_OFFSET ) begin 
                        next_ls = BYPASS_LW;
                    end
                    else begin 
                        next_ls = LOAD;
                    end                  
                end 
            end
            else begin 
                next_stay_address = addr_store[0];         
                if(addr_store[0] >= DMA_ADDR_OFFSET || addr_store[0] >= DMA_STAT_OFFSET) begin 
                    next_ls = BYPASS_SW;
                end
                else begin 
                    next_ls = STORE;
                end               
            end     
        end   
        
        if(ls == STORE) begin 
        
        end
        else if (ls == LOAD) begin 
        
        end
        
        next_dirty = dirty[idx];
        next_t_mem_Write = 0;
        next_t_mem_Read = 0;
        next_valid = valid[idx];
        next_r_t_mem_address = {address[15:2],2'b00};
        
        next_data_store[0] = data_store[0];
        next_data_store[1] = data_store[1];
        next_data_store[2] = data_store[2];
        next_data_store[3] = data_store[3];
        next_data_store[4] = data_store[4];
        next_data_store[5] = data_store[5];
            
        next_addr_store[0] = addr_store[0];
        next_addr_store[1] = addr_store[1];
        next_addr_store[2] = addr_store[2];
        next_addr_store[3] = addr_store[3];
        next_addr_store[4] = addr_store[4];
        next_addr_store[5] = addr_store[5];
        if (hit) begin          
            if(ls == STORE) begin 
                next_dirty = 1;                
                if(num_q != 3'd0) begin 
                    next_data_store[0] = data_store[1];
                    next_data_store[1] = data_store[2];
                    next_data_store[2] = data_store[3];
                    next_data_store[3] = data_store[4];
                    next_data_store[4] = data_store[5];
                
                    next_addr_store[0] = addr_store[1];
                    next_addr_store[1] = addr_store[2];
                    next_addr_store[2] = addr_store[3];
                    next_addr_store[3] = addr_store[4];
                    next_addr_store[4] = addr_store[5];
                end                
            end
            else if (ls == BYPASS_SW) begin 
                if(num_q != 3'd0) begin 
                    next_data_store[0] = data_store[1];
                    next_data_store[1] = data_store[2];
                    next_data_store[2] = data_store[3];
                    next_data_store[3] = data_store[4];
                    next_data_store[4] = data_store[5];
                
                    next_addr_store[0] = addr_store[1];
                    next_addr_store[1] = addr_store[2];
                    next_addr_store[2] = addr_store[3];
                    next_addr_store[3] = addr_store[4];
                    next_addr_store[4] = addr_store[5];
                end
            end
            next_ls = IDLE; 
        end
       // -> do bypass here
        else if (!hit && (ls != IDLE)) begin 
            
            if(ls == BYPASS_SW) begin 
                next_t_mem_Write = 1;
                next_t_mem_Read = 0;   
            end
            else if(ls == BYPASS_LW) begin 
                next_t_mem_Write = 0;
                next_t_mem_Read = 1;   
            end
            else if (dirty[idx]) begin 
                next_r_t_mem_address = {tag_douta_buf,idx,2'b00};
                next_r_mem_data = data_douta_buf;
                next_t_mem_Write = 1;
                next_dirty = 0; 
                next_t_mem_Read = 0;               
            end
            else begin 
                next_t_mem_Write = 0;
                next_t_mem_Read = 1;                
            end 
        end
        
        // f_cpu_write 
        if(f_cpu_Write && (hit && (ls == STORE || ls == BYPASS_SW) &&(num_q != 3'd0))) begin 
            next_data_store[num_q - 1] = f_cpu_data;
            next_addr_store[num_q - 1] = f_cpu_address;
            next_num_q = num_q;                  
        end
        else if (f_cpu_Write) begin 
            next_data_store[num_q] = f_cpu_data;
            next_addr_store[num_q] = f_cpu_address;  
            next_num_q = num_q + 1;   
        end
        else if (hit && (ls == STORE || ls == BYPASS_SW ) &&(num_q != 3'd0)) begin 
            next_num_q = num_q - 1;
        end 
        else begin 
            next_num_q = num_q;
        end 
        
        if(t_mem_Write && ls == BYPASS_SW) begin 
            next_t_mem_Write = 0;
            next_t_mem_Read = 0;
        end
        // read 
        if (t_mem_Read) begin 
            if(mem_data_valid) begin 
                if (ls == BYPASS_LW) begin 
                    next_t_mem_Write = 0;
                    next_t_mem_Read = 0;
                    next_ls = IDLE;      
                end
                else begin
                    next_dirty = 0;
                    next_valid = 1;
                    next_t_mem_Write = 0;
                    next_t_mem_Read = 0;
                    //if(ls == LOAD) begin 
                      //  next_block = 0;     
                       // next_ls = IDLE;              
                    //end
                end
            end
        end
    end
   
    always @(*) begin // and do this for bypass READ
        if(ls == LOAD || ls == BYPASS_LW) begin 
            r_t_cpu_data_valid = hit;  
        end
        else begin 
            r_t_cpu_data_valid = 0;
        end
        
    end
    always @(posedge clk) begin 
        if(!reset_n) begin 
            valid[2'b00] <= 0;
            valid[2'b01] <= 0;
            valid[2'b10] <= 0;
            valid[2'b11] <= 0;  
                   
            dirty[2'b00] <= 0;
            dirty[2'b01] <= 0;
            dirty[2'b10] <= 0;
            dirty[2'b11] <= 0; 
            num_q <= 3'd0; 
            r_t_mem_Read <=  0;
            r_t_mem_Write <= 0;
            ls <= IDLE;
        end
        else begin 
                r_t_mem_Write <= next_t_mem_Write;
                r_t_mem_Read <= next_t_mem_Read;
                dirty[idx] <= next_dirty; // 
                r_mem_data <= next_r_mem_data;
                valid[idx] <= next_valid; 
                num_q <= next_num_q;
                r_t_mem_address <= next_r_t_mem_address;
                data_store[5] <= next_data_store[5];
                data_store[4] <= next_data_store[4];
                data_store[3] <= next_data_store[3];
                data_store[2] <= next_data_store[2];
                data_store[1] <= next_data_store[1];
                data_store[0] <= next_data_store[0];
                                       
                addr_store[5] <= next_addr_store[5];
                addr_store[4] <= next_addr_store[4];
                addr_store[3] <= next_addr_store[3];
                addr_store[2] <= next_addr_store[2];
                addr_store[1] <= next_addr_store[1];
                addr_store[0] <= next_addr_store[0];
                ls <= next_ls;
                stay_address <= next_stay_address;
        end
    end
endmodule
