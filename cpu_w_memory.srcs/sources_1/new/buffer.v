`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/18/2025 07:45:59 PM
// Design Name: 
// Module Name: buffer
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


module buffer(
    input clk,
    output buf_clk1,
    output buf_clk2
    );
    
    wire buf_clk;
    
    BUFG bufg_inst(
    .I(clk),
    .O(buf_clk)
    );
    
    assign buf_clk1 = buf_clk;
    assign buf_clk2 = buf_clk;
    
endmodule
