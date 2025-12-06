`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/16/2025 06:22:44 PM
// Design Name: 
// Module Name: reg_file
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


module reg_file
#(
  parameter RAM_WIDTH = 64,                  // Specify RAM data width
  parameter RAM_DEPTH = 32,                  // Specify RAM depth (number of entries)
  parameter RAM_PERFORMANCE = "LOW_LATENCY", // Select "HIGH_PERFORMANCE" or "LOW_LATENCY" 
  parameter INIT_FILE = "",                       // Specify name/location of RAM initialization file if using one (leave blank if not)
  parameter RAM_TYPE = "block"
)

(
  input [$clog2(RAM_DEPTH-1)-1:0] waddr,  // Write address, width determined from RAM_DEPTH
  input [$clog2(RAM_DEPTH-1)-1:0] raddr1,  // Read address 1, width determined from RAM_DEPTH
  input [$clog2(RAM_DEPTH-1)-1:0] raddr2,  // Read address 2, width determined from RAM_DEPTH
  input [RAM_WIDTH-1:0] wdata,           // Port A RAM input data
  input clk,                           // Clock
  input we,                            // Port A write enable
  input ena,                            // Port A RAM Enable, for additional power savings, disable port when not in use
  input enb,                            // Port B RAM Enable, for additional power savings, disable port when not in use
  input rst,                           // Port B output reset (does not affect memory contents)
  input regce,                         // Port B output register enable
  output [RAM_WIDTH-1:0] rdata1,                   // Port A RAM output data
  output [RAM_WIDTH-1:0] rdata2                   // Port B RAM output data
);

    //create 2 read ports and 1 write port by duplicating the bram_sdp_xilinx module
    bram_sdp_xilinx #(
        .RAM_WIDTH(RAM_WIDTH),
        .RAM_DEPTH(RAM_DEPTH),
        .RAM_PERFORMANCE(RAM_PERFORMANCE),
        .INIT_FILE(INIT_FILE),
        .RAM_TYPE(RAM_TYPE)
    ) file1 (
        .addra(waddr),
        .addrb(raddr1),
        .dina(wdata),
        .clk(clk),
        .we(we),
        .enb(ena | we),
        .rstb(rst),
        .regceb(regce),
        .doutb(rdata1)
    );

    bram_sdp_xilinx #(
        .RAM_WIDTH(RAM_WIDTH),
        .RAM_DEPTH(RAM_DEPTH),
        .RAM_PERFORMANCE(RAM_PERFORMANCE),
        .INIT_FILE(INIT_FILE)
    ) file2 (
        .addra(waddr),
        .addrb(raddr2),
        .dina(wdata),
        .clk(clk),
        .we(we),
        .enb(enb | we),
        .rstb(rst),
        .regceb(regce),
        .doutb(rdata2)
    );


endmodule
