`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.12.2025 11:59:10
// Design Name: 
// Module Name: aluv64_seq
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


`timescale 1ns/1ps

module aluv64_seq (
    input  wire         clk,
    input  wire         rst,
    input  wire         start,
    output reg          busy,
    output reg          done,
    input  wire [63:0]  a,
    input  wire [63:0]  b,
    output reg  [127:0] y
);

    `include "constants.vh"

    // Usaremos 2 lanes de 64 bits en el vector
    localparam integer VLEN = 128;

    // Señales internas para conectar con aluv
    wire [VLEN-1:0] vs1;
    wire [VLEN-1:0] vs2;
    wire [VLEN-1:0] out_vec;
    wire [63:0]     scalar;
    wire [2:0]      sew;
    wire [1:0]      op;
    wire            b_sel;
    wire            use_rs2_aluv;

    // Empacamos A y B en el vector (dos lanes de 64 bits)
    assign vs1          = {2{a}};
    assign vs2          = {2{b}};
    assign scalar       = 64'b0;
    assign sew          = 3'd3;      // elegir 64 bits (ajusta según constants.vh)
    assign b_sel        = 1'b0;      // usar vs2, no scalar
    assign use_rs2_aluv = 1'b0;
    assign op           = VMULT_OP;  // siempre multiplicar

    // Instancia original de la ALU de Allan (combinacional)
    aluv #(.VLEN(VLEN)) alu_i (
        .vs1         (vs1),
        .vs2         (vs2),
        .scalar      (scalar),
        .sew         (sew),
        .op          (op),
        .b_sel       (b_sel),
        .out         (out_vec),
        .use_rs2_aluv(use_rs2_aluv)
    );

    // Máquina de estados: IDLE -> RUN -> DONE
    localparam [1:0] S_IDLE = 2'd0,
                     S_RUN  = 2'd1,
                     S_DONE = 2'd2;

    reg [1:0] state;
    reg [1:0] next_state;

    // Parte secuencial
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= S_IDLE;
            y     <= 128'b0;
        end else begin
            state <= next_state;
            if (state == S_RUN) begin
                // Nos quedamos con el lane 0 (bits 63:0)
                y <= {64'b0, out_vec[63:0]};
            end
        end
    end

    // Parte combinacional: busy/done y siguiente estado
    always @* begin
        next_state = state;
        busy = 1'b0;
        done = 1'b0;

        case (state)
            S_IDLE: begin
                if (start)
                    next_state = S_RUN;
            end

            S_RUN: begin
                busy       = 1'b1;
                next_state = S_DONE;  // 1 ciclo porque aluv es combinacional
            end

            S_DONE: begin
                done = 1'b1;
                if (!start)
                    next_state = S_IDLE;
            end

            default: begin
                next_state = S_IDLE;
            end
        endcase
    end

endmodule
