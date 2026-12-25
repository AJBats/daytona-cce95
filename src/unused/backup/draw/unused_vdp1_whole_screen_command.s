/* unused_vdp1_whole_screen_command: CCE's 0602FDE0-0602FDF3
 * Writes the VDP1 command that sets its clipping to the whole screen, 352 x 256. */
    .global unused_vdp1_whole_screen_command
unused_vdp1_whole_screen_command:
    mov.w .L_wpool_0602FDEC, r0
    mov.w r0, @(0, r4)
    mov.l .L_pool_0602FDF0, r0
    mov.l r0, @(20, r4)
    rts
    add #0x20, r4
.L_wpool_0602FDEC:
    .2byte 0x0009
    .2byte 0x0000
    .balign 4
.L_pool_0602FDF0:
    .4byte 0x015F00FF
