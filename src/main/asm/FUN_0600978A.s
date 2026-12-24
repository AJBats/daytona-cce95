/* FUN_0600978A: CCE's 0600978A-060097AF */
    .global FUN_0600978A
FUN_0600978A:
    sts.l pr, @-r15
    bsr FUN_060097B0
    nop
    bsr FUN_060097B8
    nop
    tst r0, r0
    bf .L_060097AA
    mov.l .L_pool_06009828, r1
    mov.l @r1, r0
    jsr @r0
    mov #0x0, r4
    mov r0, r4
    tst r4, r4
    bf .L_060097AA
    bra FUN_060098CE
    lds.l @r15+, pr
.L_060097AA:
    lds.l @r15+, pr
    rts
    nop
