    .section .text
    .globl _start
    .globl _exit

_start:
    # Configurar el stack pointer (definido en riscv.ld)
    la sp, __stack

    # Inicializar la sección .bss a cero
    la a0, __bss_start     # inicio de .bss
    la a1, _end            # fin de .bss
    li a2, 0               # valor cero

bss_loop:
    bge a0, a1, bss_done
    sw a2, 0(a0)
    addi a0, a0, 4
    j bss_loop
bss_done:

    # Llamar a main()
    call main

_exit:
    # Si main retorna, escribir en 0x20000000
    li t0, 0x20000000
    li t1, 123456789
    sw t1, 0(t0)

    # Hacer trap para terminar la simulación
    ebreak
