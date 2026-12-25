/* command_first_corner: CCE's 0602F090-0602F0D7
 * The same code as the name program's command_first_corner.
 * Nothing in the program leads here. */
    .global command_first_corner
command_first_corner:
    sts.l pr, @-r15
    mov.l @(24, gbr), r0
    exts.w r0, r4
    swap.w r0, r3
    exts.w r3, r3
    bsr unused_point_on_screen
    mov.l @(12, r7), r1
    bf .L_0602F0C6
    bsr unused_point_on_screen
    mov.l @(16, r7), r1
    bf .L_0602F0CC
    bsr unused_point_on_screen
    mov.l @(20, r7), r1
    bf .L_0602F0D0
    bsr unused_point_on_screen
    mov.l @(24, r7), r1
    bf .L_0602F0D4
    bsr unused_nearest_corner_to_middle
    nop
    tst r0, r0
    bt .L_0602F0C6
    cmp/eq #0x1, r0
    bt .L_0602F0CC
    cmp/eq #0x2, r0
    bt .L_0602F0D0
    bra .L_0602F0D4
    nop
.L_0602F0C6:
    lds.l @r15+, pr
    rts
    nop
.L_0602F0CC:
    bra .L_0602F030
    lds.l @r15+, pr
.L_0602F0D0:
    bra .L_0602F050
    lds.l @r15+, pr
.L_0602F0D4:
    bra .L_0602F070
    lds.l @r15+, pr
