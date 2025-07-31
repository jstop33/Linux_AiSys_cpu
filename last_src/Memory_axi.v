`timescale 1ns/1ns
`define PERIOD1 100
`define MEMORY_SIZE 256	//	size of memory is 2^8 words (reduced size)
`define WORD_SIZE 16	//	instead of 2^16 words to reduce memory
`define NUM_TEST 58
`define FILL_MAX 54
			//	requirements in the Active-HDL simulator 

module Memory_axi (input clk, 
              input reset_n, 
              input i_readM, 
              input i_writeM, 
              input [`WORD_SIZE-1:0] i_address, 
              input [4*`WORD_SIZE-1:0] in_i_data,
              output [4*`WORD_SIZE-1:0] out_i_data, 
              output i_data_valid,  
              input d_readM, 
              input d_writeM, 
              input [`WORD_SIZE-1:0] d_address, 
              input [4*`WORD_SIZE-1:0] in_d_data, 
              output [4*`WORD_SIZE-1:0] out_d_data, 
              output d_data_valid, 
              // DMA
              input [`WORD_SIZE-1:0] DMA_address,
              input [4*`WORD_SIZE-1:0] DMA_data,
              input DMA_data_valid,
                           
              output write_commit,
              
              // write address
              output [3:0] awid,
              output [27:0] awaddr,
              output [7:0] awlen,
              output [2:0] awsize,
              output [1:0] awburst,
              output awlock,
              output [3:0] awcache,
              output [2:0] awprot,
              output [3:0] awqos,
              output awvalid,
              input awready,
              // write 
              output [63:0] wdata,
              output [7:0] wstrb, 
              output wlast,
              output wvalid,
              input wready,
              
              // write response
              output bready,
              input [3:0] bid,
              input [1:0] bresp,
              input bvalid,
              
              // read address
              output [3:0] arid,
              output [27:0] araddr,
              output [7:0] arlen,
              output [2:0] arsize,
              output [1:0] arburst,
              output arlock,
              output  [3:0] arcache,
              output [2:0] arprot,
              output arvalid,
              
              // read
              output rready,
              input arready,
              input [3:0] rid,
              input [63:0] rdata,             
              input [1:0] rresp,
              input rlast, 
              input rvalid,
              
              output [3:0] p_state,
              output p_DMA_writing,
              output [3:0] p_flags,
              output [1:0] p_offset
              );	

	reg [4*`WORD_SIZE-1:0] i_outputData;
	reg [4*`WORD_SIZE-1:0] d_outputData;
	reg [4*`WORD_SIZE-1:0] next_i_outputData;
	reg [4*`WORD_SIZE-1:0] next_d_outputData;
	
	assign out_i_data =  i_outputData;
	assign out_d_data =  d_outputData;

	reg r_d_data_valid;
	reg r_i_data_valid;
	reg next_r_d_data_valid;
	reg next_r_i_data_valid;
	
	reg [`WORD_SIZE - 1:0] fill;
	reg [`WORD_SIZE - 1:0] next_fill;
	
	assign d_data_valid = r_d_data_valid;
	assign i_data_valid = r_i_data_valid;
	assign p_DMA_writing = (x_addr_reg[0] >= DMA_ADDR_OFFSET);
	
    
	
    reg [3:0] state;
    reg [3:0] next_state;
    
    reg [15:0] offset;
       
    reg cpu_rx_valid;
    reg [7:0] data_to_xmit; // treat it as output for core
    reg [7:0] next_data_to_xmit;
    reg buffer_decrease;
    
    reg [63:0] x_data_reg [`NUM_TEST-1:0];
    
    reg [63:0] next_x_data_reg [`NUM_TEST-1:0];
    
    reg [27:0] x_addr_reg [`NUM_TEST-1:0];
    
    reg [27:0] next_x_addr_reg [`NUM_TEST-1:0];
    
    reg [7:0] x_num_q;
    reg [7:0] next_x_num_q;
    wire [15:0] num_inst;
    wire output_valid;
    
    integer i;
    
              // write address
    reg [3:0] r_awid;
    reg [27:0] r_awaddr;
    reg [7:0] r_awlen;
    reg [2:0] r_awsize;
    reg [1:0] r_awburst;
    reg r_awlock;
    reg [3:0] r_awcache;
    reg [2:0] r_awprot;
    reg [3:0] r_awqos;
    reg r_awvalid;
              // write 
    reg [63:0] r_wdata;
    reg [15:0] r_wstrb;
    reg r_wlast;
    reg r_wvalid;

              
              // write response
    reg r_bready;
 
             
              // read address
    reg [3:0] r_arid;
    reg [27:0] r_araddr;
    reg [7:0] r_arlen;
    reg [2:0] r_arsize;
    reg [1:0] r_arburst;
    reg r_arlock;
    reg [3:0] r_arcache;
    reg [2:0] r_arprot;
    reg r_arvalid;             
              // read
    reg r_rready;


    reg i_read_cont; 
    reg next_i_read_cont;
    reg d_read_cont;
    reg next_d_read_cont;
    
    reg [3:0] flags;
    reg [3:0] next_flags; // flag per wordline
    
    
    
    parameter IDLE = 4'd0;  

    parameter INPUT_ADDR = 4'd1;
    parameter INPUT_DATA = 4'd2;
    parameter INPUT_VALID = 4'd3;

    parameter OUTPUT_ADDR= 4'd4;
    parameter OUTPUT_DATA= 4'd5;
    parameter OUTPUT_RESP = 4'd6;
    
    parameter FLAG_READ = 4'd7;
    parameter FLAG_WRITE = 4'd8;
    parameter DMA_FLAG_WRITE = 4'd9;
    
    
    parameter BASE_ADDR = 28'h0; 
    
    parameter DMA_ADDR_OFFSET = 16'h100; 
    parameter DMA_STAT_OFFSET = 16'h120; 
    
    
             // write address
    assign awid = r_awid;
    assign awaddr = r_awaddr;
    assign awlen = r_awlen;
    assign awsize = r_awsize;
    assign awburst =  r_awburst;
    assign awlock =  r_awlock;
    assign awcache = r_awcache;
    assign awprot =  r_awprot;
    assign awqos =  r_awqos;
    assign awvalid = r_awvalid;
              // write 
    assign wdata =  r_wdata;
    assign wstrb =  r_wstrb;
    assign wlast =  r_wlast;
    assign wvalid = r_wvalid;

              
              // write response
    assign bready =  r_bready;
              
              // read address
    assign arid = r_arid;
    assign araddr = r_araddr;
    assign arlen = r_arlen;
    assign arsize = r_arsize;
    assign arburst = r_arburst;
    assign arlock = r_arlock;
    assign arcache = r_arcache;
    assign arprot = r_arprot;
    assign arvalid = r_arvalid;             
              // read
    assign rready = r_rready;
    // write commit
    assign write_commit = buffer_decrease;

    assign p_state = state;
    assign p_flags = flags;
    assign p_offset = offset;
    
    always @(*) begin // next_state and buffer for next edge
        buffer_decrease = 0;
        next_state = state;
        next_i_read_cont = i_read_cont;
        next_d_read_cont = d_read_cont;
        next_i_outputData = i_outputData;
        next_d_outputData = d_outputData;
        next_r_d_data_valid = 0;
        next_r_i_data_valid = 0;
        next_flags = flags;
                
        case(state) 
        IDLE: begin // split from here
            if(x_num_q >=  8'd1) begin // write first
                if(x_addr_reg[0] >= DMA_STAT_OFFSET) begin 
                    next_state = FLAG_WRITE;
                end
                else begin
                    next_state = OUTPUT_ADDR;   
                end
            end
            else begin // then Read
                if (d_readM) begin 
                   if(d_address >= DMA_STAT_OFFSET) begin
                       next_state = FLAG_READ; 
                   end
                   else begin
                       next_d_read_cont = 1;
                       next_state = INPUT_ADDR; 
                   end
                end
                else if(i_readM) begin 
                   next_i_read_cont = 1;
                   next_state = INPUT_ADDR;
                end              
            end
        end
        INPUT_ADDR: begin 
            if(arready) begin
                next_state = INPUT_DATA;
            end
        end
        INPUT_DATA: begin 
            if(rvalid) begin 
                if(rresp == 2'b00) begin
                    if(i_read_cont) begin 
                       next_i_read_cont = 0;
                       next_r_i_data_valid = 1;
                       next_i_outputData= rdata;
                    end
                    else if (d_read_cont) begin
                       next_d_read_cont = 0;
                       next_r_d_data_valid = 1;
                       next_d_outputData = rdata;
                    end
                    next_state = INPUT_VALID;  
                end
            end
        end
        INPUT_VALID: begin 
            next_state = IDLE;
        end
        OUTPUT_ADDR: begin 
            if(awready) begin
               next_state = OUTPUT_DATA;   
            end
        end
        OUTPUT_DATA: begin 
            if(wready) begin 
               next_state = OUTPUT_RESP;  
            end     
        end
        OUTPUT_RESP: begin 
           if(bvalid) begin // ended well
              if(bresp == 2'b00 ) begin
                 if(x_addr_reg[0] >= DMA_ADDR_OFFSET) begin
                    next_state = DMA_FLAG_WRITE;
                 end
                 else begin 
                    next_state = IDLE;
                    buffer_decrease = 1;
                 end
              end       
           end     
        end
        FLAG_READ: begin      
            offset = (d_address - DMA_STAT_OFFSET);
            next_r_d_data_valid = 1;
            case(offset[3:2])
                2'b00: next_d_outputData = {15'b0, flags[0], 15'b0, flags[0], 15'b0, flags[0],15'b0, flags[0]};
                2'b01: next_d_outputData = {15'b0, flags[1], 15'b0, flags[1], 15'b0, flags[1],15'b0, flags[1]};
                2'b10: next_d_outputData = {15'b0, flags[2], 15'b0, flags[2], 15'b0, flags[2],15'b0, flags[2]};
                2'b11: next_d_outputData = {15'b0, flags[3], 15'b0, flags[3], 15'b0, flags[3],15'b0, flags[3]};            
            endcase
            next_state = IDLE;
        end
        FLAG_WRITE: begin 
            offset = (d_address - DMA_STAT_OFFSET);
            case(offset[3:2])
                2'b00: next_flags[0] = in_d_data[0];
                2'b01: next_flags[1] = in_d_data[1];
                2'b10: next_flags[2] = in_d_data[2];
                2'b11: next_flags[3] = in_d_data[3];        
            endcase
            next_state = IDLE;
        end
        DMA_FLAG_WRITE: begin 
            offset = (x_addr_reg[0] - DMA_ADDR_OFFSET);
            case(offset[3:2])
                2'b00: next_flags[0] = 1;
                2'b01: next_flags[1] = 1;
                2'b10: next_flags[2] = 1;
                2'b11: next_flags[3] = 1;        
            endcase
            next_state = IDLE;    
            buffer_decrease = 1;
        end
        endcase
        
        // buffer decrease edit
       next_x_num_q = x_num_q + DMA_data_valid + d_writeM - buffer_decrease;
       if(buffer_decrease) begin 
          for (i = 0; i < `NUM_TEST - 1; i = i + 1) begin 
                next_x_data_reg[i] = x_data_reg[i+1];
                next_x_addr_reg[i] = x_addr_reg[i+1];         
          end
       end
       else begin 
          for (i = 0; i < `NUM_TEST; i = i + 1) begin 
                next_x_data_reg[i] = x_data_reg[i];
                next_x_addr_reg[i] = x_addr_reg[i];
          end
       end

       if(DMA_data_valid && d_writeM) begin
          next_x_data_reg[x_num_q - buffer_decrease] = DMA_data;      
          next_x_addr_reg[x_num_q - buffer_decrease] = DMA_address;    
          next_x_data_reg[x_num_q - buffer_decrease + 1] = in_d_data;      
          next_x_addr_reg[x_num_q - buffer_decrease + 1] = d_address;         
       end
       else if(DMA_data_valid) begin
          next_x_data_reg[x_num_q - buffer_decrease] = DMA_data;      
          next_x_addr_reg[x_num_q - buffer_decrease] = DMA_address;   
       end
       else if(d_writeM) begin 
          next_x_data_reg[x_num_q - buffer_decrease] = in_d_data;      
          next_x_addr_reg[x_num_q - buffer_decrease] = d_address;   
       end
       
   end

   // output decode
   always @(*) begin 
      r_wstrb = 8'b11111111;
      r_wdata = x_data_reg[0];
      r_awaddr = BASE_ADDR + 2*x_addr_reg[0]; // in cpu, address granuality 1, while in memory 2;
      if(i_read_cont) begin
          r_araddr = BASE_ADDR + 2*i_address;  
      end 
      else if(d_read_cont) begin
          r_araddr = BASE_ADDR + 2*d_address;
      end  

      r_awid = 4'b0000; 
      r_awlen = 8'h0;
      r_awsize = 3'h03; // 16bytes (128bit data_width)
      r_awburst = 2'h01; // incrementing burst
      r_awlock = 0; //-> will not use
      r_awprot = 2'h0;//-> will not use
      r_awqos = 4'h0;
      r_awcache = 4'b1111;
      

      
      r_arid =  4'b0000;
      
      r_arlen = 8'h0;
      r_arsize = 3'h03;
      r_arburst = 2'h01;
      r_arlock = 0;
      r_arcache = 4'b1111;
      r_arprot = 2'h0;
      
      case(state)
      // read transactions
          IDLE, FLAG_READ, FLAG_WRITE, DMA_FLAG_WRITE: begin                   
              r_bready = 0;
              r_arvalid = 0;  
              r_awvalid = 0;    
              r_rready = 0;   
              r_wvalid = 0;  
              r_wlast = 0;              
          end
          INPUT_ADDR: begin 
              r_bready = 0;  
              r_arvalid = 1; 
              r_awvalid = 0;  
              r_rready = 0; 
              r_wvalid = 0;
              r_wlast = 0; 

          end
          INPUT_DATA: begin 
              r_bready = 0;  
              r_arvalid = 0; 
              r_awvalid = 0;  
              r_rready = 1; 
              r_wvalid = 0;    
              r_wlast = 0;    
          end
          INPUT_VALID: begin 
              r_bready = 0;  
              r_arvalid = 0; 
              r_awvalid = 0;  
              r_rready = 0; 
              r_wvalid = 0;    
              r_wlast = 0;   
          end
          // write transactions
          OUTPUT_ADDR: begin 
              r_bready = 0;
              r_arvalid = 0;  
              r_awvalid = 1;    
              r_rready = 0;   
              r_wvalid = 0;
              r_wlast = 0; 
          end        
          OUTPUT_DATA: begin       
              r_bready = 0;  
              r_arvalid = 0; 
              r_awvalid = 0;         
              r_rready = 0; 
              r_wvalid = 1;  
              r_wlast = 1;      
          end
          OUTPUT_RESP: begin 
             r_bready = 1;
             r_arvalid = 0;
             r_awvalid = 0;
             r_rready = 0;
             r_wvalid = 0;
             r_wlast = 0;
          end
      endcase
   end

    always @(*) begin // cpu_output decode
            
    end
    always @(posedge clk) begin 
        if(!reset_n) begin 
            state <= IDLE; 
            x_num_q <= 8'd0; 
            fill <= 16'b0;
            flags <= 4'b0;
        end
        else begin 
            state <= next_state;
            x_num_q <= next_x_num_q;
            for (i = 0; i < `NUM_TEST; i = i + 1) begin 
                x_data_reg[i] <= next_x_data_reg[i];
            end
            for (i = 0; i < `NUM_TEST; i = i + 1) begin 
                x_addr_reg[i] <= next_x_addr_reg[i];
            end
            i_outputData <= next_i_outputData;
            d_outputData <= next_d_outputData;
            r_i_data_valid <= next_r_i_data_valid;
            r_d_data_valid <= next_r_d_data_valid;
            fill <= next_fill;
            i_read_cont <= next_i_read_cont;
            d_read_cont <= next_d_read_cont;
            flags <= next_flags;
        end  
    end
endmodule


