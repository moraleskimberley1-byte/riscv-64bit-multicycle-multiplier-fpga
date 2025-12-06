`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/05/2025 04:16:52 PM
// Design Name: 
// Module Name: vadder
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


module vadder #(
    parameter VLEN = 256 // bits totales en el vector
)(
    input  wire [VLEN-1:0] vs1, //Source vector 1
    input  wire [VLEN-1:0] vs2, //Source vector 2
    input  wire [63:0] scalar, // 64-bit scalar (rs1 or imm)
    input  wire [2:0] sew_sel,
    input wire b_sel, // use scalar (1) or vs2 (0)
    output wire  [VLEN-1:0] vd // Destination vector
);


    localparam N_ADDERS = VLEN / 8; // Número de sumadores de 8 bits

    wire [N_ADDERS-1:0] carry; // Carry bits para cada sumador
    assign carry[0]=0;


    localparam [N_ADDERS-1:0] CARRY_MASK_8 = {N_ADDERS{1'b0}};
    localparam [N_ADDERS-1:0] CARRY_MASK_16 = {VLEN/16{2'b10}};
    localparam [N_ADDERS-1:0] CARRY_MASK_32 = {VLEN/32{4'b1110}};
    localparam [N_ADDERS-1:0] CARRY_MASK_64 = {VLEN/64{8'b11111110}};
    
    localparam [63:0] SCALAR_MASK_8 =  64'hFF;
    localparam [63:0] SCALAR_MASK_16 = 64'hFFFF;
    localparam [63:0] SCALAR_MASK_32 = 64'hFFFFFFFF;
    localparam [63:0] SCALAR_MASK_64 = 64'hFFFFFFFFFFFFFFFF;
    
    localparam [N_ADDERS-1:0] MOD_N_MASK_8 = {N_ADDERS{1'b0}};
    localparam [N_ADDERS-1:0] MOD_N_MASK_16 = {{N_ADDERS-1{1'b0}},1'b1};
    localparam [N_ADDERS-1:0] MOD_N_MASK_32 = {{N_ADDERS-2{1'b0}},2'b11};
    localparam [N_ADDERS-1:0] MOD_N_MASK_64 = {{N_ADDERS-3{1'b0}},3'b111};
    

    reg [N_ADDERS-1:0] carry_mask;
    reg [N_ADDERS-1:0] mod_n_mask;
    reg [63:0] scalar_masked;
    
    always @(*) begin
        case (sew_sel)
        3'd0 : begin
            carry_mask = CARRY_MASK_8;
            scalar_masked = scalar & SCALAR_MASK_8;
            mod_n_mask = MOD_N_MASK_8;
        end
        3'd1 : begin
            carry_mask = CARRY_MASK_16;
            scalar_masked = scalar & SCALAR_MASK_16;
            mod_n_mask = MOD_N_MASK_16;

        end
        3'd2 : begin
            carry_mask = CARRY_MASK_32;
            scalar_masked = scalar & SCALAR_MASK_32;
            mod_n_mask = MOD_N_MASK_32;
        end
        default : begin
            carry_mask = CARRY_MASK_64;
            scalar_masked = scalar & SCALAR_MASK_64;
            mod_n_mask = MOD_N_MASK_64;
        end        
        endcase
    end

    genvar i;
 
    generate
    for (i = 0; i < N_ADDERS; i = i + 1) begin : gen_sum
        reg [7:0] operand;
        always @(*) begin
        operand = b_sel ? (scalar_masked >> ((i & mod_n_mask)<<3)) : vs2[i*8 +: 8];
        end
        full_adder #(8) adder (
            .A(vs1[i*8 +: 8]), 
            .B(operand), 
            .Cin(carry[i] & carry_mask[i]), 
            .S(vd[i*8 +: 8]), 
            .Cout(carry[i+1])
        );
    end
    endgenerate 
endmodule
