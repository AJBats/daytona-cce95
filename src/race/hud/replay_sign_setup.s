/* replay_sign_setup: CCE's 0602F51C-0602F563
 * Sets up replay_sign_task. */
    .global replay_sign_setup
replay_sign_setup:
    add #0x10, r4
    mov #0x0, r5
    mov.b r5, @r4
    mov r5, r0
    rts
    mov.b r0, @(1, r4)
    .balign 4
.L_pool_0602F528:
    .4byte RACE_LAPS_LOW
.L_draw_lap_number_0602F52C:
    .4byte draw_lap_number
.L_PLAYER_RECORD_0602F530:
    .4byte PLAYER_RECORD
.L_pool_0602F534:
    .4byte SECTION_SIGN_TICKS
.L_draw_lap_times_0602F538:
    .4byte draw_lap_times
.L_TWO_PLAYER_0602F53C:
    .4byte TWO_PLAYER
.L_pool_0602F540:
    .4byte PIT_SIGN_TICKS
.L_pool_0602F544:
    .4byte PIT_SIGN_SHOWN
.L_pool_0602F548:
    .4byte HUD_SCREEN + 13*2
.L_pool_0602F54C:
    .4byte SIGN_PIT_WORK_SIGN
.L_put_tiles_0602F550:
    .4byte put_tiles
.L_clear_tiles_0602F554:
    .4byte clear_tiles
.L_PAUSED_0602F558:
    .4byte PAUSED
.L_pool_0602F55C:
    .4byte HUD_SCREEN + 24*0x80 + 2*2
.L_pool_0602F560:
    .4byte SIGN_REPLAY_SIGN
