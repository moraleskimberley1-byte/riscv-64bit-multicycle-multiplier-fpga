# Proyecto 2 – Arquitectura de Computadores  
## Unidad Especial: Multiplicador Multiciclo de 64 bits

Este repositorio contiene la implementación e integración de la **Unidad Especial de Multiplicación Multiciclo (64 bits)** desarrollada para el Proyecto 2 del curso Arquitectura de Computadores I (II semestre 2025).  

La unidad funciona en **5 ciclos**, es sintetizable y fue integrada dentro del procesador RISC-V utilizado previamente, evaluando métricas de rendimiento, recursos y frecuencia máxima en FPGA.

---

## Objetivo General
Desarrollar, integrar y analizar una unidad de multiplicación multiciclo en arquitectura RISC-V, con compatibilidad a 64 bits y evaluaciones de desempeño en hardware real.

---

# Problema 1 – Integración con el RISC-V propuesto

El Problema 1 consistió en:

- tomar como base el procesador provisto por el **Ing. Allan Navarro**
- integrar la unidad especial
- extender la compatibilidad a secuencial
- garantizar la síntesis completa

El resultado final es una versión funcional, operativa, y ejecutable dentro del pipeline del procesador, capaz de realizar multiplicación hardware utilizando la unidad de 64 bits.

---

# Problema 2 – Mejora, síntesis en KV260 y métricas

En el Problema 2 se desarrolló la ruta de mejora sobre nuestra unidad especial, enfocada en desempeño real en FPGA.  

Las mejoras realizadas fueron:

### ✔ síntesis completa en plataforma AMD Kria KV260
- implementación física en FPGA
- validación fuera de simulación
- verificación de timings reales

### ✔ extracción de métricas de interés:
- **utilización de recursos**
    - LUTs
    - FF
    - DSP
    - BRAM
- **frecuencia máxima alcanzable**
- **potencia estimada**
- **latencia final del multiplicador**
- **análisis post-implementation y post-route**

### ✔ comparación con baseline
- implementación original
- implementación integrada
- análisis previo vs final

Estas métricas son fundamentales para argumentar la eficiencia del diseño, su escalabilidad y su capacidad de ser utilizado en procesadores especializados o diseños RISC-V personalizados.

---

## ⚙ Arquitectura del Multiplicador
| Característica | Valor |
|---|---|
| Operandos | 64 bits |
| Latencia | 5 ciclos |
| Arquitectura | Multiciclo |
| Tecnología | RTL (Verilog) |

---

## Resultados incluidos en repositorio
- power estimation report
- utilization report
- timing report
- post-synthesis clock frequency
- implementación final en **Kria KV260**

---

## 📌 Contenido del repositorio
