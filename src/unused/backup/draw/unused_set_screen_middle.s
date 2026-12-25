/* unused_set_screen_middle: CCE's 0602DA5C-0602DA73
 * Sets where the middle of the view is on the screen. */
    .global unused_set_screen_middle
unused_set_screen_middle:
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pz r0
    mov.l .L_pool_0602DA6C, r1
    bt .L_0602DA68
    mov.l .L_pool_0602DA70, r1
.L_0602DA68:
    rts
    mov.l r4, @r1
    .balign 4
.L_pool_0602DA6C:
    .4byte RENDER_MASTER + 0xA0
.L_pool_0602DA70:
    .4byte RENDER_SLAVE + 0xA0
