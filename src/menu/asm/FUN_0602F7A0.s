/* FUN_0602F7A0: CCE's 0602F7A0-0602F83D */
    .global FUN_0602F7A0
FUN_0602F7A0:
    sts.l pr, @-r15
    mov #0x4, r1
    mov.l .L_pool_0602F86C, r5
    mov #0x11, r7
    mov.l .L_pool_0602F870, r4
    mov.w .L_wpool_0602F866, r3
    mov.l .L_pool_0602F868, r2
    mov.l r3, @-r15
    mov.l r2, @-r15
    mov #0x1F, r3
    mov.l r1, @-r15
    mov.l r3, @-r15
    mov.l .L_FUN_0602991C_0602F874, r2
    jsr @r2
    mov #0x32, r6
    bsr FUN_0602F53C
    add #0x10, r15
    mov.l .L_DAT_06042369_0602F878, r3
    mov.b @r3, r0
    cmp/eq #0xB, r0
    bf .L_0602F7D0
    mov.l .L_FUN_0602E658_0602F87C, r1
    jsr @r1
    nop
.L_0602F7D0:
    mov.l .L_pool_0602F880, r3
    mov.b @r3, r0
    tst r0, r0
    bt .L_0602F7DE
    mov.l .L_FUN_0602EAE0_0602F884, r2
    jsr @r2
    nop
.L_0602F7DE:
    bsr FUN_060303D8
    nop
    mov.l .L_pool_0602F888, r2
    mov.b @r2, r0
    cmp/eq #0x0, r0
    bt .L_0602F82E
    cmp/eq #0x1, r0
    bt .L_0602F82E
    cmp/eq #0x2, r0
    bt .L_0602F814
    cmp/eq #0x3, r0
    bt .L_0602F7FE
    cmp/eq #0x4, r0
    bt .L_0602F7FE
    bra .L_0602F838
    nop
.L_0602F7FE:
    mov.l .L_pool_0602F88C, r3
    mov.b @r3, r0
    cmp/eq #0x1, r0
    bf .L_0602F80C
    mov #0x1B, r5
    bra .L_0602F810
    mov #0x2B, r4
.L_0602F80C:
    mov #0x1B, r5
    mov #0x49, r4
.L_0602F810:
    bsr FUN_060305D4
    nop
.L_0602F814:
    bsr FUN_0602FF6A
    mov #0x0, r4
    bsr FUN_0602FF6A
    mov #0x1, r4
    mov #0x1B, r6
    mov #0x2B, r5
    bsr FUN_0602F83E
    mov #0x0, r4
    mov #0x1B, r6
    mov #0x49, r5
    mov #0x1, r4
    bra FUN_0602F83E
    lds.l @r15+, pr
.L_0602F82E:
    mov #0x1B, r6
    mov #0x2E, r5
    mov #0x0, r4
    bra FUN_0602F83E
    lds.l @r15+, pr
.L_0602F838:
    lds.l @r15+, pr
    rts
    nop
