`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/14/2025 06:04:49 PM
// Design Name: 
// Module Name: axis_fifo_in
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


module axis_fifo_in
#(parameter integer AXIS_TDATA_WIDTH	= 64)
(
		// Ports of Axi Slave Bus Interface S00_AXIS
		input wire  s00_axis_aclk,
		input wire  s00_axis_aresetn,
		output wire  s00_axis_tready,
		input wire [AXIS_TDATA_WIDTH-1 : 0] s00_axis_tdata,
		input wire [(AXIS_TDATA_WIDTH/8)-1 : 0] s00_axis_tstrb,
		input wire  s00_axis_tlast,
		input wire  s00_axis_tvalid,

        // output port for fifo
        output wire [AXIS_TDATA_WIDTH : 0] data_out,
        input wire fifo_full,
        output wire fifo_wr

);

    // Pack TDATA + TLAST into one word
    // [MSB] = TLAST, [LSB:…] = TDATA
    reg [AXIS_TDATA_WIDTH:0] data_out_reg;
    reg fifo_wr_reg;

    // tready is simply “not full”
    assign s00_axis_tready = ~fifo_full;

    // drive registered outputs
    assign data_out = data_out_reg;
    assign fifo_wr  = fifo_wr_reg;

    always @(posedge s00_axis_aclk) begin
        if (!s00_axis_aresetn) begin
            data_out_reg <= { (AXIS_TDATA_WIDTH+1){1'b0} };
            fifo_wr_reg  <= 1'b0;
        end else begin
            // default: no write
            fifo_wr_reg <= 1'b0;

            // when valid + ready, capture into FIFO
            if (s00_axis_tvalid && s00_axis_tready) begin
                data_out_reg <= { s00_axis_tlast, s00_axis_tdata };
                fifo_wr_reg  <= 1'b1;
            end
        end
    end

endmodule