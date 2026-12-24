/* FUN_0600E048: CCE's 0600E048-0600E099 */
    .global FUN_0600E048
FUN_0600E048:
    mov.l r14, @-r15
    mov r4, r14
    mov.l .L_FUN_0600E9B2_0600E148, r3
    add #0x1C, r14
    sts.l pr, @-r15
    add #-0x14, r15
    jsr @r3
    mov r14, r4
    tst r0, r0
    bt .L_0600E086
    mov #0x3, r4
    mov r15, r3
    mov.l r4, @r3
    mov r15, r2
    mov.l r4, @(8, r2)
    mov r15, r3
    mov.w .L_wpool_0600E144, r2
    mov #0x10, r0
    mov.b r2, @(r0, r3)
    mov r15, r4
    mov.l .L_FUN_0600EF06_0600E14C, r3
    jsr @r3
    mov.l @(28, r14), r5
    mov r0, r4
    tst r4, r4
    bt .L_0600E090
    mov #0x8, r0
    add #0x14, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600E086:
    mov #0x8, r0
    add #0x14, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600E090:
    mov #0x2, r0
    add #0x14, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
