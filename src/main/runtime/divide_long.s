/* divide_long: CCE's 06008A5C-06008B0F
 * The compiler's helper for a signed divide: r0 = r1 / r0. Dividing by 0 gives 0 and sets
 * math_error. */
    .global divide_long
divide_long:
    tst r0, r0
    mov.l r2, @-r15
    bt .L_06008AFA
    mov.l r3, @-r15
    mov #0x0, r2
    div0s r2, r1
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
    rotcl r1
    addc r2, r1
    mov r1, r0
    mov.l @r15+, r3
    rts
    mov.l @r15+, r2
.L_06008AFA:
    mov.l .L_math_error_06008B08, r1
    mov.l .L_pool_06008B0C, r2
    mov #0x0, r0
    mov.l r2, @r1
    rts
    mov.l @r15+, r2
    nop
    .balign 4
.L_math_error_06008B08:
    .4byte math_error
.L_pool_06008B0C:
    .4byte 0x0000044E
