/* FUN_06010124: CCE's 06010124-0601014D */
    .global FUN_06010124
FUN_06010124:
    mov.l r14, @-r15
    mov #0x0, r14
    mov.l r13, @-r15
    sts.l pr, @-r15
    mov.w .L_wpool_0601019C, r13
.L_0601012E:
    bsr FUN_06010100
    nop
    cmp/eq #0x1, r0
    bf .L_0601013E
    bsr FUN_0601011C
    nop
    bra .L_06010146
    mov #0x0, r0
.L_0601013E:
    add #0x1, r14
    cmp/ge r13, r14
    bf .L_0601012E
    mov #0x1, r0
.L_06010146:
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
