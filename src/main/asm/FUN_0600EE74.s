/* FUN_0600EE74: CCE's 0600EE74-0600EEB9
 * Nothing in the program leads here. */
    .global FUN_0600EE74
FUN_0600EE74:
    sts.l pr, @-r15
    add #-0x8, r15
    mov.l .L_FUN_06010550_0600EF40, r3
    mov.l r4, @r15
    mov.l r6, @(4, r15)
    mov.l @r15, r4
    jsr @r3
    nop
    mov r0, r4
    tst r4, r4
    bt .L_0600EE92
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov #-0xA, r0
.L_0600EE92:
    mov.l @(4, r15), r5
    mov.l @r15, r4
    mov.l .L_FUN_060104D0_0600EF44, r3
    jsr @r3
    nop
    mov r0, r4
    tst r4, r4
    bt .L_0600EEAA
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov #-0xA, r0
.L_0600EEAA:
    mov.l .L_FUN_060100B8_0600EF48, r3
    jsr @r3
    nop
    mov #0x0, r0
    add #0x8, r15
    lds.l @r15+, pr
    rts
    nop
