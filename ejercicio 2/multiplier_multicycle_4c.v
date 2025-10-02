module multiplier_multicycle_4c (
    input wire clk,                    // reloj de 100 MHz
    input wire rst,                    // reset sincrono
    input wire start,                  // senal de inicio
    input wire signed [63:0] a,        // multiplicando
    input wire signed [63:0] b,        // multiplicador 
    output reg signed [127:0] result,  // resultado final
    output reg done                    // indica cuando esta listo
);

    //-------------------
    // Estados de la FSM (maximo 5 ciclos)
    //-------------------
    localparam IDLE   = 3'b000;
    localparam CYCLE1 = 3'b001;
    localparam CYCLE2 = 3'b010;
    localparam CYCLE3 = 3'b011;
    localparam CYCLE4 = 3'b100;
    
    reg [2:0] state;
    
    //-------------------
    // Registros internos 
    //-------------------
    reg signed [63:0] a_reg, b_reg;
    reg signed [127:0] partial;
    
    //-------------------
    // Senales para multiplicadores DSP
    // Xilinx DSP48E1/E2 soporta multiplicaciones de hasta 25x18 bits
    // Usaremos bloques de 17 bits con signo para aprovechar DSPs
    //-------------------
    reg signed [17:0] a_block;
    reg signed [63:0] b_block;
    wire signed [81:0] mult_result;  // 18 bits x 64 bits = 82 bits
    
    // Multiplicacion usando DSP - se sintetizara en DSP48
    // Atributos para forzar el uso de DSP en Xilinx
    (* use_dsp = "yes" *) 
    assign mult_result = a_block * b_block;
    
    //--------------------------------
    // Maquina de estados (latencia maxima: 5 ciclos)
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
                        
                        // Preparar primer bloque (bits 16:0 de 'a' sin extension de signo)
                        // Es unsigned porque los bloques superiores manejan el signo
                        a_block <= { 1'b0, a[16:0] };  // 18 bits unsigned
                        b_block <= b;
                        
                        state   <= CYCLE1;
                    end
                end
                
                CYCLE1: begin
                    // Acumular resultado del primer bloque (a[16:0] * b)
                    partial <= $signed(mult_result);
                    
                    // Preparar segundo bloque (bits 33:17 de 'a') - unsigned
                    a_block <= { 1'b0, a_reg[33:17] };
                    b_block <= b_reg;
                    
                    state   <= CYCLE2;
                end
                
                CYCLE2: begin
                    // Acumular segundo bloque desplazado 17 bits
                    partial <= partial + ($signed(mult_result) <<< 17);
                    
                    // Preparar tercer bloque (bits 50:34 de 'a') - unsigned
                    a_block <= { 1'b0, a_reg[50:34] };
                    b_block <= b_reg;
                    
                    state   <= CYCLE3;
                end
                
                CYCLE3: begin
                    // Acumular tercer bloque desplazado 34 bits
                    partial <= partial + ($signed(mult_result) <<< 34);
                    
                    // Preparar cuarto bloque (bits 63:51 de 'a') - CON extension de signo
                    // Este bloque SI lleva el signo de 'a'
                    a_block <= { {5{a_reg[63]}}, a_reg[63:51] };
                    b_block <= b_reg;
                    
                    state   <= CYCLE4;
                end
                
                CYCLE4: begin
                    // Acumular cuarto bloque desplazado 51 bits (este tiene el signo)
                    result  <= partial + ($signed(mult_result) <<< 51);
                    done    <= 1'b1;
                    
                    state   <= IDLE;
                end
                
                default: begin
                    state <= IDLE;
                end
            endcase
        end
    end

endmodule