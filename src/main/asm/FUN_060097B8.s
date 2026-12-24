/* FUN_060097B8: CCE's 060097B8-060097F7 */
    .global FUN_060097B8
FUN_060097B8:
    sts.l pr, @-r15
    mov #0x0, r7
    mov.l .L_FUN_06009DC6_06009830, r3
    mov r7, r6
    mov r7, r5
    jsr @r3
    mov #0x1, r4
    tst r0, r0
    bt .L_060097D0
    lds.l @r15+, pr
    rts
    mov #-0x1, r0
.L_060097D0:
    bsr FUN_06009838
    mov #0x40, r4
    tst r0, r0
    bt .L_060097DE
    lds.l @r15+, pr
    rts
    mov #-0x1, r0
.L_060097DE:
    bsr FUN_06009866
    nop
    tst r0, r0
    bt .L_060097EC
    lds.l @r15+, pr
    rts
    mov #-0x1, r0
.L_060097EC:
    bsr FUN_060098BE
    nop
    mov #0x0, r0
    lds.l @r15+, pr
    rts
    nop
