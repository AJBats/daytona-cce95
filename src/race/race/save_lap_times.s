/* save_lap_times: CCE's 0603353C-060335B3
 * Copies the race's time and the best lap's section times to where the other programs read them. */
    .global save_lap_times
save_lap_times:
    mov.l r14, @-r15
    mov #0x0, r4
    mov.l .L_pool_060335B0, r6
    mov #0x10, r7
    mov.l .L_PLAYER_RECORD_060335A8, r5
    mov.l @r5, r3
    mov.l .L_pool_060335AC, r1
    mov.l @(28, r3), r2
    mov.l r2, @r1
.L_0603354E:
    mov r4, r14
    mov.l @r5, r2
    mov r6, r3
    add #0x8, r3
    add r4, r3
    add #0x38, r2
    add r14, r2
    mov.l @r2, r1
    add #0x4, r4
    mov.l r1, @r3
    mov r4, r14
    mov.l @r5, r0
    mov r6, r3
    add #0x8, r3
    add r4, r3
    mov r0, r2
    add #0x38, r2
    add r14, r2
    add #0x4, r4
    mov.l @r2, r1
    cmp/hs r7, r4
    mov.l r1, @r3
    bf .L_0603354E
    rts
    mov.l @r15+, r14
    .balign 4
.L_FADE_STATE_06033580:
    .4byte FADE_STATE
.L_pool_06033584:
    .4byte SHARED_MODE
.L_game_over_letters_step_06033588:
    .4byte game_over_letters_step
.L_RACE_PLACE_0603358C:
    .4byte RACE_PLACE
.L_pool_06033590:
    .4byte main_start_song
.L_COURSE_OBJECTS_ON_06033594:
    .4byte COURSE_OBJECTS_ON
.L_pool_06033598:
    .4byte RESULT_SECOND
.L_pool_0603359C:
    .4byte RESULT_MINUTE
.L_pool_060335A0:
    .4byte RESULT_DASH
.L_put_tiles_060335A4:
    .4byte put_tiles
.L_PLAYER_RECORD_060335A8:
    .4byte PLAYER_RECORD
.L_pool_060335AC:
    .4byte SHARED_NEW_RECORD + 0x8
.L_pool_060335B0:
    .4byte SHARED_NEW_LAP
