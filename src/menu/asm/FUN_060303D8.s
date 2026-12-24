/* FUN_060303D8: CCE's 060303D8-06030461 */
    .global FUN_060303D8
FUN_060303D8:
    mov.l r14, @-r15
    mov #0x60, r14
    mov.l .L_DAT_06042369_06030594, r3
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov #0x3, r10
    mov.l .L_FUN_0602991C_06030590, r11
    sts.l pr, @-r15
    mov.l .L_pool_06030588, r12
    mov.l .L_pool_0603058C, r13
    mov.b @r3, r0
    cmp/eq #0xC, r0
    bt/s .L_060303FE
    mov r0, r4
    mov r4, r0
    cmp/eq #0xD, r0
    bf .L_06030414
.L_060303FE:
    mov #0x20, r3
    mov.l .L_pool_06030598, r4
    mov #0x1D, r7
    mov.l r14, @-r15
    mov #0x4, r6
    mov.l r12, @-r15
    mov.l r10, @-r15
    mov.l r3, @-r15
    jsr @r11
    mov r13, r5
    add #0x10, r15
.L_06030414:
    mov.l r14, @-r15
    mov #0x20, r2
    mov.l .L_pool_0603059C, r4
    mov #0x24, r7
    mov.l r12, @-r15
    mov #0x4, r6
    mov.l r10, @-r15
    mov.l r2, @-r15
    jsr @r11
    mov r13, r5
    mov.l r14, @-r15
    mov #0x20, r3
    mov.l .L_pool_060305A0, r4
    mov #0x2A, r7
    mov.l r12, @-r15
    mov #0x4, r6
    mov.l r10, @-r15
    mov.l r3, @-r15
    jsr @r11
    mov r13, r5
    mov.l r14, @-r15
    mov #0x20, r2
    mov.l .L_pool_060305A4, r4
    mov #0x30, r7
    mov.l r12, @-r15
    mov #0x4, r6
    mov.l r10, @-r15
    mov.l r2, @-r15
    jsr @r11
    mov r13, r5
    bsr FUN_0603016C
    add #0x30, r15
    lds.l @r15+, pr
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    bra FUN_0603029A
    mov.l @r15+, r14
