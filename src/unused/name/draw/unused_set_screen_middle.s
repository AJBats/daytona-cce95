/* unused_set_screen_middle: CCE's 060337F4-0603380B
 * Sets where the middle of the view is on the screen. */
    .global unused_set_screen_middle
unused_set_screen_middle:
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pz r0
    mov.l .L_pool_06033804, r1
    bt .L_06033800
    mov.l .L_pool_06033808, r1
.L_06033800:
    rts
    mov.l r4, @r1
    .balign 4
.L_pool_06033804:
    .4byte RENDER_MASTER + 0xA0
.L_pool_06033808:
    .4byte RENDER_SLAVE + 0xA0
