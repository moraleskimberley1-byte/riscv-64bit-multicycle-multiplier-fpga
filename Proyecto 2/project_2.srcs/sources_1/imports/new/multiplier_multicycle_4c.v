`ifndef MULTIPLIER_MULTICYCLE_4C_V
`define MULTIPLIER_MULTICYCLE_4C_V

module multiplier_multicycle_4c (
    input wire clk,                    // reloj de 100 MHz, según lo solicitado en el proyecto
    input wire rst,                    // reset sincrono
    input wire start,                  // senal de inicio, acá arranca la operación
    input wire signed [63:0] a,        // multiplicando (define los operendos ambos con signo)
    input wire signed [63:0] b,        // multiplicador 
    output reg signed [127:0] result,  // resultado final (128 bits)
    output reg done                    // indica cuando esta listo
);

    //-------------------
    // Estados de la FSM (maximo 5 ciclos)
    //-------------------
    localparam IDLE   = 3'b000;   //IDLE: espera a que llegue start
    localparam CYCLE1 = 3'b001;   //CYCLE1: procesa los 17 bits menos significativos de a
    localparam CYCLE2 = 3'b010;   //CYCLE2: procesa los bits 33:17 (17 bits) -> es así cant_bits =33−17+1=17.
    localparam CYCLE3 = 3'b011;   //CYCLE3: procesa los bits 50:34 (17 bits)
    localparam CYCLE4 = 3'b100;   //CYCLE4: procesa los bits 63:51 (13 bits) con extensión de signo
    
    reg [2:0] state;
    
    //-------------------
    // Registros internos 
    //-------------------
    reg signed [63:0] a_reg, b_reg;  //a_reg, b_reg: operandos almacenados
    reg signed [127:0] partial;      //partial: acumulador parcial (128 bits)
    
    //---------------------------------------------------------------
    // Senales para multiplicadores DSP
    // Xilinx DSP48E1/E2 soporta multiplicaciones de hasta 25x18 bits
    // Usaremos bloques de 17 bits con signo para aprovechar DSPs
    //---------------------------------------------------------------
    reg signed [17:0] a_block;         //a_block: fragmento de a de hasta 18 bits 
    reg signed [63:0] b_block;         //b_block: copia de b (64 bits)
    wire signed [81:0] mult_result;    //mult_result: salida del multiplicador DSP (a_block * b_block, 82 bits).
    
    // Multiplicacion usando DSP - se sintetizara en DSP48
    // Atributos para forzar el uso de DSP en Xilinx
    // Multiplica a_block (18 bits) x b_block (64 bits) = mult_result (82 bits)
    // Se fuerza a usar un bloque DSP48 con (* use_dsp = "yes" *) para optimizar en FPGA
    
    (* use_dsp = "yes" *) 
    assign mult_result = a_block * b_block;
    
    //--------------------------------
    // Maquina de estados (latencia maxima: 5 ciclos)
    //--------------------------------
    always @(posedge clk) begin         // Lógica secuencial, se evalúa en cada flanco positivo del reloj
        if (rst) begin                  // Si se activa el reset síncrono
            state   <= IDLE;            // Volver al estado inicial
            a_reg   <= 64'sd0;          // Borrar operando A          
            b_reg   <= 64'sd0;          // Borrar operando B
            partial <= 128'sd0;         // Limpiar acumulador parcial
            result  <= 128'sd0;         // Limpiar resultado final
            done    <= 1'b0;            // Señal de "listo" apagada
            a_block <= 18'sd0;          // Bloque de A en cero
            b_block <= 64'sd0;          // Bloque de B en cero
        end else begin                  // Si no hay reset, trabajar según el estado actual
            case (state)                
                IDLE: begin             // Estado de espera
                    done <= 1'b0;       // "done" siempre en cero mientras se espera
                    if (start) begin    // Si llega señal de inicio
                   // Cargar operandos
                        a_reg   <= a;   // Cargar operando A en registro interno
                        b_reg   <= b;   // Cargar operando B en registro interno
                        partial <= 128'sd0;    // Inicializar acumulador parcial en cero
                        
                        // Preparar primer bloque (bits 16:0 de 'a' sin extension de signo)
                        // Es unsigned porque los bloques superiores manejan el signo

                        a_block <= { 1'b0, a[16:0] };  // 18 bits unsigned
                        b_block <= b;                  // Copiar operando B completo en b_block
                        
                        state   <= CYCLE1;             // Avanzar al siguiente estado
                    end
                end
                
                CYCLE1: begin
                    // Guardar en 'partial' el resultado del primer bloque (a[16:0] * b)
                    partial <= $signed(mult_result);
                    
                  // Preparar segundo bloque: bits 33:17 de 'a', extendidos a 18 bits sin signo
                    a_block <= { 1'b0, a_reg[33:17] };
                    b_block <= b_reg;     // Mantener el mismo 'b'
                    
                    state   <= CYCLE2;    // Avanzar al siguiente estado
                end
                
                CYCLE2: begin 
                    
                    // Sumar a 'partial' el producto del segundo bloque,
                    // desplazado 17 bits hacia la izquierda
                    partial <= partial + ($signed(mult_result) <<< 17);
                    
                    // Preparar tercer bloque (bits 50:34 de 'a') - sin signo
                    a_block <= { 1'b0, a_reg[50:34] };
                    b_block <= b_reg;
                    
                    state   <= CYCLE3;
                end
                
                CYCLE3: begin
                    // Sumar a 'partial' el producto del tercer bloque,
                    // desplazado 34 bits hacia la izquierda
                    partial <= partial + ($signed(mult_result) <<< 34);
                    
                     // Preparar cuarto bloque: bits 63:51 de 'a' con extensión de signo
                    // Este bloque SI lleva el signo de 'a'
                    a_block <= { {5{a_reg[63]}}, a_reg[63:51] };
                    b_block <= b_reg;
                    
                    state   <= CYCLE4;
                end
                
                CYCLE4: begin
                // Sumar a 'partial' el producto del cuarto bloque,
                // desplazado 51 bits hacia la izquierda (con signo)
                    
                    result  <= partial + ($signed(mult_result) <<< 51);
                    done    <= 1'b1;    // Señal de operación terminada
                    
                    state   <= IDLE;    // Volver al estado inicial
                end
                
                default: begin
                    state <= IDLE;      // Estado seguro por defecto
                end
            endcase
        end
    end

endmodule

`endif // MULTIPLIER_MULTICYCLE_4C_V
