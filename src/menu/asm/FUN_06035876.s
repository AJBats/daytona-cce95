/* FUN_06035876: CCE's 06035876-06035897
 * Nothing in the program leads here. */
    .global FUN_06035876
FUN_06035876:
    sts.l pr, @-r15
    mov.l .L_DAT_060539D4_06035970, r6
    mov.l .L_DAT_06041880_06035974, r5
    mov.l .L_DAT_06056A20_06035984, r4
    mov.w @r4, r4
    mov.l .L_FUN_06057B70_0603597C, r3
    jsr @r3
    extu.w r4, r4
    mov r0, r4
    mov.l .L_DAT_060539B3_06035980, r5
    tst r4, r4
    mov.b @r5, r3
    add #0x1, r3
    mov.b r3, @r5
    lds.l @r15+, pr
    rts
    mov r4, r0
