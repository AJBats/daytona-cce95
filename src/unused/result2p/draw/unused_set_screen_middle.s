/* unused_set_screen_middle: CCE's 0602AB18-0602AB2F
 * Sets where the middle of the view is on the screen. */
    .global unused_set_screen_middle
unused_set_screen_middle:
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pz r0
    mov.l .L_DAT_060578A0_0602AB28, r1
    bt .L_0602AB24
    mov.l .L_DAT_06057CA0_0602AB2C, r1
.L_0602AB24:
    rts
    mov.l r4, @r1
    .balign 4
.L_DAT_060578A0_0602AB28:
    .4byte DAT_060578A0
.L_DAT_06057CA0_0602AB2C:
    .4byte DAT_06057CA0
