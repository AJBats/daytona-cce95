/* clear_choices: CCE's 0602A748-0602A769
 * Clears yes and no off the screen. */
    .global clear_choices
clear_choices:
    sts.l pr, @-r15
    mov #0x2B, r7
    mov.w .L_wpool_0602A7EC, r3
    mov #0x39, r6
    mov.l .L_pool_0602A800, r2
    mov #0x28, r5
    mov.l .L_pool_0602A804, r1
    mov.l r3, @-r15
    mov.l r2, @-r15
    mov.l r1, @-r15
    mov.l .L_clear_box_256_0602A808, r3
    jsr @r3
    mov #0x23, r4
    add #0xC, r15
    lds.l @r15+, pr
    rts
    nop
