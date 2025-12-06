`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/21/2025 10:37:10 AM
// Design Name: 
// Module Name: forwarding_unit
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

module forwarding_unit (
    input ex_mem_regwrite,
    input [4:0] ex_mem_rd, // Destination register in EX/MEM stage
    input [4:0] id_ex_rs1, // Source register 1 in ID/EX stage
    input [4:0] id_ex_rs2, // Source register 2 in ID/EX stage
    input mem_wb_regwrite,
    input [4:0] mem_wb_rd, // Destination register in MEM/WB
    output reg [1:0] forward_rs1, // Forwarding control for rs1
    output reg [1:0] forward_rs2  // Forwarding control for rs2
);

    always @(*) begin
        // Default: no forwarding
        forward_rs1 = 2'b00;
        forward_rs2 = 2'b00;
        
        if (ex_mem_regwrite &&
            ex_mem_rd != 0 && // Avoid forwarding to zero register
            ex_mem_rd == id_ex_rs1) begin
            // Forward from EX/MEM to ID/EX rs1
            forward_rs1 = 2'b10; // Forward from EX stage
        end else if (mem_wb_regwrite &&
                     mem_wb_rd != 0 && // Avoid forwarding to zero register
                     ~(ex_mem_regwrite && ex_mem_rd != 0 && ex_mem_rd == id_ex_rs1) && // Avoid conflict with EX/MEM forwarding
                     mem_wb_rd == id_ex_rs1) begin
            // Forward from MEM/WB to ID/EX rs1
            forward_rs1 = 2'b01; // Forward from MEM stage
        end

        if (ex_mem_regwrite &&
            ex_mem_rd != 0 && // Avoid forwarding to zero register
            ex_mem_rd == id_ex_rs2) begin
            // Forward from EX/MEM to ID/EX rs2
            forward_rs2 = 2'b10; // Forward from EX stage
        end else if (mem_wb_regwrite &&
                     mem_wb_rd != 0 && // Avoid forwarding to zero register
                     ~(ex_mem_regwrite && ex_mem_rd != 0 && ex_mem_rd == id_ex_rs2) && // Avoid conflict with EX/MEM forwarding
                     mem_wb_rd == id_ex_rs2) begin
            // Forward from MEM/WB to ID/EX rs2
            forward_rs2 = 2'b01; // Forward from MEM stage
        end

        
    end

endmodule
