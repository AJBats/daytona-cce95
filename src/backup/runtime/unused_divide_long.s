/* unused_divide_long: CCE's 06035298-0603535F
 * The compiler's helper for a signed divide: r0 = r1 / r0. Dividing by 0 gives 0 and sets the error
 * number. */
    .global unused_divide_long
unused_divide_long:
    tst r0, r0
    mov.l r2, @-r15
    bt .L_0603534A
    mov.l r3, @-r15
    mov #0x0, r2
    mov.l r4, @-r15
    div0s r2, r1
    movt r4
    subc r3, r3
    subc r2, r1
    div0s r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    rotcl r1
    div1 r0, r3
    div0s r2, r3
    movt r2
    xor r4, r2
    rotcr r2
    bf .L_0603533E
    div0s r0, r3
    shar r3
    div1 r0, r3
.L_0603533E:
    add r4, r3
    mov r3, r0
    mov.l @r15+, r4
    mov.l @r15+, r3
    rts
    mov.l @r15+, r2
.L_0603534A:
    mov.l .L_pool_06035358, r1
    mov.l .L_pool_0603535C, r2
    mov #0x0, r0
    mov.l r2, @r1
    rts
    mov.l @r15+, r2
    nop
    .balign 4
.L_pool_06035358:
    .4byte main_math_error
.L_pool_0603535C:
    .4byte 0x0000044E
