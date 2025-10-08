    .text
    .globl start
start:
    li t0, 0x20000000    # dirección especial
    li t1, 123456789     # valor de test
    sw t1, 0(t0)         # almacenar en memoria-mapeada
    ebreak               # generar trap para que TB termine
