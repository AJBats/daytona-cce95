/* FUN_0600C9D6: CCE's 0600C9D6-0600CA37 */
    .global FUN_0600C9D6
FUN_0600C9D6:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov r6, r13
    mov.l .L_FUN_0600A0BA_0600CAA8, r3
    sts.l pr, @-r15
    add #-0x8, r15
    mov.l r7, @r15
    jsr @r3
    mov r13, r6
    mov r0, r14
    tst r14, r14
    bt .L_0600C9F2
    bra .L_0600CA2E
    mov r14, r0
.L_0600C9F2:
    stc sr, r0
    mov.w .L_wpool_0600CAA6, r3
    shlr2 r0
    shlr2 r0
    and #0xF, r0
    mov.l r0, @(4, r15)
    stc sr, r0
    and r3, r0
    or #0xF0, r0
    ldc r0, sr
    mov.l .L_DAT_060136C8_0600CAAC, r5
    mov.l @r15, r0
    tst r0, r0
    bt .L_0600CA16
    bsr FUN_0600CA70
    mov r13, r4
    bra .L_0600CA1A
    nop
.L_0600CA16:
    mov.b @r13, r3
    mov.b r3, @r5
.L_0600CA1A:
    stc sr, r2
    mov.w .L_wpool_0600CAA6, r1
    mov.l @(4, r15), r0
    and #0xF, r0
    shll2 r0
    shll2 r0
    and r1, r2
    or r2, r0
    ldc r0, sr
    mov r14, r0
.L_0600CA2E:
    add #0x8, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
