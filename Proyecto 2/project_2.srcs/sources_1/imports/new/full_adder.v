`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/05/2025 05:03:15 PM
// Design Name: 
// Module Name: full_adder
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


module full_adder #(parameter N=8)
(
    input wire [N-1:0] A, B,
    input wire Cin,
    output wire [N-1:0] S,
    output wire Cout
);
    assign {Cout,S} = A + B + Cin;

endmodule