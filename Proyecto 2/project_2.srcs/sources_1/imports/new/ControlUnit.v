`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/14/2025 12:01:32 PM
// Design Name: 
// Module Name: ControlUnit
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
//Risc-V Control Unit for RV64I and RVV vector extensions
// This module decodes the instruction and generates control signals for the ALU, memory, and other components.


module ControlUnit(
    input wire [31:0] instruction,
    output wire [4:0] s1, // Source register 1 (vs1, rs1)
    output wire [4:0] s2, // Source register 2 (vs2, rs2)
    output wire [4:0] d, // Destination register (vd, rd)
    output reg [4:0] ALU_op,
    output reg [1:0] ALU_vop,
    output wire ren1_x,
    output wire ren2_x,
    output wire [63:0] imm,
    output wire alu_src,
    output wire mem_read,
    output wire mem_write,
    output wire mem_to_reg,
    output wire reg_write,
    output wire branch,
    output wire is_vector_op,
    output wire use_rs2_aluv
    );
`include "constants.vh"

    // Define opcodes (Section 4.2, 4.3, 30.7.1)
    localparam [6:0] OP_IMM = 7'b0010011; // Integer Register-Immediate Instructions
    localparam [6:0] OP     = 7'b0110011; // Integer Register-Register Instructions
    localparam [6:0] LOAD   = 7'b0000011; // Load instructions
    localparam [6:0] STORE  = 7'b0100011; // Store instructions
    localparam [6:0] BRANCH = 7'b1100011; // Branch instructions
    localparam [6:0] LUI    = 7'b0110111; // Load Upper Immediate
    localparam [6:0] VOP    = 7'b1010111; // Vector Arithmetic/Logical instructions
    localparam [6:0] VLOAD  = 7'b0000111; // Vector Load instructions
    localparam [6:0] VSTORE = 7'b0100111; // Vector Store instructions
    localparam [2:0] OPIVV = 3'b000; // Vector Vector Instructions
    localparam [2:0] OPIVI = 3'b011; // Vector Immediate Instructions
    
    wire [6:0] opcode = instruction[6:0]; // Extract opcode from instruction
    wire [2:0] funct3 = instruction[14:12]; // Extract funct3 from instruction
    wire [6:0] funct7 = (opcode == OP) ? instruction[31:25] : 7'b0; // Extract funct7 from instruction
    wire [5:0] funct6 = (opcode == VOP) ? instruction[31:26] : 6'b0; // Extract funct6 from vector instructions

    always @(*) begin
        case (opcode)
            OP,
            OP_IMM: begin
                case (funct3)
                    3'h0: ALU_op = (funct7 == 7'h20) ? ALU_SUB : (funct7 == 7'h01) ? ALU_MUL : ALU_ADD;
                    3'h1: ALU_op = (funct7 == 7'h01) ? ALU_MULH : ALU_SLL; // Shift left logical
                    3'h2: ALU_op = (funct7 == 7'h01) ? ALU_MULHSU : ALU_SLT; // Set less than
                    3'h3: ALU_op = (funct7 == 7'h01) ? ALU_MULU : ALU_SLTU; // Set less than unsigned
                    3'h4: ALU_op = (funct7 == 7'h01) ? ALU_DIV : ALU_XOR; // XOR 
                    3'h5: ALU_op = (funct7 == 7'h01) ? ALU_DIVU : ALU_SRL; // Shift right logical 
                    3'h6: ALU_op = (funct7 == 7'h01) ? ALU_REM : ALU_OR; // OR
                    3'h7: ALU_op = (funct7 == 7'h01) ? ALU_REMU : ALU_AND; // AND
                    default: ALU_op = ALU_ADD; // No operation for unsupported funct3

                endcase
            end
            LOAD,
            STORE,
            VLOAD,
            VSTORE,
            LUI: ALU_op = ALU_ADD; // Load uses ADD for address calculation
            BRANCH: begin
                case (funct3)
                    3'h0: ALU_op = ALU_BEQ;
                    3'h1: ALU_op = ALU_BNE;
                    3'h4: ALU_op = ALU_BLT;
                    3'h5: ALU_op = ALU_BGE;
                    3'h6: ALU_op = ALU_BLTU;
                    3'h7: ALU_op = ALU_BGEU;
                    default: ALU_op = ALU_ADD; // Default to ADD for unsupported funct3
                endcase
            end
            default: ALU_op = ALU_ADD; // Default to ADD for unsupported opcodes
        endcase

    end

    always @(*) begin
        case (opcode)
            VOP: begin
                case (funct3)
                    OPIVI,
                    OPIVV: begin
                        case (funct6)
                            ALU_VADD: ALU_vop = VADD_OP; // Vector addition
                            default: ALU_vop = VADD_OP;
                        endcase
                    end
                endcase
            end
            default: ALU_vop = VADD_OP; // Default to no vector operation
        endcase
    end

    assign s1 = opcode == LUI ? 5'b0 : instruction[19:15]; // Source register 1 (vs1, rs1)
    assign s2 = (opcode == LUI || opcode == OP_IMM) ? 5'b0 : (opcode == VSTORE) ? instruction[11:7] : instruction[24:20]; // Source register 2 (vs2, rs2)
    assign d = (opcode == BRANCH || opcode == STORE) ? 5'b0 : instruction[11:7]; // Destination register (vd, rd)
    assign branch = (opcode === BRANCH); // Branch instruction
    assign mem_write = (opcode == STORE) || (opcode == VSTORE); // Memory write for store instructions
    assign mem_read = (opcode == LOAD) || (opcode == VLOAD); // Memory read for load instructions
    assign mem_to_reg = (opcode == LOAD) || (opcode == VLOAD); // Memory to register for load instructions
    assign ren1_x = (opcode == OP_IMM) || (opcode == LOAD) || (opcode == OP) || (opcode == STORE) || (opcode == BRANCH) || (opcode == VLOAD) || (opcode == VSTORE);
    assign ren2_x = (opcode == OP) || (opcode == STORE) || (opcode == BRANCH) || (opcode == VSTORE);
    assign alu_src = (opcode == OP_IMM) || (opcode == LOAD) || (opcode == STORE) || (opcode == LUI) || (opcode == VLOAD) || (opcode == VSTORE);
    assign reg_write = (opcode == OP_IMM) || (opcode == LOAD) || (opcode == OP) || (opcode == LUI) || (opcode == VOP) || (opcode == VLOAD);

    assign imm = 
    (opcode == OP_IMM || opcode == LOAD) ? // I-type
        {{52{instruction[31]}}, instruction[31:20]} :
    (opcode == STORE)                     ? // S-type
        {{52{instruction[31]}}, instruction[31:25], instruction[11:7]} : 
    (opcode == BRANCH)                    ? // B-type
        {{51{instruction[31]}}, instruction[31], instruction[7], instruction[30:25], instruction[11:8], 1'b0} : 
    (opcode == LUI)                      ? // U-type
        {{32{instruction[31]}}, instruction[31:12], 12'b0} :
    (funct3 == OPIVI && opcode == VOP) ?
        { 59'b0 ,instruction[19:15]} :
    // Default (R-type or unknown opcode)
        64'b0;

    assign is_vector_op = (opcode == VOP || opcode == VLOAD || opcode == VSTORE);
    assign use_rs2_aluv = (funct3 == OPIVI && opcode == VOP);
endmodule
