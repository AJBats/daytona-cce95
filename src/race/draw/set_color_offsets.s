/* set_color_offsets: CCE's 0602F34A-0602F3EF
 * Sets both of VDP2's color offsets to r4 at once, from black, -255, to white. */
    .global set_color_offsets
set_color_offsets:
    mov #0x7F, r2
    mov.l .L_pool_0602F3E4, r1
    mov #0x0, r0
    mov.l .L_pool_0602F3E0, r3
    mov.w r4, @r3
    mov.w r2, @r1
    add #0x6, r1
    mov.l .L_pool_0602F3E8, r2
    mov.w r0, @r2
    mov.l .L_pool_0602F3EC, r3
    add #0x6, r2
    mov.w r4, @r3
    add #0x6, r3
    mov.w r4, @r1
    add #0x6, r1
    mov.w r4, @r2
    add #0x6, r2
    mov.w r4, @r3
    mov.w r4, @r1
    rts
    mov.w r4, @r2
    .balign 4
.L_COURSE_0602F374:
    .4byte COURSE
.L_pool_0602F378:
    .4byte DAT_0604F000
.L_pool_0602F37C:
    .4byte HUD_SCREEN
.L_pool_0602F380:
    .4byte VIEW_MIRRORED
    .balign 4
.L_pool_0602F384:
    .4byte DAT_0604D190
.L_put_tiles_0602F388:
    .4byte put_tiles
.L_pool_0602F38C:
    .4byte HUD_HIDDEN
.L_clear_tiles_0602F390:
    .4byte clear_tiles
.L_pool_0602F394:
    .4byte SIGN_MINUS_SIGN
.L_pool_0602F398:
    .4byte SIGN_PLUS_SIGN
.L_pool_0602F39C:
    .4byte SIGN_MEDIUM_DIGITS_RED
.L_pool_0602F3A0:
    .4byte SIGN_MEDIUM_DIGITS_YELLOW
.L_pool_0602F3A4:
    .4byte HUD_SCREEN + 2*2
.L_TWO_PLAYER_0602F3A8:
    .4byte TWO_PLAYER
.L_CURRENT_PLAYER_0602F3AC:
    .4byte CURRENT_PLAYER
.L_pool_0602F3B0:
    .4byte PAUSED
    .balign 4
.L_pool_0602F3B4:
    .4byte TIME_DIFFERENCE_AHEAD
.L_pool_0602F3B8:
    .4byte TIME_DIFFERENCE
.L_pool_0602F3BC:
    .4byte main_task_remove
.L_pool_0602F3C0:
    .4byte TIME_DIFFERENCE_TASK_ON
.L_pool_0602F3C4:
    .4byte HUD_SCREEN + 11*2
.L_pool_0602F3C8:
    .4byte SIGN_WINNER_SIGN
.L_pool_0602F3CC:
    .4byte SIGN_LOSER_SIGN
.L_pool_0602F3D0:
    .4byte HUD_SCREEN + 10*0x80 + 11*2
.L_pool_0602F3D4:
    .4byte VDP2_SCXN2
.L_pool_0602F3D8:
    .4byte HUD_SCREEN + 1*0x80
.L_pool_0602F3DC:
    .4byte RESULT_CONGRATULATIONS
.L_pool_0602F3E0:
    .4byte main_fade_level
.L_pool_0602F3E4:
    .4byte VDP2_CLOFEN
.L_pool_0602F3E8:
    .4byte VDP2_CLOFSL
.L_pool_0602F3EC:
    .4byte VDP2_COAR
