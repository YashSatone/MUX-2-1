`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: Yash Satone
// 
// Create Date: 31.01.2026 10:40:10
// Design Name: mux 2:1
// Module Name: rtl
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


module rtl(
    input a,
    input b,
    input sel,
    output y
    );
    
    assign y = (~sel&a)|(sel&b);
endmodule
