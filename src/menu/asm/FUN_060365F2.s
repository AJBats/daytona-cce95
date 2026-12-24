/* FUN_060365F2: CCE's 060365F2-0603662D */
    .global FUN_060365F2
FUN_060365F2:
    mov.l r14, @-r15
    sts.l pr, @-r15
    bsr FUN_060359F4
    mov #0x1, r14
    mov.l .L_pool_06036774, r2
    mov.l .L_DAT_060410D0_06036778, r7
    mov.b @r2, r4
    mov.l .L_DAT_060539D4_0603677C, r6
    extu.b r4, r4
    mov r4, r3
    tst r14, r3
    bt .L_06036616
    mov #0x0, r5
    mov.l .L_FUN_06036FFC_06036780, r3
    jsr @r3
    mov #0x1, r4
    bra .L_06036626
    mov r14, r4
.L_06036616:
    mov #0x4, r1
    tst r1, r4
    bt .L_06036624
    mov.l .L_FUN_06036FFC_06036780, r3
    mov #0x0, r5
    jsr @r3
    mov r5, r4
.L_06036624:
    mov r14, r4
.L_06036626:
    mov r4, r0
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
