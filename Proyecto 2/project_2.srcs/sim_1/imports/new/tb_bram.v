`timescale 1ns / 1ps

module tb_bram_sp_xilinx;

  // Parameters
  parameter RAM_WIDTH = 32;
  parameter RAM_DEPTH = 256;
  parameter ADDR_WIDTH = $clog2(RAM_DEPTH);
  parameter RAM_PERFORMANCE = "HIGH_PERFORMANCE";

  // DUT Ports
  reg [ADDR_WIDTH-1:0] addra;
  reg [RAM_WIDTH-1:0] dina;
  reg clka;
  reg wea;
  reg ena;
  reg rsta;
  reg regcea;
  wire [RAM_WIDTH-1:0] douta;

  // Clock generation
  initial clka = 0;
  always #5 clka = ~clka;  // 100 MHz clock

  // Instantiate the DUT
  bram_sp_xilinx #(
    .RAM_WIDTH(RAM_WIDTH),
    .RAM_DEPTH(RAM_DEPTH),
    .RAM_PERFORMANCE(RAM_PERFORMANCE),
    .INIT_FILE("")
  ) dut (
    .addra(addra),
    .dina(dina),
    .clka(clka),
    .wea(wea),
    .ena(ena),
    .rsta(rsta),
    .regcea(regcea),
    .douta(douta)
  );

  // Test sequence
  initial begin
    // Initialize
    addra = 0;
    dina = 0;
    wea = 0;
    ena = 1;
    rsta = 1;
    regcea = 1;

    // Wait for a few cycles
    repeat (2) @(posedge clka);
    rsta = 0;

    // Write data to address 0
    @(posedge clka);
    addra = 8'h00;
    dina = 32'hDEADBEEF;
    wea = 1;

    @(posedge clka);
    wea = 0;
    dina = 32'h00000000;

    // Wait 1 cycle for read latency
    //@(posedge clka);
    addra = 8'h00;

    @(posedge clka);
    $display("Read Data @0 = %h", douta);

    // Write to another location
    @(posedge clka);
    addra = 8'h10;
    dina = 32'hCAFEBABE;
    wea = 1;

    @(posedge clka);
    wea = 0;
    addra = 8'h10;

    @(posedge clka);
    $display("Read Data @10 = %h", douta);

    // Test read after reset (output should go to 0 if rsta is used)
    if (RAM_PERFORMANCE != "LOW_LATENCY") begin
      @(posedge clka);
      rsta = 1;
      @(posedge clka);
      rsta = 0;
      @(posedge clka);
      $display("After reset, douta = %h", douta);
    end

    // Finish simulation
    @(posedge clka);
    $finish;
  end

endmodule