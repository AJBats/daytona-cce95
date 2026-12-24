/* FUN_06010740: CCE's 06010740-0601076F */
    .global FUN_06010740
FUN_06010740:
    sts.l pr, @-r15
    add #-0x8, r15
    mov.l .L_FUN_0600A012_0601084C, r3
    mov.l r4, @(4, r15)
    mov.l r5, @r15
    jsr @r3
    nop
    mov r0, r4
    mov #0x40, r2
    tst r2, r4
    bf .L_0601075E
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov #-0x1, r0
.L_0601075E:
    mov.l @r15, r6
    mov.l @(4, r15), r5
    mov.l .L_FUN_0600C9C0_06010840, r3
    jsr @r3
    mov #0x0, r4
    add #0x8, r15
    lds.l @r15+, pr
    rts
    nop
