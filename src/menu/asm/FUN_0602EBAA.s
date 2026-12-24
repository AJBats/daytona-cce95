/* FUN_0602EBAA: CCE's 0602EBAA-0602EBDF */
    .global FUN_0602EBAA
FUN_0602EBAA:
    mov r5, r0
    mov.l .L_pool_0602ECE0, r2
    mov #0x4, r1
    sts.l pr, @-r15
    mov #0x70, r3
    mov.l .L_pool_0602ECD8, r5
    add #-0x8, r15
    mov.b r4, @r15
    mov.b r0, @(4, r15)
    mov.l r3, @-r15
    mov #0x14, r0
    mov.l .L_pool_0602ECE4, r4
    mov #0x6, r3
    mov.l r2, @-r15
    mov.l r1, @-r15
    mov.l r3, @-r15
    mov.b @(r0, r15), r7
    mov.l .L_FUN_0602991C_0602ECE8, r2
    extu.b r7, r7
    mov #0x10, r0
    mov.b @(r0, r15), r6
    jsr @r2
    extu.b r6, r6
    add #0x18, r15
    lds.l @r15+, pr
    rts
    nop
