`timescale 1ns/1ps

module tb_core;

  // Parameters
  localparam int AXIS_TDATA_WIDTH = 64;
  localparam int VLEN             = 64;
  localparam int NUM_TXNS         = 32;

  // DUT I/O
  logic                        clk;
  logic                        rstn;

  logic [AXIS_TDATA_WIDTH-1:0] fifo_input_data;
  logic                        fifo_input_valid; // = ~fifo_in_empty
  logic                        input_rd;

  logic [AXIS_TDATA_WIDTH-1:0] fifo_output_data;
  logic                        output_wr;
  logic                        fifo_full;
  logic                        fifo_in_empty;

  // Simple model state
  int unsigned send_idx;
  int unsigned recv_idx;
  logic [AXIS_TDATA_WIDTH-1:0] sent_q   [NUM_TXNS];
  logic [AXIS_TDATA_WIDTH-1:0] expect_q [NUM_TXNS];

  // Clock: 10ns period
  initial clk = 0;
  always #5 clk = ~clk;

  // Reset (active-low)
  initial begin
    rstn = 0;
    repeat (5) @(posedge clk);
    rstn = 1;
  end

  // Drive fifo_full (always ready to accept for this test)
  initial fifo_full = 1'b0;

  // fifo_input_valid relationship
  always_comb fifo_input_valid = ~fifo_in_empty;

  // Prepare stimuli 1..32
  initial begin
    for (int i = 0; i < NUM_TXNS; i++) begin
      sent_q[i]   = i+1;
      expect_q[i] = (i+1) + 64'd2;
    end
  end

  // Simple input FIFO model:
  // Present current item on fifo_input_data when not empty.
  // When DUT asserts input_rd, pop to next.
  always_ff @(posedge clk or negedge rstn) begin
    if (!rstn) begin
      send_idx        <= 0;
      fifo_in_empty   <= 1'b1;
      fifo_input_data <= '0;
    end else begin
      // If we still have data to offer
      if (send_idx < NUM_TXNS) begin
        fifo_in_empty   <= 1'b0;
        fifo_input_data <= sent_q[send_idx];
        // Advance when DUT takes the word
        if (input_rd && fifo_input_valid) begin
          send_idx <= send_idx + 1;
          // fifo_in_empty updates next cycle if that was the last
          if (send_idx + 1 >= NUM_TXNS)
            fifo_in_empty <= 1'b1;
        end
      end else begin
        // No more data
        fifo_in_empty   <= 1'b1;
        fifo_input_data <= '0;
      end
    end
  end

  // Output monitor & checker:
  // Capture a word whenever DUT asserts output_wr (and FIFO not full).
  // Compare against expected (input + 2).
  always_ff @(posedge clk or negedge rstn) begin
    if (!rstn) begin
      recv_idx <= 0;
    end else begin
      if (output_wr && !fifo_full) begin
        if (recv_idx >= NUM_TXNS) begin
          $error("[%0t] Extra output detected: %0d", $time, fifo_output_data);
        end else begin
          logic [AXIS_TDATA_WIDTH-1:0] exp = expect_q[recv_idx];
          if (fifo_output_data !== exp) begin
            $error("[%0t] Mismatch at idx %0d (%h): got %0h, expected %0d",
                   $time, recv_idx, sent_q[recv_idx], fifo_output_data, exp);
          end else begin
            $display("[%0t] PASS idx %0d: %0h -> %0h",
                     $time, recv_idx, sent_q[recv_idx], fifo_output_data);
          end
          recv_idx <= recv_idx + 1;
        end
      end
    end
  end

  // Finish when all outputs observed (or timeout)
  initial begin
    // Timeout to avoid hanging forever if DUT misbehaves
    fork
      begin : timeout_blk
        #(100_000);
        $fatal(1, "Timeout waiting for outputs");
      end
      begin : done_blk
        wait (rstn);
        wait (recv_idx == NUM_TXNS);
        $display("[%0t] All %0d transactions passed.", $time, NUM_TXNS);
        disable timeout_blk;
        #50;
        $finish;
      end
    join
  end

  // Instantiate DUT
  core #(
    .AXIS_TDATA_WIDTH(AXIS_TDATA_WIDTH),
    .VLEN(VLEN)
  ) dut (
    .clk               (clk),
    .rstn              (rstn),
    .fifo_input_data   (fifo_input_data),
    .fifo_input_valid  (fifo_input_valid),
    .input_rd          (input_rd),
    .fifo_output_data  (fifo_output_data),
    .output_wr         (output_wr),
    .fifo_full         (fifo_full),
    .fifo_in_empty     (fifo_in_empty)
  );

endmodule
