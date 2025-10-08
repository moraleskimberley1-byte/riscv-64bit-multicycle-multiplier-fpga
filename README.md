# Proyecto 1 — Arquitectura de Computadoras

Este proyecto tiene dos problemas principales:

---

## Problema 1
- Compilación y ejecución de programas en C.  
- Uso de GCC para generar código ensamblador.  
- Enlazado con bibliotecas estáticas y dinámicas.  
- Creación de una biblioteca propia (función exponencial). 

## **Ejecución paso a paso**
1. **Descargar los archivos**
   - picorv32.v
   - testbench.v
   - Asegurarse que los siguientes pertencezcan a la carpeta /(proyectname).sim/sim1/behav/xsim/firmware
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
