`timescale 1ns/1ps

// Wrapper de tu multiplicador multiciclo 64x64
// para que tenga interfaz sencilla: clk, rst, start, busy, done, a, b, y.
module mul64_seq (
    input  wire         clk,
    input  wire         rst,    // reset síncrono activo en 1
    input  wire         start,
    output wire         busy,
    output wire         done,
    input  wire [63:0]  a,
    input  wire [63:0]  b,
    output wire [127:0] y
);

    wire         done_int;
    wire signed [127:0] result_int;

    // Instancia de tu núcleo de multiplicador
    mult64_core u_mult (
        .clk   (clk),
        .rst   (rst),
        .start (start),
        .a     (a),
        .b     (b),
        .result(result_int),
        .done  (done_int)
    );

    assign y    = result_int;
    assign done = done_int;

    // Señal de ocupado: 1 mientras la operación está en curso
    reg busy_reg;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            busy_reg <= 1'b0;
        end else begin
            if (start && !busy_reg && !done_int)
                busy_reg <= 1'b1;  // arranca operación
            else if (done_int)
                busy_reg <= 1'b0;  // termina
        end
    end

    assign busy = busy_reg;

endmodule