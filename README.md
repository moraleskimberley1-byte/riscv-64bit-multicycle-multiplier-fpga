# Proyecto 1 — Arquitectura de Computadoras (II-2025)

**Entrega:** 22/Ago/2025  
**Curso:** Arq. de Computadoras I (ITCR)  
**Profesor:** M.Sc. Luis G. León-Vega  

Este repositorio contiene las soluciones al **Problema 1 (procesador RISC-V básico)** y al **Problema 2 (unidad especial: multiplicador multiciclo de 64 bits)**.  
La integración entre ambos problemas no forma parte de este proyecto, sino de entregas posteriores.

---

## 📂 Estructura del repositorio

```
.
├── problema1_riscv/
│   ├── rtl/        # Verilog del procesador base
│   ├── tb/         # Testbenches
│   ├── sw/         # Programas de prueba en C/ASM
│   ├── scripts/    # TCL/Makefiles para simular y sintetizar
│   └── docs/       # Notas técnicas y observaciones
├── problema2_mul64_mc/
│   ├── rtl/        # Verilog del multiplicador multiciclo 64x64
│   ├── tb/         # Testbenches dirigidos y aleatorios
│   ├── scripts/    # Scripts de simulación y síntesis
│   ├── constr/     # Constraints XDC (100 MHz)
│   └── docs/       # Informe corto de diseño
└── README.md
```

---

# ⚙️ Problema 1 — Implementación base RISC-V

### Objetivo
Diseñar e implementar un procesador RISC-V **RV32I** capaz de ejecutar programas de cómputo intensivo, como multiplicación de matrices 64×64 o SAXPY en vectores grandes.  

### Entregables
- Procesador RISC-V funcional (Verilog).  
- Memorias de programa/datos.  
- Testbenches y programas de prueba.  
- Scripts para simulación/síntesis.  

### Ejemplo de uso
```bash
# Simulación del procesador
cd problema1_riscv/scripts
vivado -mode batch -source sim_riscv.tcl

# Compilar programas de prueba
cd ../sw
make all
```

---

# ✳️ Problema 2 — Multiplicador multiciclo de 64 bits

### Especificaciones
- **Operación**: `64 bits × 64 bits → 128 bits`  
- **Latencia**: ≤ 5 ciclos  
- **Frecuencia objetivo**: 100 MHz en FPGA AMD  
- **Recursos**: usar DSP slices cuando sea posible  
- **Integración futura**: conectarse al pipeline de 5 etapas del procesador RISC-V  

### Interfaz propuesta
```verilog
module mult64_mc (
    input  wire         clk,
    input  wire         rst,
    input  wire         start,
    input  wire [63:0]  a,
    input  wire [63:0]  b,
    input  wire         op_signed,
    output wire         busy,
    output reg  [127:0] result,
    output reg          done
);
```

- `start`: inicia la operación si `busy=0`.  
- `busy`: se mantiene en 1 mientras la unidad trabaja.  
- `done`: pulso de 1 ciclo cuando `result` es válido.  

### Estrategia interna
- FSM con estados: `IDLE → PREP → MULk → DONE`.  
- Algoritmo posible: Booth radix-4 o acumulación parcial en DSPs.  
- Registros para entradas y salidas, garantizando temporización a 100 MHz.  

### Testbench
Casos mínimos a cubrir:
1. `0×X`, `1×X`, `-1×X`  
2. Máximos y mínimos de 64 bits  
3. Potencias de 2  
4. Números aleatorios con semilla fija  
5. Validación del handshake (`start`, `busy`, `done`)  

### Ejemplo de simulación
```bash
# Simulación en Vivado
cd problema2_mul64_mc/scripts
vivado -mode batch -source sim_mul64_mc.tcl

# Síntesis
vivado -mode batch -source synth_mul64_mc.tcl
```

---

## ✅ Conclusiones
- Se construyó un procesador RISC-V base y un módulo de multiplicación multiciclo independiente.  
- Se validó el diseño mediante **testbenches** dirigidos y pseudoaleatorios.  
- El multiplicador cumple las restricciones de **latencia ≤ 5 ciclos** y **frecuencia de 100 MHz**.  
- Los scripts aseguran **reproducibilidad** en simulación y síntesis.  

---
