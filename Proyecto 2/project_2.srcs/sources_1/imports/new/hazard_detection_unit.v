`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/21/2025 10:37:53 AM
// Design Name: 
// Module Name: hazard_detection_unit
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

module hazard_detection_unit (
    input [4:0] id_rs1,          // ID stage source reg 1
    input [4:0] id_rs2,          // ID stage source reg 2
    input [4:0] ex_rd,           // EX stage destination reg
    input       ex_mem_read,     // EX stage memory read signal
    input       ex_branch,       // EX stage branch signal
    input       id_branch,       // ID stage branch signal
    input       mem_axi_read,    // MEM stage is reading from AXI stream
    input       mem_axi_write,   // MEM stage is writing to AXI stream
    input       axi_data_valid,  // AXI stream data is valid
    input wire fifo_full, // New signal to control flushing
    input wire is_vector_op,
    input wire is_vector_op_ex,
    output reg  pc_write,        // Freeze PC
    output reg  if_id_write,     // Freeze IF/ID pipeline reg
    output reg  id_ex_flush,     // Flush ID/EX pipeline reg
    output reg  if_id_flush      // Flush IF/ID pipeline reg,
);

    always @(*) begin
        // Default values (no hazards)
        pc_write = 1'b1;
        if_id_write = 1'b1;
        id_ex_flush = 1'b0;
        if_id_flush = 1'b0;

        // Load-use hazard
        if (ex_mem_read && ((ex_rd == id_rs1) || 
           (ex_rd == id_rs2))) begin
            pc_write = 1'b0;
            if_id_write = 1'b0;
            id_ex_flush = 1'b1;
        end

        // Stream read hazard (NEW)
        if (mem_axi_read && !axi_data_valid) begin
            pc_write = 1'b0;
            if_id_write = 1'b0;
            id_ex_flush = 1'b1;
        end

        // stream write hazard (NEW)
        if (mem_axi_write && fifo_full) begin
            pc_write = 1'b0;
            if_id_write = 1'b0;
            id_ex_flush = 1'b1;
        end

        // Control hazard (branch taken)
        if (ex_branch) begin
            pc_write = 1'b1;         // Allow PC update
            if_id_flush = 1'b1;      // Flush wrong-path instruction
            id_ex_flush = 1'b1;      // Flush EX stage
        end

        // Control hazard (branch in ID stage - predict not taken)
        if (id_branch) begin
            pc_write = 1'b1;         // Keep fetching
            if_id_write = 1'b1;      // Keep pipeline moving
        end
    end
endmodule