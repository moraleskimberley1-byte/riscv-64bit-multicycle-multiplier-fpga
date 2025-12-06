`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/08/2025 10:45:31 AM
// Design Name: 
// Module Name: vmult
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


module vmult#(
    parameter VLEN = 256 // Total vector bits
)(
    input  wire [VLEN-1:0] vs1, //Source vector 1
    input  wire [VLEN-1:0] vs2, //Source vector 2
    input  wire [63:0] scalar, // 64-bit scalar (rs1 or imm)
    input  wire [2:0] sew_sel,
    input wire b_sel, // use scalar (1) or vs2 (0)
    output wire  [VLEN-1:0] vd // Destination vector
);

    localparam N_MULTIPLIERS = VLEN / 8; // Highest number of multiplers when 8-bit SEW 

    localparam [63:0] SCALAR_MASK_8 =  64'hFF;
    localparam [63:0] SCALAR_MASK_16 = 64'hFFFF;
    localparam [63:0] SCALAR_MASK_32 = 64'hFFFFFFFF;
    localparam [63:0] SCALAR_MASK_64 = 64'hFFFFFFFFFFFFFFFF;
    
    localparam [N_MULTIPLIERS-1:0] MOD_N_MASK_8 = {N_MULTIPLIERS{1'b0}};
    localparam [N_MULTIPLIERS-1:0] MOD_N_MASK_16 = {{N_MULTIPLIERS-1{1'b0}},1'b1};
    localparam [N_MULTIPLIERS-1:0] MOD_N_MASK_32 = {{N_MULTIPLIERS-2{1'b0}},2'b11};
    localparam [N_MULTIPLIERS-1:0] MOD_N_MASK_64 = {{N_MULTIPLIERS-3{1'b0}},3'b111};
    
    reg [N_MULTIPLIERS-1:0] mod_n_mask;
    reg [63:0] scalar_masked;
    reg [63:0] scalar_mask;
    reg [2:0] shift_sew;
    
    always @(sew_sel) begin
        case (sew_sel)
        3'd0 : begin
            scalar_masked = scalar & SCALAR_MASK_8;
            scalar_mask = SCALAR_MASK_8;
            mod_n_mask = MOD_N_MASK_8;
            shift_sew = 3'd3;
        end
        3'd1 : begin
            scalar_masked = scalar & SCALAR_MASK_16;
            scalar_mask = SCALAR_MASK_16;
            mod_n_mask = MOD_N_MASK_16;
            shift_sew = 3'd4;


        end
        3'd2 : begin
            scalar_masked = scalar & SCALAR_MASK_32;
            scalar_mask = SCALAR_MASK_32;
            mod_n_mask = MOD_N_MASK_32;
            shift_sew = 3'd5;
        end
        default : begin
            scalar_masked = scalar & SCALAR_MASK_64;
            scalar_mask = SCALAR_MASK_64;
            mod_n_mask = MOD_N_MASK_64;
            shift_sew = 3'd6;
        end        
        endcase
    end

    reg [VLEN-1:0] out [0:N_MULTIPLIERS];
    genvar i;
    generate
    for (i = 0; i < N_MULTIPLIERS; i = i + 1) begin
        reg [VLEN-1:0] operand_a;
        reg [VLEN-1:0] operand_b;
        
        wire [127:0] out_mul;
        always @(*) begin
            operand_a = (vs1 >> (i << shift_sew)) & scalar_mask;
            operand_b = b_sel ? scalar_masked : ((vs2 >> (i << shift_sew)) & scalar_mask);
            if (i == 0) begin
                out[0] = {VLEN{1'b0}};
            end
            out[i+1] = out[i] | ( out_mul << (i << shift_sew));
        end
    
        mult #(64) mult_inst (
            .a(operand_a[63:0]),
            .b(operand_b[63:0]),
            .out(out_mul)
        );
    end
    endgenerate
    assign vd = out[N_MULTIPLIERS];
endmodule
