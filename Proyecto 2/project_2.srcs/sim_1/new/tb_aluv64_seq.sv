`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.12.2025 12:03:28
// Design Name: 
// Module Name: tb_aluv64_seq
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


`timescale 1ns/1ps

module tb_aluv64_seq;

    reg         clk;
    reg         rst;
    reg         start;
    wire        busy;
    wire        done;
    reg  [63:0] a;
    reg  [63:0] b;
    wire [127:0] y;

    integer cycle_count;

    // DUT: ALU de Allan secuencial
    aluv64_seq dut (
        .clk   (clk),
        .rst   (rst),
        .start (start),
        .busy  (busy),
        .done  (done),
        .a     (a),
        .b     (b),
        .y     (y)
    );

    // Reloj 100 MHz (periodo 10 ns)
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        // inicialización
        rst   = 1;
        start = 0;
        a     = 0;
        b     = 0;
        cycle_count = 0;

        // reset
        #20;
        rst = 0;

        // caso de prueba 1
        a = 64'd3;
        b = 64'd5;

        @(posedge clk);
        start = 1;

        // contamos ciclos mientras no haya done
        while (!done) begin
            @(posedge clk);
            cycle_count = cycle_count + 1;
        end

        // bajamos start para permitir siguiente operación
        @(posedge clk);
        start = 0;

        $display("Resultado y = %0d", y);
        $display("Ciclos = %0d", cycle_count);

        // comprobación simple
        if (y !== (a * b)) begin
            $error("ERROR: esperado %0d * %0d = %0d, obtuve %0d",
                   a, b, a*b, y);
        end else begin
            $display("OK: %0d * %0d = %0d", a, b, y);
        end

        $finish;
    end

endmodule