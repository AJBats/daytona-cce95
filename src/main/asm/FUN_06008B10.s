/* FUN_06008B10: CCE's 06008B10-06008BB7 */
    .global FUN_06008B10
FUN_06008B10:
    tst r0, r0
    mov.l r2, @-r15
    bt .L_06008BA2
    mov #0x0, r2
    div0u
    rotcl r1
    div1 r0, r2
    rotcl r1
    div1 r0, r2
    rotcl r1
    div1 r0, r2
    rotcl r1
    div1 r0, r2
    rotcl r1
    div1 r0, r2
    rotcl r1
    div1 r0, r2
    rotcl r1
    div1 r0, r2
    rotcl r1
    div1 r0, r2
    rotcl r1
    div1 r0, r2
    rotcl r1
    div1 r0, r2
    rotcl r1
    div1 r0, r2
    rotcl r1
    div1 r0, r2
    rotcl r1
    div1 r0, r2
    rotcl r1
    div1 r0, r2
    rotcl r1
    div1 r0, r2
    rotcl r1
    div1 r0, r2
    rotcl r1
    div1 r0, r2
    rotcl r1
    div1 r0, r2
    rotcl r1
    div1 r0, r2
    rotcl r1
    div1 r0, r2
    rotcl r1
    div1 r0, r2
    rotcl r1
    div1 r0, r2
    rotcl r1
    div1 r0, r2
    rotcl r1
    div1 r0, r2
    rotcl r1
    div1 r0, r2
    rotcl r1
    div1 r0, r2
    rotcl r1
    div1 r0, r2
    rotcl r1
    div1 r0, r2
    rotcl r1
    div1 r0, r2
    rotcl r1
    div1 r0, r2
    rotcl r1
    div1 r0, r2
    rotcl r1
    div1 r0, r2
    rotcl r1
    mov r1, r0
    rts
    mov.l @r15+, r2
.L_06008BA2:
    mov.l .L_DAT_060135F8_06008BB0, r2
    mov.l .L_pool_06008BB4, r1
    mov #0x0, r0
    mov.l r1, @r2
    rts
    mov.l @r15+, r2
    nop
    .balign 4
.L_DAT_060135F8_06008BB0:
    .4byte DAT_060135F8
.L_pool_06008BB4:
    .4byte 0x0000044E
