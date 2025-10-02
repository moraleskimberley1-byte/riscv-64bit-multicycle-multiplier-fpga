`timescale 1ns / 1ps

module tb_multiplier_multicycle_4c;

    // Parámetros del testbench
    parameter CLK_PERIOD = 10; // 100 MHz (requerimiento: 100 MHz)
    parameter SIM_TIME = 100000; // Tiempo total de simulacion en ns
    
    // Señales del DUT
    reg clk;
    reg rst;
    reg start;
    reg signed [63:0] a;
    reg signed [63:0] b;
    wire signed [127:0] result;
    wire done;
    
    // Variables para verificación
    reg signed [127:0] expected;  // Variable global para visualizar en waveform
    integer test_num;
    integer errors;
    integer cycle_count;
    
    // Inicialización de expected para evitar X en waveform
    initial begin
        expected = 128'sd0;
    end
    
    // Instancia del módulo a probar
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
    initial begin
        clk = 0;
        forever #(CLK_PERIOD/2) clk = ~clk;
    end
    
    // Contador de ciclos para verificar latencia
    always @(posedge clk) begin
        if (start)
            cycle_count <= 1;
        else if (!done && cycle_count > 0)
            cycle_count <= cycle_count + 1;
    end
    
    // Tarea para realizar una multiplicación
    task test_multiply;
        input signed [63:0] val_a;
        input signed [63:0] val_b;
        reg signed [127:0] local_expected;  // Variable local para cálculo
        integer local_cycles;
        begin
            test_num = test_num + 1;
            local_expected = val_a * val_b;
            
            // Publicar en variable global para waveform
            expected = local_expected;
            
            $display("\n=== Test %0d ===", test_num);
            $display("A = %0d (0x%h)", val_a, val_a);
            $display("B = %0d (0x%h)", val_b, val_b);
            $display("Esperado = %0d", local_expected);
            
            // Aplicar entradas
            a = val_a;
            b = val_b;
            start = 1;
            @(posedge clk);
            start = 0;
            
            // Esperar a que termine y capturar ciclos
            @(posedge done);
            local_cycles = cycle_count;
            @(posedge clk);
            
            // Verificar resultado y latencia
            $display("Obtenido = %0d", result);
            $display("Latencia = %0d ciclos", local_cycles);
            
            if (local_cycles > 5) begin
                $display("WARNING: Latencia excede 5 ciclos");
                errors = errors + 1;
            end
            
            if (result === local_expected) begin
                $display("PASS");
            end else begin
                $display("FAIL - Diferencia: %0d", result - local_expected);
                errors = errors + 1;
            end
            
            // Opcional: limpiar expected después del test
            // expected = 128'sd0;
        end
    endtask
    
    // Secuencia de pruebas
    initial begin
        // Inicialización
        rst = 1;
        start = 0;
        a = 0;
        b = 0;
        test_num = 0;
        errors = 0;
        cycle_count = 0;
        
        $display("========================================");
        $display("  Test Multiplicador DSP Xilinx 64-bit");
        $display("  Frecuencia: 100 MHz");
        $display("  Latencia maxima: 5 ciclos");
        $display("========================================");
        
        // Reset
        repeat(3) @(posedge clk);
        rst = 0;
        repeat(2) @(posedge clk);
        
        // Casos de prueba básicos
        test_multiply(64'd5, 64'd3);
        test_multiply(64'd0, 64'd12345);
        test_multiply(64'd1, 64'd999999);
        
        // Números negativos
        test_multiply(-64'd10, 64'd5);
        test_multiply(64'd10, -64'd5);
        test_multiply(-64'd7, -64'd8);
        
        // Potencias de 2
        test_multiply(64'd256, 64'd128);
        test_multiply(64'd1024, 64'd2048);
        
        // Números grandes
        test_multiply(64'h00000000FFFFFFFF, 64'd2);
        test_multiply(64'hFFFFFFFFFFFFFFFF, 64'd1);
        test_multiply(64'h7FFFFFFFFFFFFFFF, 64'd2);
        
        // Casos extremos
        test_multiply(64'h7FFFFFFFFFFFFFFF, 64'h000000000000FFFF);
        test_multiply(-64'sd9223372036854775808, 64'd1);
        test_multiply(-64'sd1, -64'sd1);
        
        // Valores mixtos
        test_multiply(64'h0000123456789ABC, 64'h000000000000FFFF);
        test_multiply(64'd123456789, 64'd987654321);
        test_multiply(64'h123456789ABCDEF0, 64'hFEDCBA9876543210);
        
        // Operaciones consecutivas
        $display("\n--- Operaciones consecutivas ---");
        test_multiply(64'd100, 64'd200);
        test_multiply(64'd300, 64'd400);
        test_multiply(64'd500, 64'd600);
        
        // Casos de borde
        test_multiply(64'h0001FFFF, 64'hFFFFFFFFFFFFFFFF);
        test_multiply(64'h0003FFFE0000, 64'd12345);
        
        // Resumen final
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
    
    // Generación de archivo VCD para visualización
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