`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/09/2025 07:19:39 AM
// Design Name: 
// Module Name: aluv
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

module aluv #(
parameter VLEN=256
)(
    input wire [VLEN-1:0] vs1,
    input wire [VLEN-1:0] vs2,
    input wire [63:0] scalar,
    input wire [2:0] sew,
    input wire [1:0] op,
    input wire b_sel, // use scalar (1) or vs2 (0)
    output wire [VLEN-1:0] out,
    input wire use_rs2_aluv
);
`include "constants.vh"

    wire [VLEN-1:0] adder_out;
    wire [VLEN-1:0] mult_out;
    reg  [VLEN-1:0] alu_out;
    
    assign out = alu_out;
    
    always @(*) begin
        case (op)
        VADD_OP:
            alu_out = adder_out;
        VMULT_OP:
            alu_out = mult_out;
        default:
            alu_out = {VLEN{1'bx}};
        endcase
    end
    
    vmult #(VLEN) mult (
        .vs1(use_rs2_aluv ? vs2 : vs1),
        .vs2(vs2),
        .scalar(scalar),
        .sew_sel(sew),
        .b_sel(b_sel),
        .vd(mult_out)
    );
    
    vadder #(VLEN) add (
        .vs1(use_rs2_aluv ? vs2 : vs1),
        .vs2(vs2),
        .scalar(scalar),
        .sew_sel(sew),
        .b_sel(b_sel),
        .vd(adder_out)
    );
endmodule
