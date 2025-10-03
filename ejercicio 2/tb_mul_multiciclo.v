`timescale 1ns / 1ps

module tb_multiplier_multicycle_4c;

    // Parámetros del testbench
    parameter CLK_PERIOD = 10; // fija el periodo en 10 ns, equivalente a 100 MHz
    parameter SIM_TIME = 100000; // límite de tiempo de simulación en ns
    
    // Señales del DUT (device under test)
    reg clk; //reloj de simulacion
    reg rst;
    reg start;// pulso para iniciar la multiplicación
    
    //se usa signed para mantener los signos y se asegura de que se haga complemento a 2
    reg signed [63:0] a;
    reg signed [63:0] b;
    wire signed [127:0] result; //resultado
    wire done; //bandera del DUT indicando que ya está listo el resultado
    
    
    // Variables internas para verificación y seguimiento de las pruebas
    reg signed [127:0] expected;  // Variable de referencia donde se calcula internamente el resultado (a*b)
                                 //usa la aritmetica de verilog para hacerlo, es global para que aparezca en waveform
                                 
    integer test_num;           //contador de cada prueba que se ejecuta
    
    integer errors;             //contador de errores que se encuentran en la simmulación
    
    integer cycle_count;        //contador de ciclos de reloj usados para medir la latencia del multiplicador
                                //se resetea cuando se da start y se incrementa en cada flanco de clk hasta que done=1
    
    // Inicialización de expected para evitar valor invalido en waveform
    initial begin
        expected = 128'sd0; //inicializa expected en 0 decimal con signo
    end
    
    // Instancia del módulo a probar (conecta las señales del DUT a las del testbench)
    multiplier_multicycle_4c dut (
        .clk(clk),
        .rst(rst),
        .start(start),
        .a(a),
        .b(b),
        .result(result),
        .done(done)
    );
    
    // Generación del reloj (100 MHz)
    initial begin                               //se usa una sola vez en la simulación 
        clk = 0;                                //inicializa el reloj en bajo(0)
        forever #(CLK_PERIOD/2) clk = ~clk;     //esto hace que cada 5 ns invierta el valor del reloj
    end
    
    // Contador de ciclos para verificar latencia
    always @(posedge clk) begin //este se ejecuta en cada flanco alto del reloj
        if (start)              //cuando se da start el contador se reinicia en 1 
            cycle_count <= 1;
        else if (!done && cycle_count > 0) //mientras done no haya terminado y el contador este activo, 
            cycle_count <= cycle_count + 1;//cuenta cada ciclo
    end
    
    // Tarea para realizar una multiplicación
    task test_multiply;     //declara una tarea que es reusable (parece funcion)
        input signed [63:0] val_a;
        input signed [63:0] val_b;
        reg signed [127:0] local_expected;  // Variable interna de la tarea, que calcula el valor que deberia dar el resultado
        integer local_cycles;       //variable local de la tarea para contar los ciclos
        begin
            test_num = test_num + 1; //contador de pruebas
            local_expected = val_a * val_b; //calcula el valor esperado
            
            // pasa el valor a la variable global del valor esperado para waveform
            expected = local_expected;
            
            //impresion en consola del numero de prueba, valor a, valor b, y valor esperado
            $display("\n=== Test %0d ===", test_num);
            $display("A = %0d (0x%h)", val_a, val_a);
            $display("B = %0d (0x%h)", val_b, val_b);
            $display("Esperado = %0d", local_expected);
            
            // Aplicar entradas al dut
            a = val_a;
            b = val_b;
            //se pone en 1, espera un flanco positivo de clk, y lo baja. 
            //esto sincroniza el arranque con el reloj y evita los bugs
            start = 1;
            @(posedge clk);
            start = 0;
            
            // Espera el flanco positivo de done y asi detecta el momento exacto en que DUT termina
            //copia el contador de ciclos en la variable local de contador de ciclos
            //espera un ciclo extra de reloj para que result este estable en el waveform
            @(posedge done);
            local_cycles = cycle_count;
            @(posedge clk);
            
            // Verificar resultado y latencia
            //imprime en consola el resultado obtenido y los ciclos que duró
            $display("Obtenido = %0d", result);
            $display("Latencia = %0d ciclos", local_cycles);
            
            //umbral de latencia para verificar que no se exceda de los 5 ciclos
            if (local_cycles > 5) begin
                $display("WARNING: Latencia excede 5 ciclos");
                errors = errors + 1;
            end
            
            //imprime en consola si salio bien el resultado y si no entonces muestra por cuanta diefrencia no
            if (result === local_expected) begin
                $display("PASS");
            end else begin
                $display("FAIL - Diferencia: %0d", result - local_expected);
                errors = errors + 1;
            end
            
            //limpiar expected después del test
            // expected = 128'sd0;
        end
    endtask
    
    // Secuencia de pruebas
    initial begin
        // Inicialización para evitar estados invalidos
        rst = 1;
        start = 0;
        a = 0;
        b = 0;
        test_num = 0;
        errors = 0;
        cycle_count = 0;
        
        //imprime en consola un enunciado
        $display("========================================");
        $display("  Test Multiplicador DSP Xilinx 64-bit");
        $display("  Frecuencia: 100 MHz");
        $display("  Latencia maxima: 5 ciclos");
        $display("========================================");
        
        //mantiene reset activo unos ciclos para asegurar que todos los registros internos se inicialicen
        repeat(3) @(posedge clk);
        
        //Desactiva reset y espera un par de ciclos extras para que el DUT entre a IDLE estable antes de iniciar pruebas
        rst = 0;                    
        repeat(2) @(posedge clk);
        
        //lamadas a la tarea
// --------------------Casos de prueba básicos-----------------------------
        test_multiply(64'd5, 64'd3);
        test_multiply(64'd0, 64'd12345);
        test_multiply(64'd1, 64'd999999);
        
// ------------------------Números negativos---------------------------------
        test_multiply(-64'd10, 64'd5);
        test_multiply(64'd10, -64'd5);
        test_multiply(-64'd7, -64'd8);
        //importante para verificar lo de complemento a 2 y manejo de signo
        
// ---------------------Potencias de 2---------------------------------------
        test_multiply(64'd256, 64'd128);
        test_multiply(64'd1024, 64'd2048);
        //importante para detectar errores de shift
        
// ---------------------Números grandes---------------------------------------
        test_multiply(64'h00000000FFFFFFFF, 64'd2);
        test_multiply(64'hFFFFFFFFFFFFFFFF, 64'd1);
        test_multiply(64'h7FFFFFFFFFFFFFFF, 64'd2);
        //sirve para verificar que no haya errores de carry cuando se multiplican 
        //números que están justo al límite de 32 bits.
        
// -----------------------Casos extremos---------------------------------------
        //Prueba el valor más alto positivo con un número grande, para confirmar que 
        //la multiplicación a 128 bits refleja correctamente un resultado
        test_multiply(64'h7FFFFFFFFFFFFFFF, 64'h000000000000FFFF);
        
        //deberia dar el mismo numero
        test_multiply(-64'sd9223372036854775808, 64'd1); 
        
        //verifica la aritmética de signo (dos negativos da positivo)
        test_multiply(-64'sd1, -64'sd1);
        
// ----------------------Valores mixtos---------------------------------------
        test_multiply(64'h0000123456789ABC, 64'h000000000000FFFF);
        test_multiply(64'd123456789, 64'd987654321);
        test_multiply(64'h123456789ABCDEF0, 64'hFEDCBA9876543210);
        //Mezcla de patrones y magnitudes variadas
        //Esto prueba el manejo de grandes magnitudes mixtas en complemento a dos
        
// -----------------Operaciones consecutivas---------------------------------
        $display("\n--- Operaciones consecutivas ---");
        test_multiply(64'd100, 64'd200);
        test_multiply(64'd300, 64'd400);
        test_multiply(64'd500, 64'd600);
        
        //prueba la capacidad del DUT para procesar back-to-back operaciones 
        //al terminar una multiplicación y arrancar otra de una vez
        // Esto asegura que la logica que tenemos regrese a IDLE correctamente
        // y que no se mezclen operandos entre operaciones
// ---------------------Casos de borde--------------------------------------
        //solo para aplicar una negación y que el numero se ponga negativo
        test_multiply(64'h0001FFFF, 64'hFFFFFFFFFFFFFFFF);
        
        //asegura que el multiplicador maneja correctamente la operación y que 
        //el resultado completo se refleja en los 128 bits de salida,
        //sin que se dejen botados bits intermedios ni se recorte el valor
        test_multiply(64'h0003FFFE0000, 64'd12345);
        
        // Resumen final en consola
        $display("\n========================================");
        $display("  RESUMEN DE PRUEBAS");
        $display("========================================");
        $display("Total de pruebas: %0d", test_num);
        $display("Errores: %0d", errors);
        if (errors == 0) begin
            $display("TODAS LAS PRUEBAS PASARON");
            $display("Latencia <= 5 ciclos cumplida");
            $display("Listo para sintesis en Vivado");
        end else begin
            $display("ALGUNAS PRUEBAS FALLARON");
        end
        $display("========================================\n");
        
        // Finalizar simulación con tiempo suficiente
        #500;
        $finish;
    end
    
    // Generación de archivo VCD para visualización waveform
    initial begin
        $dumpfile("multiplier_dsp_tb.vcd");
        $dumpvars(0, tb_multiplier_multicycle_4c);
    end
    
    // Timeout de seguridad
    initial begin
        #500000; // 500 us - tiempo suficiente para todos los tests
        $display("\nERROR: Timeout - la simulacion tardo demasiado");
        $finish;
    end

endmodule