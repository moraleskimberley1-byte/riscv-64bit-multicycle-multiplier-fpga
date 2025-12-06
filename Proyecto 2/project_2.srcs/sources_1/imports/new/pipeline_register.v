`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/17/2025 05:51:57 PM
// Design Name: 
// Module Name: pipeline_register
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


module pipeline_register #(
    parameter WIDTH = 64  // Total width of all concatenated inputs
)(
    input wire clk,
    input wire rstn,
    input wire enable,             // For stalling
    input wire flush,              // For control hazard flushing
    input wire [WIDTH-1:0] din,    // Concatenated input bus
    output [WIDTH-1:0] dout    // Concatenated output bus
);
    reg [WIDTH-1:0] dout_t = {WIDTH{1'b0}}; // Temporary register for output

    always @(posedge clk or negedge rstn) begin
        if (!rstn)
            dout_t <= {WIDTH{1'b0}};
        else if (flush)
            dout_t <= {WIDTH{1'b0}};
        else if (enable)
            dout_t <= din;
    end

    assign dout = dout_t;

endmodule
