/* command_first_corner: CCE's 06034E28-06034E6F
 * Turns a VDP1 command's corners round so that it starts from one on the screen, or if none is, the
 * one nearest the middle. */
    .global command_first_corner
command_first_corner:
    sts.l pr, @-r15
    mov.l @(24, gbr), r0
    exts.w r0, r4
    swap.w r0, r3
    exts.w r3, r3
    bsr point_on_screen
    mov.l @(12, r7), r1
    bf .L_06034E5E
    bsr point_on_screen
    mov.l @(16, r7), r1
    bf .L_06034E64
    bsr point_on_screen
    mov.l @(20, r7), r1
    bf .L_06034E68
    bsr point_on_screen
    mov.l @(24, r7), r1
    bf .L_06034E6C
    bsr nearest_corner_to_middle
    nop
    tst r0, r0
    bt .L_06034E5E
    cmp/eq #0x1, r0
    bt .L_06034E64
    cmp/eq #0x2, r0
    bt .L_06034E68
    bra .L_06034E6C
    nop
.L_06034E5E:
    lds.l @r15+, pr
    rts
    nop
.L_06034E64:
    bra .L_06034DC8
    lds.l @r15+, pr
.L_06034E68:
    bra .L_06034DE8
    lds.l @r15+, pr
.L_06034E6C:
    bra .L_06034E08
    lds.l @r15+, pr
