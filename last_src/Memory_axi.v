`timescale 1ns/1ns
`define PERIOD1 100
`define MEMORY_SIZE 256	//	size of memory is 2^8 words (reduced size)
`define WORD_SIZE 16	//	instead of 2^16 words to reduce memory
`define NUM_TEST 58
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
              input [`WORD_SIZE-1:0] w_mem_data, 
              input w_mem_data_valid, 
              output mem_ready,
              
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
              output [127:0] wdata,
              output [15:0] wstrb, 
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
              input [127:0] rdata,             
              input [1:0] rresp,
              input rlast, 
              input rvalid,
              
              output [15:0] p_x_num_q,
              output [2:0] p_state,
              output p_buffer_decrease,
              output p_append,
              output [63:0] p_mem_data,
              output [15:0] p_fill,
              output pp_w_mem_data_valid,
              output [1:0] p_four_word,
              output [1:0] p_rburst_num
              );	
	reg [`WORD_SIZE-1:0] memory [0:`MEMORY_SIZE-1];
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
	
	reg r_mem_ready;
	reg next_r_mem_ready;
	reg [`WORD_SIZE - 1:0] fill;
	reg [`WORD_SIZE - 1:0] next_fill;
	
	assign d_data_valid = r_d_data_valid;
	assign i_data_valid = r_i_data_valid;
	assign mem_ready = r_mem_ready;
    assign p_fill = fill;
    
	
    reg [2:0] state;
    reg [2:0] next_state;
       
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
    
    reg [1:0] wburst_num;
    reg [1:0] next_wburst_num;
    reg [1:0] rburst_num;
    reg [1:0] next_rburst_num;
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
    reg [127:0] r_wdata;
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

    reg append;
    reg next_append;
    reg [1:0] four_word;
    reg [1:0] next_four_word;
    reg [4*`WORD_SIZE-1:0] mem_data;
    reg [4*`WORD_SIZE-1:0] next_mem_data;
    reg [`WORD_SIZE-1:0] mem_addr;
    reg [`WORD_SIZE-1:0] next_mem_addr;
    reg i_read_cont; 
    reg next_i_read_cont;
    reg d_read_cont;
    reg next_d_read_cont;
    
    
    
    parameter IDLE = 3'd0;  

    parameter INPUT_ADDR = 3'd1;
    parameter INPUT_DATA = 3'd2;

    parameter OUTPUT_ADDR= 3'd3;
    parameter OUTPUT_DATA= 3'd4;
    parameter OUTPUT_RESP = 3'd5;
    
    
    parameter BASE_ADDR = 28'h0; 
    
    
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
    
    // todo: which_one_first?
    assign p_x_num_q = x_num_q;
    assign p_state = state;
    assign p_buffer_decrease = buffer_decrease;
    assign p_append = append;
    assign p_mem_data = mem_data;
    assign pp_w_mem_data_valid = w_mem_data_valid;
    assign p_four_word = four_word;
    assign p_rburst_num = rburst_num;
    
    always @(*) begin // next_state and buffer for next edge
        buffer_decrease = 0;
        next_state = state;
        next_i_read_cont = i_read_cont;
        next_d_read_cont = d_read_cont;
        next_i_outputData = i_outputData;
        next_d_outputData = d_outputData;
        next_r_d_data_valid = 0;
        next_r_i_data_valid = 0;
        next_wburst_num = wburst_num;
        next_rburst_num = rburst_num;
        
        
        case(state) 
        IDLE: begin // split from here
            if(x_num_q >=  8'd1) begin // write first
                next_state = OUTPUT_ADDR;   
            end
            else begin // then Read
                if (d_readM) begin 
                   next_d_read_cont = 1;
                   next_state = INPUT_ADDR; 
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
                    case(rburst_num) 
                        2'b00: begin 
                            next_rburst_num = rburst_num + 1;
                            if(i_read_cont) begin 
                                next_i_outputData[`WORD_SIZE - 1: 0] = rdata[`WORD_SIZE - 1: 0];
                            end
                            else if(d_read_cont) begin
                                next_d_outputData[`WORD_SIZE - 1: 0] = rdata[`WORD_SIZE - 1: 0];
                            end
                        end
                        2'b01: begin 
                            next_rburst_num = rburst_num + 1;
                            if(i_read_cont) begin 
                                next_i_outputData[2*`WORD_SIZE - 1: `WORD_SIZE] = rdata[`WORD_SIZE - 1: 0];
                            end
                            else if(d_read_cont) begin
                                next_d_outputData[2*`WORD_SIZE - 1: `WORD_SIZE] = rdata[`WORD_SIZE - 1: 0];
                            end
                        end
                        2'b10: begin
                            next_rburst_num = rburst_num + 1;
                            if(i_read_cont) begin 
                                next_i_outputData[3*`WORD_SIZE - 1: 2*`WORD_SIZE] = rdata[`WORD_SIZE - 1: 0];
                            end
                            else if(d_read_cont) begin
                                next_d_outputData[3*`WORD_SIZE - 1: 2*`WORD_SIZE] = rdata[`WORD_SIZE - 1: 0];
                            end
                        end
                        2'b11: begin 
                            if(i_read_cont) begin 
                                next_i_read_cont = 0;
                                next_r_i_data_valid = 1;
                                next_i_outputData[4*`WORD_SIZE - 1: 3*`WORD_SIZE]= rdata[`WORD_SIZE - 1] ;
                            end
                            else if (d_read_cont) begin
                                next_d_read_cont = 0;
                                next_r_d_data_valid = 1;
                                next_d_outputData[4*`WORD_SIZE - 1: 3*`WORD_SIZE] = rdata[`WORD_SIZE - 1];
                            end
                            next_state = IDLE;  
                            next_rburst_num = 2'b00;
                        end
                    endcase
                end
            end
        end
        OUTPUT_ADDR: begin 
            if(awready) begin
                next_state = OUTPUT_DATA;   
            end
        end
        OUTPUT_DATA: begin 
            if(wready) begin
                if(wburst_num == 2'b11) begin                    
                    next_wburst_num = 2'b00;
                    next_state = OUTPUT_RESP;        
                end     
                else begin 
                    next_wburst_num = wburst_num + 1;
                    next_state = OUTPUT_DATA;
                end   
            end     
        end
        OUTPUT_RESP: begin 
           if(bvalid) begin // ended well
              if(bresp == 2'b00 ) begin
                 next_state = IDLE;
                 buffer_decrease = 1;
              end       
           end     
        end
        endcase
        
        // buffer decrease edit
       next_r_mem_ready = r_mem_ready;
       next_mem_data = mem_data;
       if(w_mem_data_valid) begin 
          case(four_word) 
             2'b00: begin
                next_mem_data[`WORD_SIZE - 1: 0] = w_mem_data;
                next_four_word = 2'b01;
                next_append = 0;
                next_fill = fill;
             end
             2'b01: begin 
                next_mem_data[2*`WORD_SIZE - 1: `WORD_SIZE] = w_mem_data;
                next_four_word = 2'b10;
                next_append = 0;
                next_fill = fill;
             end
             2'b10: begin 
                next_mem_data[3*`WORD_SIZE - 1: 2*`WORD_SIZE] = w_mem_data;
                next_four_word = 2'b11;
                next_append = 0;
                next_fill = fill;
             end
             2'b11: begin 
                next_mem_data[4*`WORD_SIZE - 1: 3*`WORD_SIZE] = w_mem_data;
                next_four_word = 2'b00;
                next_append = 1;
                if (fill < 16'd53) begin 
                    next_fill = fill + 1;                  
                end
                else begin 
                    next_r_mem_ready = 1;
                    next_fill = 16'h0;
                end                
                next_mem_addr = 4*fill;
             end
          endcase
       end
       else if(d_writeM) begin // during write, add to buffer
           next_mem_data = in_d_data;
           next_append = 1;
           next_four_word = four_word;
           next_fill = fill;
       end     
       else begin 
           next_four_word = four_word;
           next_append = 0;
           next_fill = fill;
       end
       
       next_x_num_q = x_num_q + append - buffer_decrease;
       
       if(buffer_decrease && append) begin 
           for (i = 0; i < `NUM_TEST - 1; i = i + 1) begin 
                next_x_data_reg[i] = x_data_reg[i+1];
                next_x_addr_reg[i] = x_addr_reg[i+1];
           end
           next_x_data_reg[x_num_q - 1] = mem_data;      
           next_x_addr_reg[x_num_q - 1] = mem_addr;      
       end
       else if (buffer_decrease) begin 
           for (i = 0; i < `NUM_TEST - 1; i = i + 1) begin 
                next_x_data_reg[i] = x_data_reg[i+1];
                next_x_addr_reg[i] = x_addr_reg[i+1];
           end
       end
       else if(append) begin 
           for (i = 0; i < `NUM_TEST; i = i + 1) begin 
                next_x_data_reg[i] = x_data_reg[i];
                next_x_addr_reg[i] = x_addr_reg[i];
           end
           next_x_data_reg[x_num_q] = mem_data;  
           next_x_addr_reg[x_num_q] = mem_addr;  
       end
       else begin 
           for (i = 0; i < `NUM_TEST; i = i + 1) begin 
                next_x_data_reg[i] = x_data_reg[i];
                next_x_addr_reg[i] = x_addr_reg[i];
           end
       end
   end

   // output decode
   always @(*) begin 
      case(wburst_num)
          2'b00: r_wdata = {116'b0, x_data_reg[0][`WORD_SIZE - 1: 0]};
          2'b01: r_wdata = {116'b0, x_data_reg[0][2*`WORD_SIZE - 1: `WORD_SIZE]};
          2'b10: r_wdata = {116'b0, x_data_reg[0][3*`WORD_SIZE - 1: 2*`WORD_SIZE]};
          2'b11: r_wdata = {116'b0, x_data_reg[0][4*`WORD_SIZE - 1: 3*`WORD_SIZE]};
      endcase
      
      r_awaddr = BASE_ADDR + 2*x_addr_reg[0]; // in cpu, address granuality 1, while in memory 2;
      if(i_read_cont) begin
          r_araddr = BASE_ADDR + 2*i_address;  
      end 
      else if(d_read_cont) begin
          r_araddr = BASE_ADDR + 2*d_address;
      end  
      r_wstrb = 4'b1111;   
      r_awid = 2'h0; 
      r_awlen = 8'h3;
      r_awsize = 3'h01; // 2bytes (16bit data_width)
      r_awburst = 2'h01; // incrementing burst
      r_awlock = 0; //-> will not use
      r_awprot = 2'h0;//-> will not use
      r_awqos = 4'h0;
      r_awcache = 4'b1111;
      
      r_wstrb = 16'b11;
      
      r_arid =  2'b00;
      
      r_arlen = 8'h3;
      r_arsize = 3'h01;
      r_arburst = 2'h01;
      r_arlock = 0;
      r_arcache = 4'b1111;
      r_arprot = 2'h0;
      
      case(state)
      // read transactions
          IDLE: begin                   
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
              if (wburst_num == 2'b11) begin 
                 r_wlast = 1;
              end
              else begin 
                 r_wlast = 0; 
              end            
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
            append <= 0;
            fill <= 16'b0;
            wburst_num <= 2'b00;
            rburst_num <= 2'b00;
            r_mem_ready <= 0;
            four_word <= 2'b00; 
        end
        else begin 
            state <= next_state;
            x_num_q <= next_x_num_q;
            append <= next_append;
            mem_data <= next_mem_data;
            four_word <= next_four_word;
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
            wburst_num <= next_wburst_num;
            rburst_num <= next_rburst_num;
            r_mem_ready <= next_r_mem_ready;
            i_read_cont <= next_i_read_cont;
            d_read_cont <= next_d_read_cont;
            mem_addr <= next_mem_addr;
        end  
    end
endmodule


