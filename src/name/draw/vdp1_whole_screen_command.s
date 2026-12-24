/* vdp1_whole_screen_command: CCE's 06035B78-06035B8B
 * Writes the VDP1 command that sets its clipping to the whole screen, 352 x 256. */
    .global vdp1_whole_screen_command
vdp1_whole_screen_command:
    mov.w .L_wpool_06035B84, r0
    mov.w r0, @(0, r4)
    mov.l .L_pool_06035B88, r0
    mov.l r0, @(20, r4)
    rts
    add #0x20, r4
.L_wpool_06035B84:
    .2byte 0x0009
    .2byte 0x0000
    .balign 4
.L_pool_06035B88:
    .4byte 0x015F00FF
