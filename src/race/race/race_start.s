/* race_start: CCE's 060291E0-06029587
 * Starts a race (or restarts it): resets its state, loads what each start needs, and starts its
 * music. */

/* Ultimate, attract:
 * Attract mode like DUSA's (docs/attract.md).
 *
 * Music: DUSA's attract song is its CD track 3, which isn't on CCE's disc;
 * make disc appends it as track 32 (and the credits jingle, DUSA's track 2,
 * as track 33). The race start (060291E0) plays track 18 when it starts the
 * attract demo (byte 0601335C set), track 19 for a replay, else the course's
 * song, through 06030C7C -> 06007AF8, which plays a track once.
 *
 * Opening: CCE fades the demo in from black (the colour offset engine
 * 0602F8E8, state byte 06051F55 = 1, offsets 06051F58 rising by 8 a call
 * toward their targets at +12, called from the race loop at 06028DA0).
 * DUSA cuts to its first frame on the song's first beat. So once the attract
 * has asked for the song (music track byte 06013364 = 32; the trademark
 * notice before it fades in with the same engine), a fade in (current offset
 * below its target; fades out pass through) holds black
 * until the CD drive reports PLAY (CR1 status 3) in
 * the audio area (CR3 low byte, FAD bits 23-16, not 0: past the data
 * track), then the engine's state 2 sets the offsets to their targets at
 * once (it writes VDP2 itself, from the shadow). It gives up after 120
 * calls (4 s) if the song never comes. The engine runs in the race loop,
 * anywhere in the frame, so the cut first waits for vertical blanking: a
 * write mid-frame showed one frame black above the line it landed on.
 */

/* Ultimate, attract_choice:
 * The attract's load goes to src/main/load/load_attract_half.s, which reads the half of
 * DEMOTTL.BIN for Options > Sound > ATTRACT (ORIGINAL or CCE).
 *
 * The race start loads the attract's file with 06007D94 (r4 the name, r5
 * the buffer, 0x220000 in r13), then goes on at 06029280. Its literal for
 * the name now holds demo_load, which takes the name itself and comes back
 * to 06029280.
 */

/* Ultimate, endurance:
 * Endurance races roll through the chosen song's version (docs/music.md).
 *
 * The race start ends with a tail call to 06030B7C, the race's song
 * (06029524, through the literal at 06029584; the attract demo and the
 * replay leave earlier with their own tracks). It comes here instead: the
 * song in Endurance is src/race_block.s's (SCREEN.BIN's block, entry
 * 06018706), which the race start has just loaded (0602927C); without the
 * block's magic word, 06030B7C as before.
 */

/* Ultimate, music_tracks:
 * DUSA's music where CCE plays its own one-off tracks (docs/music.md).
 *
 * The disc (Makefile DUSA_TRACKS, tools/mkdisc.py --from) puts DUSA's
 * tracks in place of three of CCE's: Victory Lane (DUSA 19) in track 21,
 * which the name entry (NAME.BIN 0602A0FC) and the two-player result
 * (RESULT2P.BIN 0602801E) already loop, so they need nothing here;
 * Pounding Pavement's goal in 19, and Pounding Pavement '95 itself in 22,
 * right before the other '95 songs (23-25), so a range of tracks plays
 * them in turn. The staff roll keeps CCE's Crash & Burrn, in track 35
 * (src/ending/ending/ending_frame.s).
 *
 * The replay (RACE.BIN 0602950A, at the race start, looped through
 * 06030C5A) played track 19, CCE's The American Dream: now 22, Pounding
 * Pavement '95.
 */

    .global race_start
race_start:
    mov.l r14, @-r15
    mov #0x0, r14
    mov.l .L_pool_0602939C, r2
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov #0x1, r12
    mov.l .L_pool_06029398, r3
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    sts.l macl, @-r15
    add #-0x8, r15
    mov.l .L_clear_screens_060293A0, r1
    mov.b r12, @r3
    jsr @r1
    mov.b r14, @r2
    mov.l .L_screen_off_060293A4, r3
    jsr @r3
    nop
    mov.l .L_pool_060293A8, r13
    mov.l .L_pool_060293AC, r2
    mov.b @r2, r0
    cmp/eq #0x0, r0
    bt/s .L_0602924A
    mov r14, r11
    cmp/eq #0x1, r0
    bt .L_0602922A
    cmp/eq #0x2, r0
    bt .L_0602922A
    cmp/eq #0x3, r0
    bt .L_06029232
    cmp/eq #0x4, r0
    bt .L_0602922A
    bra .L_06029250
    nop
.L_0602922A:
    mov.l .L_pool_060293B0, r1
    mov.b @r1, r11
    bra .L_06029250
    mov.b r14, @r13
.L_06029232:
    mov.l .L_link_is_starting_060293B4, r1
    jsr @r1
    nop
    mov.l .L_pool_060293B8, r3
    mov.b @r3, r2
    tst r2, r2
    bt/s .L_0602924E
    mov r0, r11
    mov.l .L_pool_060293BC, r0
    mov.b @r0, r0
    cmp/eq #0x2, r0
    bt .L_0602924E
.L_0602924A:
    bra .L_06029250
    mov.b r12, @r13
.L_0602924E:
    mov.b r14, @r13
.L_06029250:
    mov.l .L_draw_setup_060293C0, r3
    jsr @r3
    nop
    mov.l .L_TWO_PLAYER_060293C4, r8
    mov.l .L_pool_060293C8, r2
    mov.b @r8, r4
    jsr @r2
    extu.b r4, r4
    mov.l .L_pool_060293CC, r9
    mov.l .L_pool_060293D0, r13
    mov.l .L_IS_ATTRACT_060293D4, r10
    mov.b @r10, r0
    tst r0, r0
    bt .L_06029278
    mov.l .L_pool_060293D8, r4
    jsr @r9
    mov r13, r5
    /* == Ultimate: attract_choice == */
    mov.l .L_pool_attract_choice_demo_load_at, r0  /* was the name, into r4 */
    jmp @r0  /* was a branch to the load's call */
    mov r13, r5
.L_06029278:
    mov.l .L_pool_060293E0, r4
    mov r13, r5
.L_0602927C:
    jsr @r9
    nop
race_start_loaded:  /* load_attract_half in src/main comes back here */
    mov.l .L_COURSE_060293E4, r2
    mov.b @r2, r4
    mov.l .L_load_ground_060293E8, r3
    jsr @r3
    extu.b r4, r4
    mov.l .L_tuning_tables_060293EC, r5
    mov.l .L_pool_060293F0, r4
    mov.l .L_pool_060293F4, r2
    jsr @r2
    nop
    mov.l .L_recording_start_060293F8, r3
    jsr @r3
    nop
    mov.l .L_pool_060293FC, r2
    jsr @r2
    nop
    mov.l .L_IS_REPLAY_06029400, r3
    mov.b @r3, r0
    tst r0, r0
    bt .L_060292AE
    mov.l .L_replay_setup_06029404, r2
    jsr @r2
    nop
.L_060292AE:
    mov.l .L_race_records_setup_06029408, r3
    jsr @r3
    nop
    mov.l .L_screens_setup_0602940C, r2
    jsr @r2
    nop
    mov #0x74, r3
    mov.l .L_CAMERAS_06029414, r2
    mov #0x6C, r0
    mov.l .L_CAMERA_06029410, r4
    mulu.w r3, r11
    sts macl, r3
    extu.b r3, r3
    add r2, r3
    mov r3, r1
    mov.l r3, @r4
    mov.w r14, @(r0, r1)
    mov.l .L_pool_06029418, r3
    mov.b @r3, r1
    tst r1, r1
    bt .L_060292DE
    mov.l .L_course_objects_setup_0602941C, r2
    jsr @r2
    nop
.L_060292DE:
    mov.l .L_ai_cars_setup_06029420, r3
    jsr @r3
    nop
    mov.l .L_pool_06029424, r2
    jsr @r2
    nop
    mov.l .L_cars_setup_06029428, r3
    jsr @r3
    nop
    mov.l .L_first_car_tick_0602942C, r2
    jsr @r2
    nop
    mov.l .L_pool_06029430, r3
    mov.b r14, @r3
    mov.b @r8, r2
    tst r2, r2
    bf/s .L_06029306
    mov #0x2, r5
    bra .L_06029308
    mov r12, r4
.L_06029306:
    mov r5, r4
.L_06029308:
    mov.l .L_TWO_CARS_06029434, r3
    mov.b @r3, r0
    tst r0, r0
    bt .L_06029312
    mov r5, r4
.L_06029312:
    mov #0x3, r1
    mov.l .L_pool_060293AC, r3
    mov.b @r3, r2
    cmp/ge r1, r2
    bf/s .L_06029320
    mov r14, r13
    mov r5, r4
.L_06029320:
    mov.l .L_RACE_STATE_06029438, r5
    extu.b r4, r4
    mov r5, r9
    add #0x1, r5
    mov.l r5, @r15
    mov r4, r3
    mov.l r4, @(4, r15)
    cmp/pl r3
    bt .L_06029336
    bra .L_06029484
    nop
.L_06029336:
    mov.l .L_CURRENT_PLAYER_0602943C, r1
    mov.l .L_camera_setup_06029440, r3
    mov.b r13, @r1
    jsr @r3
    mov r13, r4
    mov.l .L_camera_to_car_06029444, r2
    jsr @r2
    nop
    mov.b @r8, r0
    tst r0, r0
    bf .L_06029354
    extu.b r13, r3
    extu.b r11, r2
    cmp/eq r2, r3
    bf .L_0602935A
.L_06029354:
    mov.l .L_draw_gearbox_sign_06029448, r2
    jsr @r2
    extu.b r13, r4
.L_0602935A:
    mov.l .L_place_lap_setup_0602944C, r3
    jsr @r3
    extu.b r13, r4
    mov.b @r10, r0
    tst r0, r0
    bt .L_06029380
    mov #0x5, r3
    mov.l .L_autopilot_place_06029450, r2
    mov.b r3, @r9
    jsr @r2
    mov #0x0, r4
    mov.l .L_attract_cameras_start_06029454, r3
    jsr @r3
    nop
    mov.l .L_records_screen_start_06029458, r2
    jsr @r2
    nop
    bra .L_06029476
    nop
.L_06029380:
    mov.l .L_pool_0602945C, r3
    mov.b @r3, r0
    tst r0, r0
    bt .L_06029464
    mov.b r14, @r9
    mov.l @r15, r2
    mov.b r14, @r2
    mov.l .L_start_setup_06029460, r2
    jsr @r2
    nop
    bra .L_0602946A
    nop
    .balign 4
.L_pool_06029398:
    .4byte HUD_ON
.L_pool_0602939C:
    .4byte HUD_HIDDEN
.L_clear_screens_060293A0:
    .4byte clear_screens
.L_screen_off_060293A4:
    .4byte arcade_crew_chief  /* screen_off, and the crew chief */
.L_pool_060293A8:
    .4byte RIVALS_ON
.L_pool_060293AC:
    .4byte SHARED_MODE
.L_pool_060293B0:
    .4byte SHARED_LINK_PLAYER
.L_link_is_starting_060293B4:
    .4byte link_is_starting
.L_pool_060293B8:
    .4byte SHARED_LINK_NO_RIVALS
.L_pool_060293BC:
    .4byte SHARED_TWO_PLAYER_TYPE
.L_draw_setup_060293C0:
    .4byte draw_setup
.L_TWO_PLAYER_060293C4:
    .4byte TWO_PLAYER
.L_pool_060293C8:
    .4byte FUN_06030AD8
.L_pool_060293CC:
    .4byte main_load_blocks
.L_pool_060293D0:
    .4byte LOAD_PLACE
.L_IS_ATTRACT_060293D4:
    .4byte IS_ATTRACT
.L_pool_060293D8:
    .4byte rank_bin_name
.L_pool_060293DC:
    /* == Ultimate: attract_choice == */
.L_pool_attract_choice_demo_load_at:
    .4byte main_load_attract_half  /* was 0604ECFC, "DEMOTTL.BIN" */
.L_pool_060293E0:
    .4byte screen_bin_name
.L_COURSE_060293E4:
    .4byte COURSE
.L_load_ground_060293E8:
    .4byte load_ground
.L_tuning_tables_060293EC:
    .4byte tuning_tables
.L_pool_060293F0:
    .4byte cmvdata_bin_name
.L_pool_060293F4:
    .4byte main_load_file
.L_recording_start_060293F8:
    .4byte recording_start
.L_pool_060293FC:
    .4byte main_tasks_init
.L_IS_REPLAY_06029400:
    .4byte IS_REPLAY
.L_replay_setup_06029404:
    .4byte replay_setup
.L_race_records_setup_06029408:
    .4byte race_records_setup
.L_screens_setup_0602940C:
    .4byte screens_setup
.L_CAMERA_06029410:
    .4byte CAMERA
.L_CAMERAS_06029414:
    .4byte CAMERAS
.L_pool_06029418:
    .4byte COURSE_OBJECTS_LOADED
.L_course_objects_setup_0602941C:
    .4byte course_objects_setup
.L_ai_cars_setup_06029420:
    .4byte ai_cars_setup
.L_pool_06029424:
    .4byte main_tasks_run
.L_cars_setup_06029428:
    .4byte cars_setup
.L_first_car_tick_0602942C:
    .4byte first_car_tick
.L_pool_06029430:
    .4byte DEBUG_CAMERA_ON
.L_TWO_CARS_06029434:
    .4byte TWO_CARS
.L_RACE_STATE_06029438:
    .4byte RACE_STATE
.L_CURRENT_PLAYER_0602943C:
    .4byte CURRENT_PLAYER
.L_camera_setup_06029440:
    .4byte camera_setup
.L_camera_to_car_06029444:
    .4byte camera_to_car
.L_draw_gearbox_sign_06029448:
    .4byte draw_gearbox_sign
.L_place_lap_setup_0602944C:
    .4byte place_lap_setup
.L_autopilot_place_06029450:
    .4byte autopilot_place
.L_attract_cameras_start_06029454:
    .4byte attract_cameras_start
.L_records_screen_start_06029458:
    .4byte records_screen_start
.L_pool_0602945C:
    .4byte START_IS_SHOWN
.L_start_setup_06029460:
    .4byte start_setup
.L_06029464:
    mov.b r12, @r9
    mov.l @r15, r2
    mov.b r12, @r2
.L_0602946A:
    mov.l .L_pool_06029540, r2
    mov.l .L_pool_06029544, r0
    mov.b @r2, r3
    mov.l .L_pool_06029548, r1
    mov.b @(r0, r3), r3
    mov.b r3, @r1
.L_06029476:
    add #0x1, r13
    mov.l @(4, r15), r2
    extu.b r13, r3
    cmp/ge r2, r3
    bt .L_06029484
    bra .L_06029336
    nop
.L_06029484:
    mov.l .L_IS_REPLAY_0602954C, r3
    mov.b @r3, r1
    tst r1, r1
    bt .L_06029492
    mov.l .L_replay_camera_setup_06029550, r1
    jsr @r1
    nop
.L_06029492:
    mov.l .L_SOUND_ON_06029554, r4
    mov.l .L_IS_REPLAY_0602954C, r3
    mov.b @r3, r0
    tst r0, r0
    bf .L_060294A4
    mov.l .L_IS_ATTRACT_06029558, r2
    mov.b @r2, r0
    tst r0, r0
    bt .L_060294A8
.L_060294A4:
    bra .L_060294AA
    mov.b r14, @r4
.L_060294A8:
    mov.b r12, @r4
.L_060294AA:
    mov #0x8, r2
    mov.l .L_pool_0602955C, r3
    mov.w r2, @r3
    mov.l .L_PAUSED_06029560, r1
    mov.b r14, @r1
    mov.l .L_RESTART_ASKED_06029564, r2
    mov.b r14, @r2
    mov.l .L_START_PAUSES_06029568, r4
    mov.l .L_pool_0602956C, r3
    mov.b @r3, r0
    tst r0, r0
    bt .L_060294C6
    bra .L_060294C8
    mov.b r14, @r4
.L_060294C6:
    mov.b r12, @r4
.L_060294C8:
    mov.b @r10, r0
    tst r0, r0
    bt .L_060294D6
    mov.w .L_wpool_0602953C, r4
    mov.l .L_set_color_offsets_06029570, r3
    jsr @r3
    nop
.L_060294D6:
    mov.l .L_screen_on_06029574, r2
    jsr @r2
    nop
    mov.l .L_pool_06029578, r3
    jsr @r3
    nop
    mov.b @r10, r0
    tst r0, r0
    bt .L_06029502
race_start_attract_song:  /* DEMOTTL.BIN's blocks write over these two instructions */
    mov.l .L_play_song_other_way_0602957C, r3
    /* == Ultimate: attract == */
    mov #32, r4  /* attract demo: track 18 -> 32 */
    add #0x8, r15
    lds.l @r15+, macl
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r3
    mov.l @r15+, r14
.L_06029502:
    mov.l .L_IS_REPLAY_0602954C, r3
    mov.b @r3, r0
    tst r0, r0
    bt .L_06029524
    /* == Ultimate: music_tracks == */
    mov #22, r4
    mov.l .L_play_song_06029580, r2
    add #0x8, r15
    lds.l @r15+, macl
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r2
    mov.l @r15+, r14
.L_06029524:
    mov.l .L_endurance_endurance_entry_06029584, r2
    add #0x8, r15
    lds.l @r15+, macl
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r2
    mov.l @r15+, r14
.L_wpool_0602953C:
    .2byte 0xFF01
.L_wpool_0602953E:
    .2byte 0xFFFF
    .balign 4
.L_pool_06029540:
    .4byte SHARED_COURSE
.L_pool_06029544:
    .4byte DAT_0604ECEA
.L_pool_06029548:
    .4byte main_attract_number
.L_IS_REPLAY_0602954C:
    .4byte IS_REPLAY
.L_replay_camera_setup_06029550:
    .4byte replay_camera_setup
.L_SOUND_ON_06029554:
    .4byte SOUND_ON
.L_IS_ATTRACT_06029558:
    .4byte IS_ATTRACT
.L_pool_0602955C:
    .4byte DEBUG_SECTOR_COUNT
.L_PAUSED_06029560:
    .4byte PAUSED
.L_RESTART_ASKED_06029564:
    .4byte RESTART_ASKED
.L_START_PAUSES_06029568:
    .4byte START_PAUSES
.L_pool_0602956C:
    .4byte main_xband_on
.L_set_color_offsets_06029570:
    .4byte set_color_offsets
.L_screen_on_06029574:
    .4byte screen_on
.L_pool_06029578:
    .4byte main_run_sound_commands
.L_play_song_other_way_0602957C:
    .4byte play_song_other_way
.L_play_song_06029580:
    .4byte play_song
.L_endurance_endurance_entry_06029584:
    /* == Ultimate: endurance == */
    .4byte endurance_endurance_entry  /* was 06030B7C */
