/* unused_divide_int: CCE's 06030404-06030423
 * r0 = r1 = r1 / r0, whole numbers, interrupts masked. */
    .global unused_divide_int
unused_divide_int:
    mov.l r3, @-r15
    mov #-0x10, r3
    stc.l sr, @-r15
    extu.b r3, r3
    ldc r3, sr
    mov.l .L_pool_06030448, r3
    mov.l r0, @r3
    nop
    mov.l r1, @(4, r3)
    nop
    mov.l @(20, r3), r0
    nop
    ldc.l @r15+, sr
    mov.l @r15+, r3
    rts
    mov r0, r1
