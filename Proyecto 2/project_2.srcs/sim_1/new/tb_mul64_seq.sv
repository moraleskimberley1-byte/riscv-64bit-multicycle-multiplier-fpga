`timescale 1ns/1ps

module tb_mul64_seq;

    // Señales para el DUT
    reg         clk;
    reg         rst;
    reg         start;
    wire        busy;
    wire        done;
    reg  [63:0] a;
    reg  [63:0] b;
    wire [127:0] y;

    integer cycle_count;

    // DUT: tu unidad especial 64x64
    mul64_seq dut (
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
        // Inicialización
        rst         = 1;
        start       = 0;
        a           = 0;
        b           = 0;
        cycle_count = 0;

        // Reset
        #20;
        rst = 0;

        // =========================
        // PRUEBA 1: 3 * 5 = 15
        // =========================
        a = 64'd3;
        b = 64'd5;

        @(posedge clk);
        start = 1;

        // Contar ciclos hasta que done se ponga en 1
        while (!done) begin
            @(posedge clk);
            cycle_count = cycle_count + 1;
        end

        // Bajar start
        @(posedge clk);
        start = 0;

        $display("---- PRUEBA 1 ----");
        $display("a = %0d, b = %0d", a, b);
        $display("Resultado y = %0d", y);
        $display("Ciclos = %0d", cycle_count);

        if (y !== (a * b)) begin
            $error("ERROR: esperado %0d * %0d = %0d, obtuve %0d",
                   a, b, a*b, y);
        end else begin
            $display("OK: %0d * %0d = %0d", a, b, y);
        end

        $finish;
    end

endmodule