/* command_first_corner: CCE's 06046D30-06046D77
 * Turns a VDP1 command's corners round so that it starts from one on the screen, or if none is,
 * the one nearest the middle. */
    .global command_first_corner
command_first_corner:
    sts.l pr, @-r15
    mov.l @(24, gbr), r0
    exts.w r0, r4
    swap.w r0, r3
    exts.w r3, r3
    bsr point_on_screen
    mov.l @(12, r7), r1
    bf .L_06046D66
    bsr point_on_screen
    mov.l @(16, r7), r1
    bf .L_06046D6C
    bsr point_on_screen
    mov.l @(20, r7), r1
    bf .L_06046D70
    bsr point_on_screen
    mov.l @(24, r7), r1
    bf .L_06046D74
    bsr nearest_corner_to_middle
    nop
    tst r0, r0
    bt .L_06046D66
    cmp/eq #0x1, r0
    bt .L_06046D6C
    cmp/eq #0x2, r0
    bt .L_06046D70
    bra .L_06046D74
    nop
.L_06046D66:
    lds.l @r15+, pr
    rts
    nop
.L_06046D6C:
    bra command_flip_across
    lds.l @r15+, pr
.L_06046D70:
    bra command_flip_both
    lds.l @r15+, pr
.L_06046D74:
    bra command_flip_down
    lds.l @r15+, pr
