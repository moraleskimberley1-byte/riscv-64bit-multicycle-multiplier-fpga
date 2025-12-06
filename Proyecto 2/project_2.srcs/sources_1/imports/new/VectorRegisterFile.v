`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/13/2025 06:59:00 AM
// Design Name: 
// Module Name: VectorRegisterFile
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

module VectorRegisterFile #(
    parameter VLEN = 256  // Number of bits per vector register
)(
    input clk,
    input we,
    input [4:0] vs1, vs2, vd,
    input [VLEN-1:0] write_data,
    output [VLEN-1:0] read_data1, read_data2
);
    reg [VLEN-1:0] v[31:0];  // 32 vector registers

    assign read_data1 = v[vs1];
    assign read_data2 = v[vs2];

    always @(negedge clk) begin
        if (we)
            v[vd] <= write_data;
    end
endmodule
