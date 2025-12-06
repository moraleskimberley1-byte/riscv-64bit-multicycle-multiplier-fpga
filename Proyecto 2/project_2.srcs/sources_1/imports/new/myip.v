`timescale 1 ns / 1 ps

module myip #
(
    // Users to add parameters here
    parameter integer AXIS_TDATA_WIDTH	= 64
    // User parameters ends
    // Do not modify the parameters beyond this line
)
(
    // Users to add ports here

    // User ports ends
    // Do not modify the ports beyond this line


    // Ports of Axi Slave Bus Interface S00_AXIS
    input wire  clk,
    input wire  rstn,
    input wire [AXIS_TDATA_WIDTH : 0] data_in,
    input wire fifo_in_empty,
    input wire fifo_out_full,
    output wire rd,
    output wire wr,
    output wire [AXIS_TDATA_WIDTH : 0] data_out
);

    wire last_out;
    assign data_out[AXIS_TDATA_WIDTH] = last_out;

    // create a counter up to 32, when it is 32, raise last_out
    reg [4:0] counter = 5'b0;
    always @(posedge clk) begin
        if (!rstn)
            counter <= 5'b0;
        else if (wr)
            counter <= counter + 1;
    end

    assign last_out = (counter == 5'd31);

    // Function to calculate log base 2
    function integer clogb2 (input integer bit_depth);
        for(clogb2=0; bit_depth>0; clogb2=clogb2+1)
            bit_depth = bit_depth >> 1;
    endfunction

    // Instantiate the core
    core #(
        .AXIS_TDATA_WIDTH(AXIS_TDATA_WIDTH)
    ) u_core (
        .clk(clk),
        .rstn(rstn),
        // FIFO Interface
        .fifo_input_data(data_in[AXIS_TDATA_WIDTH-1:0]),
        .fifo_input_valid(~fifo_in_empty),
        .input_rd(rd),
        
        .fifo_output_data(data_out[AXIS_TDATA_WIDTH-1:0]),
        .output_wr(wr),
        .fifo_full(fifo_out_full),
        .fifo_in_empty(fifo_in_empty)
    );

endmodule
