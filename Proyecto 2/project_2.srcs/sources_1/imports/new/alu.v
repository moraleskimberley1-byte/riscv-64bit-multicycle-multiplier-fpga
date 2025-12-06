`timescale 1ns / 1ps

// Multiplicador 64x64 multiciclo en 4 ciclos
module mult64_core (
    input  wire               clk,     // reloj de 100 MHz
    input  wire               rst,     // reset sincrono, ACTIVO EN 1
    input  wire               start,   // senal de inicio
    input  wire signed [63:0] a,       // multiplicando
    input  wire signed [63:0] b,       // multiplicador
    output reg  signed [127:0] result, // resultado 128 bits
    output reg                done     // indica cuando esta listo
);

    //-------------------
    // Estados de la FSM (maximo 4 ciclos)
    //-------------------
    localparam IDLE   = 3'b000;   // espera a que llegue start
    localparam CYCLE1 = 3'b001;   // procesa bits 16:0 de a
    localparam CYCLE2 = 3'b010;   // procesa bits 33:17 de a
    localparam CYCLE3 = 3'b011;   // procesa bits 50:34 de a
    localparam CYCLE4 = 3'b100;   // procesa bits 63:51 de a (con signo)
    
    reg [2:0] state;
    
    //-------------------
    // Registros internos 
    //-------------------
    reg signed [63:0]  a_reg, b_reg;  // operandos almacenados
    reg signed [127:0] partial;       // acumulador parcial (128 bits)
    
    //---------------------------------------------------------------
    // Señales para multiplicador DSP (a_block * b_block)
    //---------------------------------------------------------------
    reg  signed [17:0] a_block;      // fragmento de a (hasta 18 bits)
    reg  signed [63:0] b_block;      // copia de b (64 bits)
    wire signed [81:0] mult_result;  // salida del multiplicador
    
    // Forzamos uso de DSP
    (* use_dsp = "yes" *)
    assign mult_result = a_block * b_block;
    
    //--------------------------------
    // Máquina de estados
    //--------------------------------
    always @(posedge clk) begin
        if (rst) begin
            state   <= IDLE;
            a_reg   <= 64'sd0;
            b_reg   <= 64'sd0;
            partial <= 128'sd0;
            result  <= 128'sd0;
            done    <= 1'b0;
            a_block <= 18'sd0;
            b_block <= 64'sd0;
        end else begin
            case (state)
                IDLE: begin
                    done <= 1'b0;
                    if (start) begin
                        // Cargar operandos
                        a_reg   <= a;
                        b_reg   <= b;
                        partial <= 128'sd0;
                        
                        // Primer bloque: bits 16:0 de a (sin signo)
                        a_block <= {1'b0, a[16:0]};
                        b_block <= b;
                        
                        state   <= CYCLE1;
                    end
                end
                
                CYCLE1: begin
                    // Guardar en partial el resultado del primer bloque
                    partial <= $signed(mult_result);
                    
                    // Segundo bloque: bits 33:17 de a (sin signo)
                    a_block <= {1'b0, a_reg[33:17]};
                    b_block <= b_reg;
                    
                    state   <= CYCLE2;
                end
                
                CYCLE2: begin
                    // Sumar producto del segundo bloque desplazado 17 bits
                    partial <= partial + ($signed(mult_result) <<< 17);
                    
                    // Tercer bloque: bits 50:34 de a (sin signo)
                    a_block <= {1'b0, a_reg[50:34]};
                    b_block <= b_reg;
                    
                    state   <= CYCLE3;
                end
                
                CYCLE3: begin
                    // Sumar producto del tercer bloque desplazado 34 bits
                    partial <= partial + ($signed(mult_result) <<< 34);
                    
                    // Cuarto bloque: bits 63:51 de a con extensión de signo
                    a_block <= {{5{a_reg[63]}}, a_reg[63:51]};
                    b_block <= b_reg;
                    
                    state   <= CYCLE4;
                end
                
                CYCLE4: begin
                    // Sumar producto del cuarto bloque desplazado 51 bits
                    result  <= partial + ($signed(mult_result) <<< 51);
                    done    <= 1'b1;   // operación terminada
                    state   <= IDLE;   // volver a esperar
                end
                
                default: begin
                    state <= IDLE;
                end
            endcase
        end
    end

endmodule