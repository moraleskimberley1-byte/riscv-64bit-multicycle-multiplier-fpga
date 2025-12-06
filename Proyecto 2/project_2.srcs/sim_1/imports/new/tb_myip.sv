`timescale 1ns / 1ps

module tb_myip;
    // Parameters
    parameter int AXIS_TDATA_WIDTH = 64;
    parameter int NUM_TEST = 32;

    // Clock and reset
    logic clk;
    logic rstn;

    // FIFO interface signals
    logic [AXIS_TDATA_WIDTH:0] data_in;
    logic fifo_in_empty;
    logic fifo_out_full;
    logic rd;
    logic wr;
    logic [AXIS_TDATA_WIDTH:0] data_out;

    // Test data array (including last flag in MSB)
    logic [AXIS_TDATA_WIDTH:0] test_data [0:NUM_TEST-1];
    int idx;

    // Instantiate DUT
    myip #(
        .AXIS_TDATA_WIDTH(AXIS_TDATA_WIDTH)
    ) uut (
        .clk(clk),
        .rstn(rstn),
        .data_in(data_in),
        .fifo_in_empty(fifo_in_empty),
        .fifo_out_full(fifo_out_full),
        .rd(rd),
        .wr(wr),
        .data_out(data_out)
    );

    // Clock generation
    always #5 clk = ~clk;

    // Reset sequence
    initial begin
        clk  = 0;
        rstn = 0;
        #20 rstn = 1;
    end

    // Initialize test vectors with last flag
    initial begin
        for (idx = 0; idx < NUM_TEST; idx++) begin
            test_data[idx]                  = '0;
            test_data[idx][AXIS_TDATA_WIDTH-1:0] = idx;
            test_data[idx][AXIS_TDATA_WIDTH]     = (idx == NUM_TEST-1) ? 1'b1 : 1'b0;
        end
    end

    // Drive input FIFO, including empty-pressure cases
    initial begin
        data_in       = '0;
        fifo_in_empty = 1;
        fifo_out_full = 0;
        @(posedge rstn);
        @(posedge clk);

        for (idx = 0; idx < NUM_TEST; idx++) begin
            data_in       = test_data[idx];
            fifo_in_empty = 0;
            wait (rd);
            @(posedge clk);
            if (idx % 8 == 7) begin
                fifo_in_empty = 1;
                @(posedge clk);
            end
        end
        fifo_in_empty = 1;
    end

    // Drive output backpressure and monitor outputs (print payload + last flag)
    initial begin
        @(posedge rstn);
        @(posedge clk);
        forever begin
            @(posedge wr);
            if ($urandom_range(0,3) == 0) begin
                fifo_out_full = 1;
                repeat ($urandom_range(1,4)) @(posedge clk);
                fifo_out_full = 0;
            end
            @(posedge clk);
            $display("@%0t: data_out = %0d, last = %0b", $time,
                     data_out[AXIS_TDATA_WIDTH-1:0],
                     data_out[AXIS_TDATA_WIDTH]);
        end
        @(posedge data_out[AXIS_TDATA_WIDTH]);
    end

    // Simulation timeout
    initial begin
        #10000;
        $display("Timeout reached - finishing simulation");
        $finish;
    end

endmodule
