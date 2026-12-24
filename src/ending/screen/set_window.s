/* set_window: CCE's 06028404-0602844B
 * Sets window 0: left r4, top r5, right r6, bottom r7. */
    .global set_window
set_window:
    mov.l .L_pool_0602843C, r2
    mov.w r4, @r2
    mov.l .L_pool_06028440, r3
    add #0x6, r2
    mov.l .L_pool_06028444, r1
    mov.w r5, @r3
    mov.w r6, @r1
    rts
    mov.w r7, @r2
.L_wpool_06028416:
    .2byte 0xFF01
    .balign 4
.L_fade_speed_06028418:
    .4byte fade_speed
.L_fade_state_0602841C:
    .4byte fade_state
.L_fade_level_06028420:
    .4byte fade_level
.L_write_fade_06028424:
    .4byte write_fade
.L_pool_06028428:
    .4byte main_add_vblank_routine
.L_pool_0602842C:
    .4byte main_remove_vblank_routine
.L_pool_06028430:
    .4byte 0x25F80114
.L_pool_06028434:
    .4byte 0x25F80116
.L_pool_06028438:
    .4byte 0x25F80118
.L_pool_0602843C:
    .4byte 0x25F800C0
.L_pool_06028440:
    .4byte 0x25F800C2
.L_pool_06028444:
    .4byte 0x25F800C4
.L_pool_06028448:
    .4byte 0x25F800D0
