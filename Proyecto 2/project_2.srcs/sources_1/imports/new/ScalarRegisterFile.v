`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/13/2025 06:44:19 AM
// Design Name: 
// Module Name: ScalarRegisterFile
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


module ScalarRegisterFile (
    input wire clk,
    input wire reset,

    // Read port 1
    input wire [4:0] raddr1,    // Read address 1
    input wire ren1,            // Read enable 1
    output reg [63:0] rdata1,   // Read data 1

    // Read port 2
    input wire [4:0] raddr2,    // Read address 2
    input wire ren2,            // Read enable 2
    output reg [63:0] rdata2,   // Read data 2

    // Write port
    input wire [4:0] waddr,     // Write address
    input wire [63:0] wdata,    // Write data
    input wire wen              // Write enable
);

// Register file storage (32 x 64-bit)
(* ram_style = "block" *) reg [63:0] reg_file [0:31];

// Initialize register file (x0 = 0, others undefined)
integer i;
initial begin
    for (i = 0; i < 32; i = i + 1) begin
        reg_file[i] = 64'b0;
    end
end

// Reset behavior
always @(posedge clk) begin
    if (reset) begin
        for (i = 0; i < 32; i = i + 1) begin
            reg_file[i] <= 64'b0;
        end
    end
end

// Write operation (synchronous)
always @(posedge clk) begin
    if (wen && waddr != 5'b0) begin  // x0 is hardwired to zero
        reg_file[waddr] <= wdata;
    end
end

// Read operation (synchronous, 1-cycle latency)
always @(posedge clk) begin
    if (ren1) begin
        rdata1 <= (raddr1 == 5'b0) ? 64'b0 : reg_file[raddr1];
    end
    if (ren2) begin
        rdata2 <= (raddr2 == 5'b0) ? 64'b0 : reg_file[raddr2];
    end
end

endmodule
