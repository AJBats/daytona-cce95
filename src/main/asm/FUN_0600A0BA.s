/* FUN_0600A0BA: CCE's 0600A0BA-0600A0F1 */
    .global FUN_0600A0BA
FUN_0600A0BA:
    stc sr, r0
    mov.w .L_wpool_0600A12A, r3
    shlr2 r0
    sts.l pr, @-r15
    shlr2 r0
    add #-0x4, r15
    and #0xF, r0
    mov.l r0, @r15
    stc sr, r0
    and r3, r0
    or #0xF0, r0
    ldc r0, sr
    bsr FUN_0600A0F2
    nop
    mov r0, r4
    mov.w .L_wpool_0600A12A, r2
    stc sr, r3
    mov.l @r15, r0
    and r2, r3
    and #0xF, r0
    shll2 r0
    shll2 r0
    or r3, r0
    ldc r0, sr
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov r4, r0
