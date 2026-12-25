/* modulo_unsigned: CCE's 06008BB8-06008C8F
 * The compiler's helper for what an unsigned divide leaves: r0 = r1 mod r0. */
    .global modulo_unsigned
modulo_unsigned:
    tst r0, r0
    bt .L_06008C58
    mov.l r3, @-r15
    mov #0x0, r3
    mov.l r4, @-r15
    mov r0, r4
    div0u
    rotcl r1
    div1 r4, r3
    rotcl r1
    div1 r4, r3
    rotcl r1
    div1 r4, r3
    rotcl r1
    div1 r4, r3
    rotcl r1
    div1 r4, r3
    rotcl r1
    div1 r4, r3
    rotcl r1
    div1 r4, r3
    rotcl r1
    div1 r4, r3
    rotcl r1
    div1 r4, r3
    rotcl r1
    div1 r4, r3
    rotcl r1
    div1 r4, r3
    rotcl r1
    div1 r4, r3
    rotcl r1
    div1 r4, r3
    rotcl r1
    div1 r4, r3
    rotcl r1
    div1 r4, r3
    rotcl r1
    div1 r4, r3
    rotcl r1
    div1 r4, r3
    rotcl r1
    div1 r4, r3
    rotcl r1
    div1 r4, r3
    rotcl r1
    div1 r4, r3
    rotcl r1
    div1 r4, r3
    rotcl r1
    div1 r4, r3
    rotcl r1
    div1 r4, r3
    rotcl r1
    div1 r4, r3
    rotcl r1
    div1 r4, r3
    rotcl r1
    div1 r4, r3
    rotcl r1
    div1 r4, r3
    rotcl r1
    div1 r4, r3
    rotcl r1
    div1 r4, r3
    rotcl r1
    div1 r4, r3
    rotcl r1
    div1 r4, r3
    rotcl r1
    div1 r4, r3
    bf .L_06008C50
    mov r3, r0
    mov.l @r15+, r4
    rts
    mov.l @r15+, r3
.L_06008C50:
    add r3, r0
    mov.l @r15+, r4
    rts
    mov.l @r15+, r3
.L_06008C58:
    mov.l r2, @-r15
    mov.l .L_math_error_06008C68, r1
    mov.l .L_pool_06008C6C, r2
    mov #0x0, r0
    mov.l r2, @r1
    rts
    mov.l @r15+, r2
    nop
    .balign 4
.L_math_error_06008C68:
    .4byte math_error
.L_pool_06008C6C:
    .4byte 0x0000044E
    .byte 0xFC, 0xFA, 0xF8, 0xF6, 0xF4, 0xF2, 0xF0, 0xEE, 0xEC, 0xEA, 0xE8, 0xE6, 0xE4, 0xE2, 0xE0, 0xDE
    .byte 0xDC, 0xDA, 0xD8, 0xD6, 0xD4, 0xD2, 0xD0, 0xCE
    /* Where modulo_unsigned jumps to, by the shift. */
modulo_unsigned_steps:
    .byte 0x00, 0x0C, 0x22, 0x36, 0x48, 0x58, 0x66, 0x72
