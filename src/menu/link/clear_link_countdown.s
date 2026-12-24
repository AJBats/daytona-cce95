/* clear_link_countdown: CCE's 0602DC2A-0602DC47
 * Clears the waiting screen's countdown. */
    .global clear_link_countdown
clear_link_countdown:
    mov #0x10, r3
    mov.l .L_pool_0602DD44, r2
    mov #0x1D, r7
    mov.l .L_clear_box_0602DD48, r1
    mov #0x43, r6
    sts.l pr, @-r15
    mov #0x17, r5
    mov.l r3, @-r15
    mov.l r2, @-r15
    jsr @r1
    mov #0x39, r4
    add #0x8, r15
    lds.l @r15+, pr
    rts
    nop
