/* ending_tick: CCE's 060322A0-0603234B
 * The staff roll's ending: camera and music by the tick count; ends at the count's end or by
 * START or a button. */
    .global ending_tick
ending_tick:
    mov.l r14, @-r15
    mov.l r13, @-r15
    sts.l pr, @-r15
    bsr shots_step
    nop
    mov r0, r14
    mov.l .L_SCENE_TICKS_06032320, r13
    mov.w @r13, r0
    cmp/eq #0x1, r0
    bt .L_060322C0
    cmp/eq #0xA, r0
    bt .L_060322CA
    cmp/eq #0x64, r0
    bt .L_060322D2
    bra .L_060322DE
    nop
.L_060322C0:
    mov.l .L_play_ending_song_06032340, r2
    jsr @r2
    nop
    bra .L_060322DE
    nop
.L_060322CA:
    mov #0x3, r6
    mov #0x0, r5
    bra .L_060322D8
    mov r5, r4
.L_060322D2:
    mov #0x2, r6
    mov #0x0, r5
    mov #0x0, r4
.L_060322D8:
    mov.l .L_pool_06032344, r2
    jsr @r2
    nop
.L_060322DE:
    mov.w @r13, r2
    mov.l .L_ATTRACT_TICKS_06032338, r1
    add #0x1, r2
    mov.w r2, @r13
    mov.w @r13, r3
    mov.w @r1, r2
    extu.w r2, r2
    cmp/gt r2, r3
    bf/s .L_060322F4
    mov #0x1, r4
    mov r4, r14
.L_060322F4:
    mov.l .L_PADS_06032348, r2
    mov.w @(2, r2), r0
    mov.w .L_wpool_0603230E, r3
    extu.w r0, r0
    tst r3, r0
    bt .L_06032302
    mov r4, r14
.L_06032302:
    mov r14, r0
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_CAR_BLOCK_NUMBER_0603230C:
    .2byte CAR_BLOCK_NUMBER
.L_wpool_0603230E:
    .2byte 0x0E00
    .balign 4
.L_tuning_ending_shots_5_06032310:
    .4byte tuning_ending_shots_5
    .balign 4
.L_tuning_ending_cameras_5_06032314:
    .4byte tuning_ending_cameras_5
.L_tuning_ending_scripts_5_06032318:
    .4byte tuning_ending_scripts_5
.L_pool_0603231C:
    .4byte STEERING_ALLOWED
.L_SCENE_TICKS_06032320:
    .4byte SCENE_TICKS
.L_CAMERA_CAR_06032324:
    .4byte CAMERA_CAR
.L_pool_06032328:
    .4byte SHOT_BLOCK
.L_draw_ending_text_0603232C:
    .4byte draw_ending_text
.L_pool_06032330:
    .4byte SHARED_SONGS
.L_pool_06032334:
    /* == Ultimate: bgm_tables == */
    .4byte .L_wpool_bgm_tables_bgm_ending_ticks  /* was 0604F4B6 */
.L_ATTRACT_TICKS_06032338:
    .4byte ATTRACT_TICKS
.L_credits_start_0603233C:
    .4byte credits_start
.L_play_ending_song_06032340:
    .4byte play_ending_song
.L_pool_06032344:
    .4byte main_start_song
.L_PADS_06032348:
    .4byte PADS
