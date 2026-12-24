/* FUN_060054D4: CCE's 060054D4-0600552F */
    .global FUN_060054D4
FUN_060054D4:
    mov.l r14, @-r15
    mov #0x1, r4
    mov.l .L_DAT_06011F9A_060055CC, r2
    mov #0x0, r14
    mov.l .L_DAT_06011F98_060055C8, r3
    sts.l pr, @-r15
    mov.b r14, @r3
    mov.b r4, @r2
    mov.l .L_DAT_06011F9B_060055D0, r1
    mov.b r4, @r1
    mov.l .L_DAT_06011F9F_060055D4, r3
    mov.b r4, @r3
    bsr FUN_06005530
    mov r14, r4
    mov.l .L_pool_060055D8, r2
    mov.l @r2, r3
    mov.w .L_wpool_060055C2, r4
    jsr @r3
    nop
    mov.l .L_pool_060055DC, r2
    mov.l .L_FUN_06005568_060055E0, r5
    mov.l @r2, r3
    jsr @r3
    mov #0x40, r4
    mov.l .L_pool_060055DC, r2
    mov.l @r2, r3
    mov.l .L_FUN_06005652_060055E4, r5
    jsr @r3
    mov #0x41, r4
    mov.l .L_FUN_060071B6_060055E8, r3
    jsr @r3
    nop
    mov.l .L_DAT_06011FA8_060055EC, r4
    mov #0x4, r6
    mov r14, r5
.L_0600551A:
    add #0x2, r5
    mov.l r14, @r4
    extu.w r5, r2
    add #0x4, r4
    cmp/ge r6, r2
    mov.l r14, @r4
    bf/s .L_0600551A
    add #0x4, r4
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
