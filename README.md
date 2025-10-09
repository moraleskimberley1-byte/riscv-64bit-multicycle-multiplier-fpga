# Proyecto 1 — Arquitectura de Computadoras

Este proyecto tiene dos problemas principales:

---

## Problema 1
   - Implementación de un microprocesador RISC-V con al menos el ISA RISC-V I32. En este caso el PicoRV32
   - Desarrollar un programa que realice alguna operación matemática, acorde con la unidad especial.
     En este caso: Multiplicación de matrices: en matrices de al menos 64 × 64.

## Credits and License

This project integrates the **PicoRV32** RISC-V core developed by **Claire Xenia Wolf** (YosysHQ).  
No modifications have been made to the copyright header or licensing terms of the original file.

> **Copyright (C) 2015 Claire Xenia Wolf <claire@yosyshq.com>**  
> Permission to use, copy, modify, and/or distribute this software for any purpose with or without fee is hereby granted, provided that the above copyright notice and this permission notice appear in all copies.  
> The software is provided “as is”, without warranty of any kind.

For the official repository and documentation, visit  
[https://github.com/YosysHQ/picorv32](https://github.com/YosysHQ/picorv32).


## **NOTA**
   A la hora de compilar el codigo en C de la multiplicación de matrices se tuvieron varios inconvenientes relacionados 
   a la forma, direccionamiento y formato en la que se ejecutaban los comandos del riscv32-unknown-elf-gcc para compilar el 
   .hex que lee el testbench, a continuación se enumeran los pasos que se siguieron para convertir el archivo en C a .hex para 
   facilitar su reproducibilidad.
   Antes de enumerar los pasos, para conocimiento general, se creó un crt0.S de inicialización para limpiar .bss y llamar a main()
   y también se implementó un riscv.ld para inicializar direcciones, el pc y dar formato con el toolchain.

## **PARA CREAR EL .hex**
1. Antes de ejecutar los comandos, asegúrese de tener en la misma carpeta:
   - `crt0.S` → Código de inicialización (limpia .bss y llama a `main`)
   - `riscv.ld` → Script de enlace (define secciones y direcciones de memoria)
   - `matrixMUL.c` → Programa en C (multiplicación de matrices)
   - Toolchain RISC-V instalada (por ejemplo: `riscv64-unknown-elf-gcc`)

2. **Ejecutar los comandos**
   En la ubicación de la carpeta donde se descargaron los archivos

   ```bash
   # Compilar el código C a ELF
   riscv64-unknown-elf-gcc -Os -march=rv32im -mabi=ilp32 \
  -nostdlib -nostartfiles -ffreestanding -fno-pic \
  -Wl,-T,riscv.ld crt0.S matrixMUL.c -o program.elf

   # Convertir el archivo ELF a formato binario
   riscv64-unknown-elf-objcopy -O binary program.elf program.bin

   # Generar el archivo hexadecimal (.hex) que carga el testbench
   hexdump -v -e '1/4 "%08x\n"' program.bin > firmware.hex

   # El archivo firmware.hex generado debe colocarse en la ruta que el testbench espera:
   cd .../"proyectname".sim/sim_1/behav/xsim/firmware/firmware.hex

## **Ejecución paso a paso**
1. **Descargar los archivos**
   - picorv32.v
   - testbench.v
   - Asegurarse que los siguientes pertencezcan a la carpeta /"proyectname".sim/sim1/behav/xsim/firmware
      - firmware.hex

   **NOTA**
   El testbench.v lee en esa carpeta mencionada el archivo firmware.hex, entonces el archivo en hexadecimal que desee 
   procesarse debe llamarse así.

2. **En vivado**
   -Crear proyecto en vivado
   -Cargar el picorv32.v como design source.
   -Cargar el testbench.v como simulation source -> marcar como top.

3. **Correr la simulación**
   -En flow Navigator, Simulation:
   ->Run Simulation
      ->Run Behavioral Simulation
   
   -Cuando se haga la behavioral simulation:
   -> Ejecutar en la consola TCL -> run all.
---

## Problema 2
- Implementación de un **multiplicador multiciclo de 64 bits** en Verilog.  
- Latencia máxima de 5 ciclos.  
- Frecuencia objetivo: 100 MHz en FPGA.  
- Validación con testbenches.  

### **Ejecución paso a paso**
1. **Descargar los archivos**  
   - Obtener los archivos:  
     - `multiplier_multicycle_4c.v`  
     - `tb_mul_multiciclo.v`  
   - Asegurarse de que ambos estén en la misma carpeta de trabajo.  

2. **Abrir Vivado**  
   - Iniciar **Vivado Design Suite**.  

3. **Crear un nuevo proyecto**  
   - Seleccionar **Create Project → RTL Project**.  
   - Asignar un nombre y una ruta al proyecto.  
   - En el asistente de creación, agregar las fuentes:  
     - **`multiplier_multicycle_4c.v`** → marcar como **Design Source**.  
     - **`tb_mul_multiciclo.v`** → marcar como **Simulation Source** 

4. **Ejecutar la simulación**  
   - En el panel izquierdo (**Flow Navigator**), seleccionar:  
     **Simulation → Run Simulation → Run Behavioral Simulation**.  

5. **Visualizar resultados**  
   - En la consola de Vivado se mostrarán las pruebas ejecutadas por el testbench.  
   - Vivado abrirá automáticamente la ventana **Waveform**, donde se pueden observar las señales del multiplicador durante los 5 ciclos de latencia.  

---

## Integrantes
- Kimberley Morales  
- Angie Hernández  
- Gonzalo Alpízar  
- Nicole Corrales  

---
