`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/14/2025 06:27:07 PM
// Design Name: 
// Module Name: fifo_to_axis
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


module fifo_to_axis #(
    parameter integer AXIS_TDATA_WIDTH = 64
) (
    // AXI Stream Master Interface (output)
    input  wire                       m00_axis_aclk,
    input  wire                       m00_axis_aresetn,
    output reg                        m00_axis_tvalid,
    output wire [AXIS_TDATA_WIDTH-1:0] m00_axis_tdata,
    output wire                       m00_axis_tlast,
    input  wire                       m00_axis_tready,

    // FIFO Read Interface (input)
    input  wire [AXIS_TDATA_WIDTH:0]  fifo_data_in,  // {tlast, tdata}
    input  wire                       fifo_empty,
    output reg                        fifo_rd
);

// Extract tlast and tdata from FIFO
assign m00_axis_tdata = fifo_data_in[AXIS_TDATA_WIDTH-1:0];
assign m00_axis_tlast = fifo_data_in[AXIS_TDATA_WIDTH];

// State machine for FIFO read and AXI handshake
localparam IDLE  = 1'b0;
localparam SEND  = 1'b1;

reg state;

always @(posedge m00_axis_aclk or negedge m00_axis_aresetn) begin
    if (!m00_axis_aresetn) begin
        state <= IDLE;
        m00_axis_tvalid <= 1'b0;
        fifo_rd <= 1'b0;
    end else begin
        case (state)
            IDLE: begin
                if (!fifo_empty) begin
                    fifo_rd <= 1'b1;       // Assert FIFO read
                    state <= SEND;
                end
            end
            SEND: begin
                fifo_rd <= 1'b0;           // Deassert FIFO read
                m00_axis_tvalid <= 1'b1;    // Data is now valid
                
                if (m00_axis_tready && m00_axis_tvalid) begin
                    m00_axis_tvalid <= 1'b0; // Transaction complete
                    state <= IDLE;          // Return to IDLE
                end
            end
        endcase
    end
end

endmodule
