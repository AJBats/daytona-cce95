/* unused_command_first_corner: CCE's 06039AD0-06039B17
 * Turns a VDP1 command's corners round so that it starts from one on the screen, or if none is, the
 * one nearest the middle. */
    .global unused_command_first_corner
unused_command_first_corner:
    sts.l pr, @-r15
    mov.l @(24, gbr), r0
    exts.w r0, r4
    swap.w r0, r3
    exts.w r3, r3
    bsr unused_point_on_screen
    mov.l @(12, r7), r1
    bf .L_06039B06
    bsr unused_point_on_screen
    mov.l @(16, r7), r1
    bf .L_06039B0C
    bsr unused_point_on_screen
    mov.l @(20, r7), r1
    bf .L_06039B10
    bsr unused_point_on_screen
    mov.l @(24, r7), r1
    bf .L_06039B14
    bsr unused_nearest_corner_to_middle
    nop
    tst r0, r0
    bt .L_06039B06
    cmp/eq #0x1, r0
    bt .L_06039B0C
    cmp/eq #0x2, r0
    bt .L_06039B10
    bra .L_06039B14
    nop
.L_06039B06:
    lds.l @r15+, pr
    rts
    nop
.L_06039B0C:
    bra .L_06039A70
    lds.l @r15+, pr
.L_06039B10:
    bra .L_06039A90
    lds.l @r15+, pr
.L_06039B14:
    bra .L_06039AB0
    lds.l @r15+, pr
