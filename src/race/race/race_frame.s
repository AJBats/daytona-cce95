/* race_frame: CCE's 06028000-06028DC9
 * The race program's main step, called once a loop by the main program; r4 not 0 starts over.
 * Runs the phase (RACE_PHASE), one-player or two-player race, pause and START, then draws.
 * Returns 0 to go on, else how the race ended. */

/* Ultimate, reflection:
 * Rear and side window reflection DUSA's way (DUSA 0601BDEC, 06006F3C), at
 * 30 Hz.
 *
 * DUSA draws the windows with one 80x40 texture and re-uploads it every frame
 * from an 80-row sky strip in work RAM (a 40-row image stored twice, 40 bytes
 * a row), starting at byte (V/4) x 80 + H/2: two rows per V/4 step, so the
 * window scrolls through the whole image before V wraps, and H carries on
 * into the next rows. Its car tick only moves the scroll (0601BDEC), per
 * 20 Hz tick:
 *   V += km/h / 32 + 1, and V -= 80 once V > 80 (unsigned)
 *   H += 2 while the heading decreases, -= 2 while it increases;
 *   H = 0 once H > 0xA0 (unsigned)
 * and the frame's end flags the upload (060079A6, bit 0x20000000 of
 * 0605B6D8); its VBlank-IN handler (06006F3C, installed at 06004B2C) works
 * out the start and DMAs the 1600 bytes into the texture (06007058, through
 * 0602766C, SCU level 0), between frames, when VDP1 isn't drawing. A CPU
 * that touches VDP1's VRAM while it draws slows the drawing.
 * tools/car_convert.py puts the strip in PLCAR09.MDL (+0x156C) and gives the
 * window texture table entry 48, which the loader points at VRAM.
 * 30 Hz: the state is kept x3, V3 += 2 x (km/h / 32 + 1) wrapping at 240,
 * H3 +-4 reset past 480; start byte (V3 / 12) x 80 + H3 / 6, less 1600 when
 * it reaches the second copy (the same pixels), so the copy never runs past
 * the strip as DUSA's can at the top of the range.
 *
 * Runs for player 1 when the car is DUSA's (PLCAR09: the secret car, or
 * the Hornet with DUSA's car chosen, patches/car_choice.s; any other car's
 * texture 48 is its own, and copying the strip over it scrambled it), every tick
 * whatever the camera, as DUSA runs it in its car tick: the race loop's
 * call to player 1's car effects (06037E28, from 0602831A, in races and the
 * attract) goes through reflect_tick. So does the two-player loop's call
 * for each player (from 0602891A, r4 = player), which goes on to
 * reflect_2p in the race block; a camera script (the rolling start) used
 * to hold the window still until the chase camera took over. The upload goes into slot 0 of the
 * race block's window slots (src/race_block.s, 06018710: source, window,
 * bytes), which its win_upload DMAs at the race's list copy in VBlank-IN
 * (patches/vdp1x.s). Without the block (the attract before the first race:
 * CCE's loader copies SCREEN.BIN's blocks in at a race start) the window is
 * copied now, by the slave CPU (win_copy), which is idle at the tick's start:
 * on the master the byte copy into VDP1's VRAM took 0.66 ms a tick
 * (calibrated Mednafen), with the master the attract's limit. The race
 * block's first byte, 0x52, tells; before the first race those bytes are the
 * main program's zeros.
 * Caves: after patches/rotation_clamp.s in the unreferenced 0603C304
 * function; reflect_tick and the scroll state in the unreferenced function
 * at 0603C796, up to its literals (0603C7E0, which 0603C5CC reads; nothing
 * branches or points into 0603C796-0603C7DF); win_copy in what was the
 * slave's copy of the car draw (patches/car_job.s), at 0603E684.
 */

    .global race_frame
race_frame:
    mov.l r14, @-r15
    tst r4, r4
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov #0x0, r12
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    sts.l macl, @-r15
    add #-0xC, r15
    mov.l .L_RACE_RESULT_060281AC, r10
    mov.b r12, @r10
    mov.l .L_RACE_STATE_060281B0, r11
    bt/s .L_0602803E
    mov #0x1, r14
    mov.l .L_clear_more_memory_060281B4, r3
    jsr @r3
    nop
    mov.l .L_RACE_PHASE_060281B8, r2
    mov r12, r0
    mov.l .L_pool_060281BC, r3
    mov.b r12, @r2
    mov.b r12, @r11
    mov.b r0, @(1, r11)
    mov.b r0, @r3
    mov.l .L_pool_060281C0, r1
    mov.l .L_pool_060281C4, r2
    mov.b r0, @r1
    mov.b r14, @r2
.L_0602803E:
    mov #0x3, r8
    mov.l .L_pool_060281D0, r1
    mov.l .L_pool_060281C8, r3
    mov.l .L_pool_060281CC, r2
    mov.b @r3, r0
    and #0xFE, r0
    mov.b r0, @r3
    mov.b r12, @r2
    mov.b @r1, r3
    cmp/ge r8, r3
    bf .L_06028080
    mov.l .L_pool_060281C4, r3
    mov.b @r3, r0
    tst r0, r0
    bt .L_06028080
    mov.l .L_pads_read_060281D4, r2
    jsr @r2
    nop
    mov.l .L_link_check_step_060281D8, r3
    jsr @r3
    nop
    cmp/eq #0x1, r0
    bt .L_06028074
    cmp/eq #0x2, r0
    bt .L_0602807C
    bra .L_06028080
    nop
.L_06028074:
    mov.l .L_RACE_PHASE_060281B8, r3
    mov #0x7, r2
    bra .L_06028080
    mov.b r2, @r3
.L_0602807C:
    mov #0x5, r0
    mov.b r0, @r10
.L_06028080:
    mov.l .L_FADE_STATE_060281DC, r4
    mov.l .L_pool_060281E0, r13
    mov.l .L_RACE_PHASE_060281B8, r2
    mov.b @r2, r0
    extu.b r0, r0
    cmp/eq #0x0, r0
    bt/s .L_060280BC
    mov #0x2, r9
    cmp/eq #0x1, r0
    bt .L_0602812E
    cmp/eq #0x2, r0
    bt .L_06028144
    cmp/eq #0x3, r0
    bt .L_06028158
    cmp/eq #0x4, r0
    bt .L_06028170
    cmp/eq #0x5, r0
    bt .L_06028124
    cmp/eq #0x6, r0
    bf .L_060280AC
    bra .L_06028D2E
    nop
.L_060280AC:
    cmp/eq #0x7, r0
    bt .L_0602811A
    cmp/eq #0x8, r0
    bf .L_060280B8
    bra .L_06028CCA
    nop
.L_060280B8:
    bra .L_06028D3A
    nop
.L_060280BC:
    mov.l .L_IS_ATTRACT_060281E4, r3
    mov.b @r3, r1
    tst r1, r1
    bt .L_060280F2
    mov.l .L_attract_settings_060281E8, r1
    jsr @r1
    nop
    mov.l .L_pool_060281EC, r3
    jsr @r3
    nop
    mov.l .L_pool_060281F0, r4
.L_060280D2:
    mov.b @r4, r3
    extu.b r3, r3
    and r14, r3
    cmp/eq r14, r3
    bt .L_060280D2
    mov.b r14, @r4
    mov #0x19, r3
    mov.l .L_pool_060281F4, r2
    mov.b r3, @r2
.L_060280E4:
    mov.b @r4, r0
    extu.b r0, r0
    tst r14, r0
    bf .L_060280E4
    mov.l .L_pool_060281F8, r3
    bra .L_060280F6
    mov.b r12, @r3
.L_060280F2:
    mov.l .L_pool_060281BC, r1
    mov.b r12, @r1
.L_060280F6:
    mov.l .L_pool_060281FC, r2
    mov.l .L_COURSE_06028200, r0
    mov.b @r2, r3
    mov.b r3, @r0
    mov.l .L_pool_060281D0, r3
    mov.b @r3, r1
    cmp/ge r8, r1
    bf .L_0602810C
    mov.l .L_RACE_PHASE_060281B8, r1
    bra .L_06028110
    mov.b r14, @r1
.L_0602810C:
    mov.l .L_RACE_PHASE_060281B8, r2
    mov.b r9, @r2
.L_06028110:
    mov.l .L_pool_06028204, r3
    mov.b r14, @r3
    mov.l .L_pool_06028208, r2
    bra .L_06028D3A
    mov.b r14, @r2
.L_0602811A:
    mov.l .L_link_lost_wait_0602820C, r3
    jsr @r3
    nop
    bra .L_06028D3A
    nop
.L_06028124:
    mov.l .L_does_nothing_06028210, r3
    jsr @r3
    nop
    bra .L_06028D3A
    nop
.L_0602812E:
    mov.l .L_link_exchange_settings_06028214, r3
    jsr @r3
    nop
    exts.b r0, r0
    tst r0, r0
    bt .L_0602813E
    bra .L_06028D3A
    nop
.L_0602813E:
    mov.l .L_RACE_PHASE_060281B8, r3
    bra .L_06028D3A
    mov.b r9, @r3
.L_06028144:
    bsr race_load
    nop
    mov.l .L_RACE_PHASE_060281B8, r2
    mov.b @r2, r1
    mov.l .L_fade_out_06028218, r3
    add #0x1, r1
    jsr @r3
    mov.b r1, @r2
    bra .L_06028D3A
    nop
.L_06028158:
    mov.b @r4, r3
    tst r3, r3
    bt .L_06028162
    bra .L_06028D3A
    nop
.L_06028162:
    mov.l .L_race_start_0602821C, r1
    jsr @r1
    nop
    mov.l .L_RACE_PHASE_060281B8, r1
    mov #0x4, r2
    bra .L_06028D3A
    mov.b r2, @r1
.L_06028170:
    mov.l .L_ai_split_tick_start_06028220, r3
    jsr @r3
    nop
    mov.l .L_render_start_both_06028224, r3
    jsr @r3
    nop
    mov.l .L_pool_060281D0, r3
    mov r12, r0
    mov.b r0, @(8, r15)
    mov r12, r0
    mov.b r0, @(9, r15)
    mov.b @r3, r0
    cmp/eq #0x0, r0
    bt .L_06028228
    cmp/eq #0x1, r0
    bt .L_06028228
    cmp/eq #0x2, r0
    bf .L_06028198
    bra .L_060287FC
    nop
.L_06028198:
    cmp/eq #0x3, r0
    bf .L_060281A0
    bra .L_06028C74
    nop
.L_060281A0:
    cmp/eq #0x4, r0
    bf .L_060281A8
    bra .L_06028C74
    nop
.L_060281A8:
    bra .L_06028C9C
    nop
    .balign 4
.L_RACE_RESULT_060281AC:
    .4byte RACE_RESULT
.L_RACE_STATE_060281B0:
    .4byte RACE_STATE
.L_clear_more_memory_060281B4:
    .4byte clear_more_memory
.L_RACE_PHASE_060281B8:
    .4byte RACE_PHASE
.L_pool_060281BC:
    .4byte 0x06054924
.L_pool_060281C0:
    .4byte 0x0601335F
.L_pool_060281C4:
    .4byte 0x0605492B
.L_pool_060281C8:
    .4byte 0x06011F98
.L_pool_060281CC:
    .4byte 0x06011FB8
.L_pool_060281D0:
    .4byte 0x002FC233
.L_pads_read_060281D4:
    .4byte pads_read
.L_link_check_step_060281D8:
    .4byte link_check_step
.L_FADE_STATE_060281DC:
    .4byte FADE_STATE
.L_pool_060281E0:
    .4byte 0x002FD5BE
.L_IS_ATTRACT_060281E4:
    .4byte IS_ATTRACT
.L_attract_settings_060281E8:
    .4byte attract_settings
.L_pool_060281EC:
    .4byte 0x06008442
.L_pool_060281F0:
    .4byte 0x20100063
.L_pool_060281F4:
    .4byte 0x2010001F
.L_pool_060281F8:
    .4byte 0x060133F7
.L_pool_060281FC:
    .4byte 0x002FC22F
.L_COURSE_06028200:
    .4byte COURSE
.L_pool_06028204:
    .4byte 0x0605492D
.L_pool_06028208:
    .4byte 0x0605492E
.L_link_lost_wait_0602820C:
    .4byte link_lost_wait
.L_does_nothing_06028210:
    .4byte does_nothing
.L_link_exchange_settings_06028214:
    .4byte link_exchange_settings
.L_fade_out_06028218:
    .4byte fade_out
.L_race_start_0602821C:
    .4byte race_start
.L_ai_split_tick_start_06028220:
    /* == Ultimate: ai_split == */
    .4byte ai_split_tick_start  /* was 0600730A */
.L_render_start_both_06028224:
    .4byte render_start_both
.L_06028228:
    mov.b @r11, r0
    extu.b r0, r0
    cmp/eq #0x3, r0
    bt .L_0602825C
    cmp/eq #0x4, r0
    bt .L_0602825C
    cmp/eq #0x5, r0
    bt .L_0602825C
    cmp/eq #0x6, r0
    bt .L_0602825C
    cmp/eq #0x8, r0
    bt .L_0602825C
    cmp/eq #0x9, r0
    bt .L_0602825C
    cmp/eq #0xA, r0
    bt .L_0602825C
    cmp/eq #0xB, r0
    bt .L_0602825C
    bra .L_06028250
    nop
.L_06028250:
    mov.l .L_pool_060282D0, r3
    mov.b @r3, r1
    tst r1, r1
    bt .L_0602825C
    mov r14, r0
    mov.b r0, @(8, r15)
.L_0602825C:
    mov.l .L_PAUSED_060282D4, r3
    mov.b @r3, r1
    tst r1, r1
    bt .L_0602827E
    mov.l .L_PAUSED_BY_060282D8, r1
    mov.b @r1, r4
    mov.l .L_pause_step_060282E0, r3
    mov r4, r2
    shll r4
    add r2, r4
    mov.l .L_PADS_060282DC, r2
    shll2 r4
    exts.b r4, r4
    jsr @r3
    add r2, r4
    bra .L_0602875E
    nop
.L_0602827E:
    mov.l .L_autopilot_step_060282E4, r1
    jsr @r1
    nop
    mov.l .L_TWO_CARS_060282E8, r3
    mov.b @r3, r0
    tst r0, r0
    bt .L_06028292
    mov.l .L_second_car_tick_start_060282EC, r2
    jsr @r2
    nop
.L_06028292:
    mov.b r12, @r15
    mov.l .L_tunnel_echo_step_060282F0, r3
    jsr @r3
    mov #0x0, r4
    mov.l .L_COURSE_OBJECTS_ON_060282F4, r2
    mov.l .L_ENGINE_SOUND_ON_060282F8, r3
    mov.b r14, @r2
    mov.b r14, @r3
    mov.l .L_CAMERAS_060282FC, r1
    mov.l .L_CAMERA_06028300, r2
    mov.l r1, @r2
    mov.l .L_CARS_06028304, r3
    mov.l .L_CAMERA_CAR_06028308, r0
    mov.l .L_CURRENT_PLAYER_0602830C, r1
    mov.l r3, @r0
    mov.b @r15, r2
    mov.b r2, @r1
    mov.l .L_PLAYER_RECORDS_06028310, r3
    mov.l .L_PLAYER_RECORD_06028314, r2
    mov.l r3, @r2
    mov.b @r11, r0
    extu.b r0, r0
    cmp/eq #0x4, r0
    bt .L_06028324
    cmp/eq #0x6, r0
    bt .L_06028324
    cmp/eq #0xB, r0
    bt .L_06028324
    bra .L_06028318
    nop
.L_wpool_060282CE:
    .2byte 0xFFFF
    .balign 4
.L_pool_060282D0:
    .4byte 0x0605223D
.L_PAUSED_060282D4:
    .4byte PAUSED
.L_PAUSED_BY_060282D8:
    .4byte PAUSED_BY
.L_PADS_060282DC:
    .4byte PADS
.L_pause_step_060282E0:
    .4byte pause_step
.L_autopilot_step_060282E4:
    .4byte autopilot_step
.L_TWO_CARS_060282E8:
    .4byte TWO_CARS
.L_second_car_tick_start_060282EC:
    .4byte second_car_tick_start
.L_tunnel_echo_step_060282F0:
    .4byte tunnel_echo_step
.L_COURSE_OBJECTS_ON_060282F4:
    .4byte COURSE_OBJECTS_ON
.L_ENGINE_SOUND_ON_060282F8:
    .4byte ENGINE_SOUND_ON
.L_CAMERAS_060282FC:
    .4byte CAMERAS
.L_CAMERA_06028300:
    .4byte CAMERA
.L_CARS_06028304:
    .4byte CARS
.L_CAMERA_CAR_06028308:
    .4byte CAMERA_CAR
.L_CURRENT_PLAYER_0602830C:
    .4byte CURRENT_PLAYER
.L_PLAYER_RECORDS_06028310:
    .4byte PLAYER_RECORDS
.L_PLAYER_RECORD_06028314:
    .4byte PLAYER_RECORD
.L_06028318:
    mov.l .L_reflection_reflect_tick_06028350, r2
    jsr @r2
    mov #0x0, r4
    mov.l .L_place_lap_step_06028354, r3
    jsr @r3
    mov #0x0, r4
.L_06028324:
    mov.l .L_hood_step_06028358, r3
    jsr @r3
    nop
    mov.b @(8, r15), r0
    tst r0, r0
    bt .L_06028336
    mov.l .L_speed_and_gear_step_0602835C, r3
    jsr @r3
    mov #0x0, r4
.L_06028336:
    mov.b @r11, r0
    extu.b r0, r0
    mov #0xC, r1
    cmp/hs r1, r0
    bf .L_06028344
    bra .L_06028620
    nop
.L_06028344:
    shll r0
    mov r0, r1
    mova .L_pool_06028360, r0
    mov.w @(r0, r1), r0
    braf r0
    nop
.L_base_06028360:  /* the table below counts from here */
    .balign 4
.L_reflection_reflect_tick_06028350:
    /* == Ultimate: reflection == */
    .4byte reflection_reflect_tick  /* was 06037E28: one-player race loop */
.L_place_lap_step_06028354:
    .4byte place_lap_step
.L_hood_step_06028358:
    .4byte hood_step
.L_speed_and_gear_step_0602835C:
    .4byte speed_and_gear_step
.L_pool_06028360:
    .2byte .L_06028382 - .L_base_06028360
    .2byte .L_06028396 - .L_base_06028360
    .2byte .L_0602841E - .L_base_06028360
    .2byte .L_06028436 - .L_base_06028360
    .2byte .L_0602847C - .L_base_06028360
    .2byte .L_060284A4 - .L_base_06028360
    .2byte .L_060284EC - .L_base_06028360
    .2byte .L_06028620 - .L_base_06028360
    .2byte .L_06028538 - .L_base_06028360
    .2byte .L_060285D8 - .L_base_06028360
    .2byte .L_06028604 - .L_base_06028360
    .2byte .L_06028378 - .L_base_06028360
.L_06028378:
    mov.l .L_debug_camera_step_06028548, r2
    jsr @r2
    mov #0x0, r4
    bra .L_06028620
    nop
.L_06028382:
    mov #0x1, r5
    mov.l .L_start_step_0602854C, r2
    jsr @r2
    mov #0x0, r4
    tst r0, r0
    bf .L_06028392
    bra .L_06028620
    nop
.L_06028392:
    bra .L_06028620
    mov.b r14, @r11
.L_06028396:
    mov.l .L_IS_REPLAY_06028550, r3
    mov.b @r3, r0
    tst r0, r0
    bt .L_060283A8
    mov.l .L_replay_controls_step_06028554, r2
    jsr @r2
    nop
    bra .L_060283AE
    nop
.L_060283A8:
    mov.l .L_replay_car_camera_step_06028558, r2
    jsr @r2
    mov #0x0, r4
.L_060283AE:
    mov.l .L_race_time_step_0602855C, r3
    jsr @r3
    mov #0x0, r4
    mov.l .L_pool_06028560, r3
    mov.b @r3, r0
    tst r0, r0
    bt .L_0602840C
    mov.l .L_laps_done_06028564, r2
    jsr @r2
    nop
    tst r0, r0
    bt .L_060283EC
    mov.b r8, @r11
    mov.l .L_TWO_CARS_06028568, r3
    mov.b r12, @r3
    mov.l .L_SOUND_ON_0602856C, r2
    mov.b r12, @r2
    mov.l .L_START_PAUSES_06028570, r1
    mov.b r12, @r1
    mov.l .L_IS_REPLAY_06028550, r3
    mov.b @r3, r0
    tst r0, r0
    bt .L_060283EC
    mov #0xA, r2
    mov.b r2, @r11
    mov.l .L_pool_06028574, r2
    jsr @r2
    nop
    mov.l .L_show_car_from_outside_06028578, r3
    jsr @r3
    nop
.L_060283EC:
    mov.l .L_time_is_up_0602857C, r1
    jsr @r1
    nop
    tst r0, r0
    bt .L_0602840C
    mov #0x4, r1
    mov.l .L_START_PAUSES_06028570, r3
    mov.b r1, @r11
    mov.b r12, @r3
    mov.l .L_IS_REPLAY_06028550, r2
    mov.b @r2, r0
    tst r0, r0
    bt .L_0602840C
    mov.l .L_pool_06028574, r1
    jsr @r1
    mov.b r8, @r10
.L_0602840C:
    mov.l .L_pit_check_06028580, r3
    jsr @r3
    mov #0x0, r4
    tst r0, r0
    bf .L_0602841A
    bra .L_06028620
    nop
.L_0602841A:
    bra .L_06028620
    mov.b r9, @r11
.L_0602841E:
    mov.l .L_race_time_step_0602855C, r2
    jsr @r2
    mov #0x0, r4
    mov.l .L_pit_stop_step_06028584, r3
    jsr @r3
    mov #0x0, r4
    tst r0, r0
    bf .L_06028432
    bra .L_06028620
    nop
.L_06028432:
    bra .L_06028620
    mov.b r14, @r11
.L_06028436:
    mov.l .L_ENGINE_SOUND_ON_06028588, r2
    mov.l .L_goal_step_0602858C, r3
    mov.b r12, @r2
    jsr @r3
    mov #0x0, r4
    tst r0, r0
    bf .L_06028448
    bra .L_06028620
    nop
.L_06028448:
    mov.l .L_pool_06028590, r2
    mov.b @r2, r3
    tst r3, r3
    bf .L_06028466
    mov.l .L_results_screen_start_06028594, r1
    jsr @r1
    nop
    mov.l .L_play_song_other_way_06028598, r3
    jsr @r3
    mov #0x14, r4
    mov.l .L_COURSE_OBJECTS_ON_0602859C, r3
    mov #0x6, r2
    mov.b r2, @r11
    bra .L_06028620
    mov.b r12, @r3
.L_06028466:
    mov.l .L_save_result_and_record_060285A0, r1
    jsr @r1
    nop
    mov.l .L_pool_060285A4, r2
    mov.b @r2, r0
    tst r0, r0
    bt .L_06028478
    bra .L_06028618
    nop
.L_06028478:
    bra .L_06028620
    mov.b r14, @r10
.L_0602847C:
    mov.l .L_ENGINE_SOUND_ON_06028588, r3
    mov.l .L_race_end_camera_step_060285A8, r2
    jsr @r2
    mov.b r12, @r3
    tst r0, r0
    bf .L_0602848C
    bra .L_06028620
    nop
.L_0602848C:
    mov.l .L_results_screen_start_06028594, r2
    jsr @r2
    nop
    mov #0x6, r1
    mov.l .L_COURSE_OBJECTS_ON_0602859C, r3
    mov.b r1, @r11
    mov.b r12, @r3
    mov.l .L_play_song_other_way_06028598, r2
    jsr @r2
    mov #0x14, r4
    bra .L_06028620
    nop
.L_060284A4:
    mov.l .L_ENGINE_SOUND_ON_06028588, r2
    mov.b r12, @r2
    mov.l .L_START_PAUSES_06028570, r3
    mov.l .L_pool_060285AC, r1
    jsr @r1
    mov.b r12, @r3
    mov r0, r4
    cmp/eq #0x1, r0
    bt .L_060284C2
    cmp/eq #0x2, r0
    bt .L_060284C8
    cmp/eq #0x3, r0
    bt .L_060284D0
    bra .L_060284D6
    nop
.L_060284C2:
    mov.l .L_ATTRACT_RESULT_060285B0, r3
    bra .L_060284D6
    mov.b r14, @r3
.L_060284C8:
    mov.l .L_ATTRACT_RESULT_060285B0, r1
    mov.b r9, @r1
    bra .L_060284D6
    mov.b r8, @r13
.L_060284D0:
    mov.l .L_ATTRACT_RESULT_060285B0, r2
    mov.b r9, @r2
    mov.b r12, @r13
.L_060284D6:
    tst r4, r4
    bf .L_060284DE
    bra .L_06028620
    nop
.L_060284DE:
    mov.l .L_fade_out_060285B4, r3
    jsr @r3
    nop
    mov.l .L_RACE_PHASE_060285B8, r3
    mov #0x6, r2
    bra .L_06028620
    mov.b r2, @r3
.L_060284EC:
    mov.l .L_COURSE_OBJECTS_ON_0602859C, r0
    mov.b r12, @r0
    mov.l .L_ENGINE_SOUND_ON_06028588, r3
    mov.l .L_results_screen_step_060285BC, r2
    jsr @r2
    mov.b r12, @r3
    tst r0, r0
    bf .L_06028500
    bra .L_06028620
    nop
.L_06028500:
    mov.l .L_RACE_CLOCK_060285C0, r1
    mov.w @r1, r2
    cmp/pl r2
    bt .L_0602851E
    mov.l .L_pool_060285C4, r3
    mov.b @r3, r0
    tst r0, r0
    bt .L_0602851A
    mov.l .L_save_result_060285C8, r2
    jsr @r2
    nop
    bra .L_06028620
    mov.b r14, @r10
.L_0602851A:
    bra .L_06028620
    mov.b r8, @r10
.L_0602851E:
    mov.l .L_RACE_PLACE_060285CC, r2
    mov.b @r2, r3
    extu.b r3, r3
    cmp/gt r8, r3
    bt .L_06028534
    mov.l .L_camera_ending_select_060285D0, r3
    jsr @r3
    nop
    mov #0x8, r2
    bra .L_06028620
    mov.b r2, @r11
.L_06028534:
    bra .L_06028620
    mov.b r14, @r10
.L_06028538:
    mov.l .L_ending_tick_060285D4, r3
    jsr @r3
    nop
    tst r0, r0
    bt .L_06028620
    mov #0x9, r3
    bra .L_06028620
    mov.b r3, @r11
    .balign 4
.L_debug_camera_step_06028548:
    .4byte debug_camera_step
.L_start_step_0602854C:
    .4byte start_step
.L_IS_REPLAY_06028550:
    .4byte IS_REPLAY
.L_replay_controls_step_06028554:
    .4byte replay_controls_step
.L_replay_car_camera_step_06028558:
    .4byte replay_car_camera_step
.L_race_time_step_0602855C:
    .4byte race_time_step
.L_pool_06028560:
    .4byte 0x0605492D
.L_laps_done_06028564:
    .4byte laps_done
.L_TWO_CARS_06028568:
    .4byte TWO_CARS
.L_SOUND_ON_0602856C:
    .4byte SOUND_ON
.L_START_PAUSES_06028570:
    .4byte START_PAUSES
.L_pool_06028574:
    .4byte 0x06007CCC
.L_show_car_from_outside_06028578:
    .4byte show_car_from_outside
.L_time_is_up_0602857C:
    .4byte time_is_up
.L_pit_check_06028580:
    .4byte pit_check
.L_pit_stop_step_06028584:
    .4byte pit_stop_step
.L_ENGINE_SOUND_ON_06028588:
    .4byte ENGINE_SOUND_ON
.L_goal_step_0602858C:
    .4byte goal_step
.L_pool_06028590:
    .4byte 0x002FC233
.L_results_screen_start_06028594:
    .4byte results_screen_start
.L_play_song_other_way_06028598:
    .4byte play_song_other_way
.L_COURSE_OBJECTS_ON_0602859C:
    .4byte COURSE_OBJECTS_ON
.L_save_result_and_record_060285A0:
    .4byte save_result_and_record
.L_pool_060285A4:
    .4byte 0x06013362
.L_race_end_camera_step_060285A8:
    .4byte race_end_camera_step
.L_pool_060285AC:
    /* == Ultimate: attract == */
    /* The attract's tick (06031DFA, called through this literal) runs from */
    /* src/attract.c's blob in work RAM (DEMOTTL.BIN, loaded with the attract): */
    /* CCE's tick, then DUSA's camera. */
    .4byte 0x002E2780  /* was 06031DFA */
.L_ATTRACT_RESULT_060285B0:
    .4byte ATTRACT_RESULT
.L_fade_out_060285B4:
    .4byte fade_out
.L_RACE_PHASE_060285B8:
    .4byte RACE_PHASE
.L_results_screen_step_060285BC:
    .4byte results_screen_step
.L_RACE_CLOCK_060285C0:
    .4byte RACE_CLOCK
.L_pool_060285C4:
    .4byte 0x06051F41
.L_save_result_060285C8:
    .4byte save_result
.L_RACE_PLACE_060285CC:
    .4byte RACE_PLACE
.L_camera_ending_select_060285D0:
    /* == Ultimate: camera == */
    /* CCE's ending on CCE's camera. After a top-three finish the race (state 8, */
    /* set up by 0603209C from 06028528) plays the victory lane with the staff */
    /* roll: a director (06031F2C) cuts between fixed trackside shots (types 1 */
    /* and 3: a position from the course's table, offset z from it) and keyframe */
    /* scripts (type 2), from the course's lists at 002E0C6C-002E0FA0. No shot */
    /* is the chase. The setup's camera reset (0602FB94, 0602FCD4) copies view */
    /* 2's offset from the view table, and no shot sets y after it: the fixed */
    /* shots take it as it is, and the scripts too, since the goal's script last */
    /* left the blend with nothing to undo. With DUSA's framing in the table that */
    /* was our chase y, -0.314 for CCE's -1.6, and every shot sat 1.29 units */
    /* lower than CCE placed it, through the road in places. The shots were made */
    /* for CCE's lens and projection centre as well. So the ending takes CCE's */
    /* camera whole, as replays do: CCE's framing into the view table, the */
    /* scripts' y literals, the lens the setup sets (06034CEC reads 06034D6A), */
    /* the projection centre and the cce_camera flag (cce_view), and the blend */
    /* then stands aside. The VDP1 setup isn't run again: CCE's centre goes into */
    /* the live local coordinates (0601BD2E, the template's copy). The next */
    /* race's render setup writes its own framing. */
    .4byte camera_ending_select  /* was 0603209C, the ending's setup */
.L_ending_tick_060285D4:
    .4byte ending_tick
.L_060285D8:
    mov.l .L_ENGINE_SOUND_ON_06028684, r1
    mov.l .L_fade_out_step_06028688, r3
    jsr @r3
    mov.b r12, @r1
    tst r0, r0
    bt .L_06028620
    mov.l .L_pool_0602868C, r3
    mov.b @r3, r0
    tst r0, r0
    bt .L_060285F2
    mov.b r8, @r10
    bra .L_060285F4
    mov.b r9, @r13
.L_060285F2:
    mov.b r14, @r10
.L_060285F4:
    mov.l .L_check_all_courses_won_06028690, r3
    jsr @r3
    nop
    tst r0, r0
    bt .L_06028620
    mov #0x4, r3
    bra .L_06028620
    mov.b r3, @r10
.L_06028604:
    mov.l .L_ENGINE_SOUND_ON_06028684, r1
    mov.l .L_fade_out_hud_off_step_06028694, r3
    jsr @r3
    mov.b r12, @r1
    tst r0, r0
    bt .L_06028620
    mov.l .L_pool_0602868C, r3
    mov.b @r3, r0
    tst r0, r0
    bt .L_0602861E
.L_06028618:
    mov.b r8, @r10
    bra .L_06028620
    mov.b r9, @r13
.L_0602861E:
    mov.b r14, @r10
.L_06028620:
    mov.l .L_TWO_CARS_06028698, r3
    mov.b @r3, r0
    tst r0, r0
    bt .L_060286DC
    mov.l .L_pool_0602869C, r2
    jsr @r2
    nop
    mov r14, r4
    mov.l .L_CAMERA_2_060286A0, r3
    mov.l .L_CAMERA_060286A4, r2
    mov.l .L_CAR_2_060286A8, r1
    mov.l r3, @r2
    mov.l .L_CAMERA_CAR_060286AC, r0
    mov.l r1, @r0
    mov.l .L_CURRENT_PLAYER_060286B0, r3
    mov.b r4, @r3
    mov.l .L_PLAYER_RECORD_2_060286B4, r2
    mov.l .L_PLAYER_RECORD_060286B8, r1
    mov.l r2, @r1
    mov.b @(1, r11), r0
    extu.b r0, r0
    cmp/eq #0x0, r0
    bt .L_0602865A
    cmp/eq #0x1, r0
    bt .L_0602866C
    cmp/eq #0x2, r0
    bt .L_060286C8
    bra .L_060286DC
    nop
.L_0602865A:
    mov #0x0, r5
    mov.l .L_start_step_060286BC, r3
    jsr @r3
    mov #0x1, r4
    tst r0, r0
    bt .L_060286DC
    mov r14, r0
    bra .L_060286DC
    mov.b r0, @(1, r11)
.L_0602866C:
    mov.l .L_second_car_lap_step_060286C0, r2
    jsr @r2
    nop
    mov.l .L_pit_check_060286C4, r3
    jsr @r3
    mov #0x1, r4
    tst r0, r0
    bt .L_060286DC
    mov r9, r0
    bra .L_060286DC
    mov.b r0, @(1, r11)
.L_wpool_06028682:
    .2byte 0xFFFF
    .balign 4
.L_ENGINE_SOUND_ON_06028684:
    .4byte ENGINE_SOUND_ON
.L_fade_out_step_06028688:
    .4byte fade_out_step
.L_pool_0602868C:
    .4byte 0x06013362
.L_check_all_courses_won_06028690:
    .4byte check_all_courses_won
.L_fade_out_hud_off_step_06028694:
    .4byte fade_out_hud_off_step
.L_TWO_CARS_06028698:
    .4byte TWO_CARS
.L_pool_0602869C:
    .4byte 0x0600751C
.L_CAMERA_2_060286A0:
    .4byte CAMERA_2
.L_CAMERA_060286A4:
    .4byte CAMERA
.L_CAR_2_060286A8:
    .4byte CAR_2
.L_CAMERA_CAR_060286AC:
    .4byte CAMERA_CAR
.L_CURRENT_PLAYER_060286B0:
    .4byte CURRENT_PLAYER
.L_PLAYER_RECORD_2_060286B4:
    .4byte PLAYER_RECORD_2
.L_PLAYER_RECORD_060286B8:
    .4byte PLAYER_RECORD
.L_start_step_060286BC:
    .4byte start_step
.L_second_car_lap_step_060286C0:
    .4byte second_car_lap_step
.L_pit_check_060286C4:
    .4byte pit_check
.L_060286C8:
    mov.l .L_second_car_lap_step_0602878C, r2
    jsr @r2
    nop
    mov.l .L_pit_stop_step_06028790, r3
    jsr @r3
    mov #0x1, r4
    tst r0, r0
    bt .L_060286DC
    mov r14, r0
    mov.b r0, @(1, r11)
.L_060286DC:
    mov.l .L_CAMERAS_06028794, r2
    mov.l .L_CAMERA_06028798, r3
    mov.l .L_CARS_0602879C, r1
    mov.l r2, @r3
    mov.l .L_CAMERA_CAR_060287A0, r0
    mov.l r1, @r0
    mov.l .L_CURRENT_PLAYER_060287A4, r3
    mov.b r12, @r3
    mov.l .L_PLAYER_RECORDS_060287A8, r2
    mov.l .L_PLAYER_RECORD_060287AC, r1
    mov.l .L_ENGINE_SOUND_ON_060287B0, r3
    mov.l r2, @r1
    mov.b @r3, r0
    tst r0, r0
    bt .L_06028700
    mov.l .L_engine_sound_step_060287B4, r2
    jsr @r2
    mov #0x0, r4
.L_06028700:
    mov.l .L_PADS_060287B8, r3
    mov.w @(2, r3), r0
    mov.w .L_wpool_0602878A, r2
    extu.w r0, r0
    tst r2, r0
    bt .L_06028742
    mov.l .L_START_PAUSES_060287BC, r1
    mov.b @r1, r0
    tst r0, r0
    bt .L_06028742
    mov.l .L_pool_060287C0, r3
    jsr @r3
    mov #0x1, r4
    mov.l .L_pool_060287C4, r2
    jsr @r2
    nop
    mov.l .L_stop_sounds_060287C8, r3
    jsr @r3
    nop
    mov.l .L_pool_060287C4, r2
    jsr @r2
    nop
    mov.l .L_pool_060287CC, r3
    mov #0x1E, r6
    mov #0x0, r5
    jsr @r3
    mov r5, r4
    mov.l .L_pool_060287D0, r2
    mov.l .L_PAUSED_BY_060287D4, r3
    mov.b r14, @r2
    mov.b r12, @r3
    mov.l .L_PAUSED_060287D8, r1
    mov.b r14, @r1
.L_06028742:
    mov.l .L_one_player_cars_step_060287DC, r3
    jsr @r3
    nop
    mov.l .L_pool_060287E0, r3
    mov.b @r3, r0
    tst r0, r0
    bt .L_0602875E
    mov.l .L_COURSE_OBJECTS_ON_060287E4, r2
    mov.b @r2, r0
    tst r0, r0
    bt .L_0602875E
    mov.l .L_course_objects_step_060287E8, r3
    jsr @r3
    nop
.L_0602875E:
    mov.l .L_draw_view_060287EC, r2
    jsr @r2
    nop
    mov.l .L_RACE_DRAW_OFF_060287F0, r2
    mov.b @r2, r3
    tst r3, r3
    bt .L_06028770
    bra .L_06028C9C
    nop
.L_06028770:
    mov.l .L_hud_step_060287F4, r1
    jsr @r1
    nop
    mov.b @(8, r15), r0
    tst r0, r0
    bf .L_06028780
    bra .L_06028C9C
    nop
.L_06028780:
    mov.l .L_draw_rev_needle_060287F8, r3
    jsr @r3
    mov #0x0, r4
    bra .L_06028C9C
    nop
.L_wpool_0602878A:
    .2byte 0x0800
    .balign 4
.L_second_car_lap_step_0602878C:
    .4byte second_car_lap_step
.L_pit_stop_step_06028790:
    .4byte pit_stop_step
.L_CAMERAS_06028794:
    .4byte CAMERAS
.L_CAMERA_06028798:
    .4byte CAMERA
.L_CARS_0602879C:
    .4byte CARS
.L_CAMERA_CAR_060287A0:
    .4byte CAMERA_CAR
.L_CURRENT_PLAYER_060287A4:
    .4byte CURRENT_PLAYER
.L_PLAYER_RECORDS_060287A8:
    .4byte PLAYER_RECORDS
.L_PLAYER_RECORD_060287AC:
    .4byte PLAYER_RECORD
.L_ENGINE_SOUND_ON_060287B0:
    .4byte ENGINE_SOUND_ON
.L_engine_sound_step_060287B4:
    .4byte engine_sound_step
.L_PADS_060287B8:
    .4byte PADS
.L_START_PAUSES_060287BC:
    .4byte START_PAUSES
.L_pool_060287C0:
    .4byte 0x06007BA0
.L_pool_060287C4:
    .4byte 0x060078BC
.L_stop_sounds_060287C8:
    .4byte stop_sounds
.L_pool_060287CC:
    .4byte 0x0600795A
.L_pool_060287D0:
    .4byte 0x06051652
.L_PAUSED_BY_060287D4:
    .4byte PAUSED_BY
.L_PAUSED_060287D8:
    .4byte PAUSED
.L_one_player_cars_step_060287DC:
    .4byte one_player_cars_step
.L_pool_060287E0:
    .4byte 0x06054921
.L_COURSE_OBJECTS_ON_060287E4:
    .4byte COURSE_OBJECTS_ON
.L_course_objects_step_060287E8:
    .4byte course_objects_step
.L_draw_view_060287EC:
    .4byte draw_view
.L_RACE_DRAW_OFF_060287F0:
    .4byte RACE_DRAW_OFF
.L_hud_step_060287F4:
    .4byte hud_step
.L_draw_rev_needle_060287F8:
    .4byte draw_rev_needle
.L_060287FC:
    mov.l .L_CAR_2_060288CC, r5
    mov.l .L_CAMERA_2_060288D0, r4
    mov.l .L_draw_view_two_player_start_060288D4, r1
    jsr @r1
    nop
    mov.l .L_CARS_060288D8, r5
    mov.l .L_CAMERAS_060288DC, r4
    mov.l .L_draw_view_two_player_060288E0, r3
    jsr @r3
    nop
    mov r12, r6
    mov r15, r4
    add #0x8, r4
    mov #0x0, r5
    add r11, r5
.L_0602881A:
    mov.b @r5, r0
    extu.b r0, r0
    cmp/eq #0x3, r0
    bt .L_06028834
    cmp/eq #0x6, r0
    bt .L_06028834
    cmp/eq #0x7, r0
    bt .L_06028834
    cmp/eq #0xB, r0
    bt .L_06028834
    bra .L_06028832
    nop
.L_06028832:
    mov.b r14, @r4
.L_06028834:
    add #0x1, r6
    add #0x1, r4
    extu.b r6, r2
    cmp/ge r9, r2
    bf/s .L_0602881A
    add #0x1, r5
    mov.l .L_PAUSED_060288E4, r3
    mov.b @r3, r0
    tst r0, r0
    bt .L_06028860
    mov.l .L_PAUSED_BY_060288E8, r1
    mov.b @r1, r4
    mov r4, r2
    shll r4
    add r2, r4
    shll2 r4
    mov.l .L_PADS_060288EC, r2
    exts.b r4, r4
    bsr pause_step
    add r2, r4
    bra .L_06028C9C
    nop
.L_06028860:
    mov.l .L_ENGINE_SOUND_ON_060288F0, r1
    mov.l .L_autopilot_step_060288F4, r2
    jsr @r2
    mov.b r14, @r1
    mov.l .L_pool_060288F8, r3
    mov r12, r13
    mov.l r3, @(4, r15)
.L_0602886E:
    mov #0x74, r3
    mov.l .L_CAMERAS_060288DC, r1
    extu.b r13, r0
    mov.l .L_COURSE_OBJECTS_ON_060288FC, r2
    mov.b r14, @r2
    mulu.w r3, r13
    mov.l .L_CAMERA_06028900, r2
    sts macl, r3
    extu.b r3, r3
    add r1, r3
    mov.l r3, @r2
    mov.w .L_wpool_060288CA, r2
    muls.w r2, r0
    mov.l .L_CARS_060288D8, r3
    extu.b r13, r2
    mov.l .L_CAMERA_CAR_06028904, r1
    sts macl, r0
    exts.w r0, r0
    add r3, r0
    mov.l r0, @r1
    mov r2, r1
    mov.l .L_CURRENT_PLAYER_06028908, r3
    shll2 r2
    mov.b r13, @r3
    shll2 r2
    shll r2
    add r1, r2
    mov.l .L_PLAYER_RECORDS_0602890C, r1
    shll2 r2
    exts.w r2, r2
    add r1, r2
    mov.l .L_PLAYER_RECORD_06028910, r3
    extu.b r13, r0
    mov.l r2, @r3
    mov.b @(r0, r11), r0
    extu.b r0, r0
    cmp/eq #0x4, r0
    bt .L_0602892E
    cmp/eq #0x6, r0
    bt .L_0602892E
    cmp/eq #0x7, r0
    bt .L_0602892E
    cmp/eq #0xB, r0
    bt .L_0602892E
    bra .L_06028914
    nop
.L_wpool_060288CA:
    .2byte 0x01D8
    .balign 4
.L_CAR_2_060288CC:
    .4byte CAR_2
.L_CAMERA_2_060288D0:
    .4byte CAMERA_2
.L_draw_view_two_player_start_060288D4:
    .4byte draw_view_two_player_start
.L_CARS_060288D8:
    .4byte CARS
.L_CAMERAS_060288DC:
    .4byte CAMERAS
.L_draw_view_two_player_060288E0:
    .4byte draw_view_two_player
.L_PAUSED_060288E4:
    .4byte PAUSED
.L_PAUSED_BY_060288E8:
    .4byte PAUSED_BY
.L_PADS_060288EC:
    .4byte PADS
.L_ENGINE_SOUND_ON_060288F0:
    .4byte ENGINE_SOUND_ON
.L_autopilot_step_060288F4:
    .4byte autopilot_step
.L_pool_060288F8:
    .4byte 0x002FC236
.L_COURSE_OBJECTS_ON_060288FC:
    .4byte COURSE_OBJECTS_ON
.L_CAMERA_06028900:
    .4byte CAMERA
.L_CAMERA_CAR_06028904:
    .4byte CAMERA_CAR
.L_CURRENT_PLAYER_06028908:
    .4byte CURRENT_PLAYER
.L_PLAYER_RECORDS_0602890C:
    .4byte PLAYER_RECORDS
.L_PLAYER_RECORD_06028910:
    .4byte PLAYER_RECORD
.L_06028914:
    mov.l .L_reflection_reflect_tick_06028AAC, r3
    extu.b r13, r4
    mov.l r4, @r15
    jsr @r3
    nop
    mov.l @r15, r4
    mov.l .L_hood_step_two_player_06028AB0, r3
    jsr @r3
    nop
    mov.l @r15, r4
    mov.l .L_place_lap_step_06028AB4, r3
    jsr @r3
    nop
.L_0602892E:
    extu.b r13, r3
    mov r15, r2
    add #0x8, r2
    add r2, r3
    mov.b @r3, r0
    tst r0, r0
    bt .L_06028942
    mov.l .L_speed_and_gear_step_06028AB8, r3
    jsr @r3
    extu.b r13, r4
.L_06028942:
    mov.l .L_tunnel_echo_step_06028ABC, r2
    jsr @r2
    extu.b r13, r4
    extu.b r13, r0
    mov.b @(r0, r11), r0
    extu.b r0, r0
    cmp/eq #0x0, r0
    bt .L_06028984
    cmp/eq #0x1, r0
    bt .L_060289FE
    cmp/eq #0x2, r0
    bt .L_06028A4E
    cmp/eq #0x3, r0
    bf .L_06028962
    bra .L_06028A64
    nop
.L_06028962:
    cmp/eq #0x6, r0
    bf .L_0602896A
    bra .L_06028A8E
    nop
.L_0602896A:
    cmp/eq #0x7, r0
    bf .L_06028972
    bra .L_06028A84
    nop
.L_06028972:
    cmp/eq #0xB, r0
    bt .L_0602897A
    bra .L_06028B12
    nop
.L_0602897A:
    mov.l .L_debug_cameras_step_06028AC0, r3
    jsr @r3
    nop
    bra .L_06028B12
    nop
.L_06028984:
    mov.l .L_start_step_06028AC4, r3
    mov #0x1, r5
    jsr @r3
    extu.b r13, r4
    tst r0, r0
    bt .L_06028994
    extu.b r13, r0
    mov.b r14, @(r0, r11)
.L_06028994:
    mov.l .L_pool_06028AC8, r3
    mov.b @r3, r1
    tst r1, r1
    bf .L_060289A0
    bra .L_06028B12
    nop
.L_060289A0:
    mov.l .L_pool_06028ACC, r2
    extu.b r13, r1
    mov.l .L_shift_left_06028AD0, r3
    mov.b @r2, r4
    jsr @r3
    mov r14, r0
    mov r0, r5
    extu.b r13, r1
    tst r1, r1
    bf .L_060289DA
    extu.b r4, r4
    tst r4, r4
    bf .L_060289BE
    bra .L_06028B12
    nop
.L_060289BE:
    mov.b @r2, r0
    or r5, r0
    mov.b r0, @r2
    mov.b @r2, r0
    extu.b r0, r0
    cmp/eq #0x3, r0
    bt .L_060289D0
    bra .L_06028B12
    nop
.L_060289D0:
    mov.l .L_race_time_step_06028AD4, r1
    jsr @r1
    mov r13, r4
    bra .L_06028B12
    nop
.L_060289DA:
    extu.b r4, r0
    cmp/eq #0x3, r0
    bf .L_060289EA
    mov.l .L_race_time_step_06028AD4, r1
    jsr @r1
    mov r13, r4
    bra .L_06028B12
    nop
.L_060289EA:
    extu.b r4, r4
    tst r4, r4
    bf .L_060289F4
    bra .L_06028B12
    nop
.L_060289F4:
    mov.b @r2, r3
    or r5, r3
    mov.b r3, @r2
    bra .L_06028B12
    nop
.L_060289FE:
    extu.b r13, r4
    mov.l .L_replay_car_camera_step_06028AD8, r3
    mov.l r4, @r15
    jsr @r3
    nop
    mov.l .L_race_time_step_06028AD4, r2
    jsr @r2
    mov r13, r4
    mov.l @r15, r4
    mov.l .L_pit_check_06028ADC, r3
    jsr @r3
    nop
    tst r0, r0
    bt .L_06028A1E
    extu.b r13, r0
    mov.b r9, @(r0, r11)
.L_06028A1E:
    mov.l .L_pool_06028AE0, r3
    mov.b @r3, r1
    tst r1, r1
    bt .L_06028B12
    mov.l .L_laps_done_06028AE4, r2
    jsr @r2
    nop
    tst r0, r0
    bt .L_06028B12
    mov.l .L_SOUND_ON_06028AE8, r3
    extu.b r13, r0
    mov.l .L_START_PAUSES_06028AEC, r2
    mov #0x7, r1
    mov.b r12, @r3
    mov.b r12, @r2
    mov.b r8, @(r0, r11)
    extu.b r13, r0
    xor r14, r0
    mov.b r1, @(r0, r11)
    mov.l .L_pool_06028AF0, r1
    jsr @r1
    nop
    bra .L_06028B12
    nop
.L_06028A4E:
    mov.l .L_race_time_step_06028AD4, r2
    jsr @r2
    mov r13, r4
    mov.l .L_pit_stop_step_06028AF4, r3
    jsr @r3
    extu.b r13, r4
    tst r0, r0
    bt .L_06028B12
    extu.b r13, r0
    bra .L_06028B12
    mov.b r14, @(r0, r11)
.L_06028A64:
    mov.l .L_ENGINE_SOUND_ON_06028AF8, r2
    mov.l .L_two_player_goal_step_06028AFC, r3
    jsr @r3
    mov.b r12, @r2
    tst r0, r0
    bt .L_06028B12
    mov.l .L_save_results_two_player_06028B00, r3
    jsr @r3
    nop
    mov.l .L_stop_sounds_06028B04, r1
    jsr @r1
    nop
    extu.b r13, r0
    mov #0x6, r3
    bra .L_06028B12
    mov.b r3, @(r0, r11)
.L_06028A84:
    mov.l .L_ENGINE_SOUND_ON_06028AF8, r1
    mov.b r12, @r1
    mov.l .L_COURSE_OBJECTS_ON_06028B08, r3
    bra .L_06028B12
    mov.b r12, @r3
.L_06028A8E:
    mov.l .L_COURSE_OBJECTS_ON_06028B08, r1
    mov.l .L_ENGINE_SOUND_ON_06028AF8, r3
    mov.b r12, @r1
    mov.b r12, @r3
    mov.l .L_wait_for_button_06028B0C, r2
    jsr @r2
    extu.b r13, r4
    tst r0, r0
    bt .L_06028B12
    mov.l @(4, r15), r0
    mov.b @r0, r0
    cmp/eq #0x2, r0
    bt .L_06028B10
    bra .L_06028B12
    mov.b r9, @r10
    .balign 4
.L_reflection_reflect_tick_06028AAC:
    /* == Ultimate: reflection == */
    .4byte reflection_reflect_tick  /* was 06037E28: two-player race loop */
.L_hood_step_two_player_06028AB0:
    .4byte hood_step_two_player
.L_place_lap_step_06028AB4:
    .4byte place_lap_step
.L_speed_and_gear_step_06028AB8:
    .4byte speed_and_gear_step
.L_tunnel_echo_step_06028ABC:
    .4byte tunnel_echo_step
.L_debug_cameras_step_06028AC0:
    .4byte debug_cameras_step
.L_start_step_06028AC4:
    .4byte start_step
.L_pool_06028AC8:
    .4byte 0x002FD5B9
.L_pool_06028ACC:
    .4byte 0x0605161D
.L_shift_left_06028AD0:
    .4byte shift_left
.L_race_time_step_06028AD4:
    .4byte race_time_step
.L_replay_car_camera_step_06028AD8:
    .4byte replay_car_camera_step
.L_pit_check_06028ADC:
    .4byte pit_check
.L_pool_06028AE0:
    .4byte 0x0605492D
.L_laps_done_06028AE4:
    .4byte laps_done
.L_SOUND_ON_06028AE8:
    .4byte SOUND_ON
.L_START_PAUSES_06028AEC:
    .4byte START_PAUSES
.L_pool_06028AF0:
    .4byte 0x06013AF4
.L_pit_stop_step_06028AF4:
    .4byte pit_stop_step
.L_ENGINE_SOUND_ON_06028AF8:
    .4byte ENGINE_SOUND_ON
.L_two_player_goal_step_06028AFC:
    .4byte two_player_goal_step
.L_save_results_two_player_06028B00:
    .4byte save_results_two_player
.L_stop_sounds_06028B04:
    .4byte stop_sounds
.L_COURSE_OBJECTS_ON_06028B08:
    .4byte COURSE_OBJECTS_ON
.L_wait_for_button_06028B0C:
    .4byte wait_for_button
.L_06028B10:
    mov.b r8, @r10
.L_06028B12:
    mov r13, r2
    mov.l .L_pool_06028C14, r0
    mov r13, r3
    shll r2
    add r3, r2
    mov.w .L_wpool_06028C10, r3
    shll2 r2
    exts.b r2, r2
    mov.w @(r0, r2), r1
    extu.w r1, r1
    tst r3, r1
    bt .L_06028B6E
    mov.l .L_START_PAUSES_06028C18, r2
    mov.b @r2, r1
    tst r1, r1
    bt .L_06028B6E
    mov.l .L_PAUSED_06028C1C, r1
    mov.b @r1, r3
    tst r3, r3
    bf .L_06028B6E
    mov.l .L_pool_06028C20, r3
    jsr @r3
    mov #0x1, r4
    mov.l .L_pool_06028C24, r2
    jsr @r2
    nop
    mov.l .L_stop_sounds_06028C28, r3
    jsr @r3
    nop
    mov.l .L_pool_06028C24, r2
    jsr @r2
    nop
    mov #0x1E, r6
    mov.l .L_pool_06028C2C, r3
    mov #0x0, r5
    jsr @r3
    mov r5, r4
    mov.l .L_ENGINE_SOUND_ON_06028C30, r3
    mov #0x0, r2
    mov.l .L_pool_06028C34, r1
    mov.b r2, @r3
    mov.b r14, @r1
    mov.l .L_PAUSED_06028C1C, r2
    mov.l .L_PAUSED_BY_06028C38, r3
    mov.b r14, @r2
    mov.b r13, @r3
.L_06028B6E:
    mov.l .L_ENGINE_SOUND_ON_06028C30, r2
    mov.b @r2, r0
    tst r0, r0
    bt .L_06028B7C
    mov.l .L_engine_sound_step_06028C3C, r3
    jsr @r3
    extu.b r13, r4
.L_06028B7C:
    add #0x1, r13
    extu.b r13, r2
    cmp/ge r9, r2
    bt .L_06028B88
    bra .L_0602886E
    nop
.L_06028B88:
    mov.l .L_two_player_cars_step_06028C40, r2
    jsr @r2
    nop
    mov.l .L_pool_06028C44, r3
    mov.b @r3, r0
    cmp/eq #-0x1, r0
    bt .L_06028BC6
    mov.l .L_time_lead_step_06028C48, r1
    jsr @r1
    mov #0x0, r4
    exts.b r0, r0
    tst r0, r0
    bt .L_06028BC6
    mov.l .L_pool_06028C4C, r13
    mov.l .L_draw_win_and_lose_06028C50, r3
    jsr @r3
    mov.b @r13, r4
    mov #0x6, r3
    mov.l .L_stop_sounds_06028C28, r2
    mov.b @r13, r0
    mov.b r3, @(r0, r11)
    mov #0x7, r3
    mov.b @r13, r0
    xor r14, r0
    jsr @r2
    mov.b r3, @(r0, r11)
    mov.l .L_play_goal_music_06028C54, r1
    jsr @r1
    nop
    mov.l .L_START_PAUSES_06028C18, r2
    mov.b r12, @r2
.L_06028BC6:
    mov.l .L_one_player_cars_step_06028C58, r3
    jsr @r3
    nop
    mov.l .L_pool_06028C5C, r3
    mov.b @r3, r0
    tst r0, r0
    bt .L_06028BE2
    mov.l .L_COURSE_OBJECTS_ON_06028C60, r1
    mov.b @r1, r0
    tst r0, r0
    bt .L_06028BE2
    mov.l .L_course_objects_step_06028C64, r3
    jsr @r3
    nop
.L_06028BE2:
    mov.l .L_RACE_DRAW_OFF_06028C68, r3
    mov.b @r3, r1
    tst r1, r1
    bf .L_06028C9C
    mov.l .L_hud_step_06028C6C, r2
    jsr @r2
    nop
    mov.b @(8, r15), r0
    extu.b r0, r0
    mov r0, r3
    mov.b @(9, r15), r0
    extu.b r0, r0
    or r0, r3
    tst r3, r3
    bt .L_06028C9C
    mov.l .L_draw_rev_needle_06028C70, r3
    jsr @r3
    mov #0x0, r4
    mov.l .L_draw_rev_needle_06028C70, r2
    jsr @r2
    mov #0x1, r4
    bra .L_06028C9C
    nop
.L_wpool_06028C10:
    .2byte 0x0800
.L_wpool_06028C12:
    .2byte 0xFFFF
    .balign 4
.L_pool_06028C14:
    .4byte 0x060072C6
.L_START_PAUSES_06028C18:
    .4byte START_PAUSES
.L_PAUSED_06028C1C:
    .4byte PAUSED
.L_pool_06028C20:
    .4byte 0x06007BA0
.L_pool_06028C24:
    .4byte 0x060078BC
.L_stop_sounds_06028C28:
    .4byte stop_sounds
.L_pool_06028C2C:
    .4byte 0x0600795A
.L_ENGINE_SOUND_ON_06028C30:
    .4byte ENGINE_SOUND_ON
.L_pool_06028C34:
    .4byte 0x06051652
.L_PAUSED_BY_06028C38:
    .4byte PAUSED_BY
.L_engine_sound_step_06028C3C:
    .4byte engine_sound_step
.L_two_player_cars_step_06028C40:
    .4byte two_player_cars_step
.L_pool_06028C44:
    .4byte 0x06051F3E
.L_time_lead_step_06028C48:
    .4byte time_lead_step
.L_pool_06028C4C:
    .4byte 0x06051F3F
.L_draw_win_and_lose_06028C50:
    .4byte draw_win_and_lose
.L_play_goal_music_06028C54:
    .4byte play_goal_music
.L_one_player_cars_step_06028C58:
    .4byte one_player_cars_step
.L_pool_06028C5C:
    .4byte 0x06054921
.L_COURSE_OBJECTS_ON_06028C60:
    .4byte COURSE_OBJECTS_ON
.L_course_objects_step_06028C64:
    .4byte course_objects_step
.L_RACE_DRAW_OFF_06028C68:
    .4byte RACE_DRAW_OFF
.L_hud_step_06028C6C:
    .4byte hud_step
.L_draw_rev_needle_06028C70:
    .4byte draw_rev_needle
.L_06028C74:
    mov.l .L_race_frame_two_player_06028E18, r2
    jsr @r2
    nop
    mov r0, r4
    cmp/eq #0x1, r0
    bt .L_06028C88
    cmp/eq #0x2, r0
    bt .L_06028C98
    bra .L_06028C9C
    nop
.L_06028C88:
    mov.l .L_pool_06028E1C, r0
    mov.b @r0, r0
    cmp/eq #0x2, r0
    bt .L_06028C94
    bra .L_06028C9C
    mov.b r9, @r10
.L_06028C94:
    bra .L_06028C9C
    mov.b r8, @r10
.L_06028C98:
    mov #0x5, r2
    mov.b r2, @r10
.L_06028C9C:
    mov.l .L_pool_06028E20, r3
    jsr @r3
    nop
    mov.l .L_link_commands_call_06028E24, r1
    jsr @r1
    nop
    mov.l .L_RESTART_ASKED_06028E28, r3
    mov.b @r3, r0
    tst r0, r0
    bt .L_06028D3A
    mov.l .L_clear_race_memory_06028E2C, r1
    jsr @r1
    nop
    mov #0x4, r3
    mov.l .L_RACE_PHASE_06028E30, r1
    bsr race_start
    mov.b r3, @r1
    mov.l .L_fade_in_06028E34, r3
    jsr @r3
    nop
    mov.l .L_RESTART_ASKED_06028E28, r2
    bra .L_06028D3A
    mov.b r12, @r2
.L_06028CCA:
    mov.b @r4, r1
    tst r1, r1
    bf .L_06028D3A
    mov.l .L_pool_06028E38, r3
    mov.b @r3, r0
    cmp/eq #0x0, r0
    bt .L_06028CEC
    cmp/eq #0x1, r0
    bt .L_06028D0A
    cmp/eq #0x2, r0
    bt .L_06028D2A
    cmp/eq #0x3, r0
    bt .L_06028D2A
    cmp/eq #0x4, r0
    bt .L_06028D2A
    bra .L_06028D3A
    nop
.L_06028CEC:
    mov.l .L_pool_06028E3C, r0
    mov.b @r0, r1
    tst r1, r1
    bf .L_06028D02
    mov.l .L_pool_06028E40, r2
    mov.b @r2, r1
    tst r1, r1
    bt .L_06028D06
    mov.l .L_save_result_06028E44, r3
    jsr @r3
    nop
.L_06028D02:
    bra .L_06028D3A
    mov.b r14, @r10
.L_06028D06:
    bra .L_06028D3A
    mov.b r8, @r10
.L_06028D0A:
    mov.l .L_pool_06028E48, r1
    mov.b @r1, r0
    tst r0, r0
    bt .L_06028D18
    mov.b r8, @r10
    bra .L_06028D3A
    mov.b r9, @r13
.L_06028D18:
    mov.l .L_IS_REPLAY_06028E4C, r2
    mov.b @r2, r0
    tst r0, r0
    bf .L_06028D26
    mov.l .L_save_result_and_record_06028E50, r3
    jsr @r3
    nop
.L_06028D26:
    bra .L_06028D3A
    mov.b r14, @r10
.L_06028D2A:
    bra .L_06028D3A
    mov.b r8, @r10
.L_06028D2E:
    mov.b @r4, r1
    tst r1, r1
    bf .L_06028D3A
    mov.l .L_ATTRACT_RESULT_06028E54, r0
    mov.b @r0, r3
    mov.b r3, @r10
.L_06028D3A:
    mov.b @r10, r1
    tst r1, r1
    bt .L_06028D9E
    mov.l .L_pool_06028E58, r2
    jsr @r2
    nop
    mov.l .L_pool_06028E5C, r3
    jsr @r3
    mov #0x0, r4
    mov.l .L_pool_06028E60, r2
    jsr @r2
    nop
    mov.l .L_pool_06028E64, r3
    jsr @r3
    mov #0x1, r4
    mov.l .L_pool_06028E68, r2
    jsr @r2
    mov #0x6, r4
    mov.l .L_title_title_leave_06028E6C, r3
    jsr @r3
    nop
    mov.l .L_stop_sounds_06028E70, r2
    jsr @r2
    nop
    mov.l .L_SOUND_ON_06028E74, r3
    mov.l .L_pool_06028E78, r2
    jsr @r2
    mov.b r14, @r3
    mov.l .L_pool_06028E7C, r1
    mov.l .L_IS_ATTRACT_06028E80, r3
    mov.b r12, @r1
    mov.b @r3, r0
    tst r0, r0
    bt .L_06028D9E
    mov.l .L_pool_06028E84, r0
    mov.l .L_pool_06028E88, r1
    mov.b @r0, r2
    mov.l .L_pool_06028E8C, r3
    mov.b r2, @r1
    mov.l .L_pool_06028E90, r1
    mov.b @r1, r2
    mov.b r2, @r3
    mov.l .L_pool_06028E94, r2
    mov.l .L_pool_06028E98, r3
    mov.b @r2, r0
    mov.b r0, @r3
    mov.l .L_pool_06028E9C, r0
    mov.l .L_pool_06028E38, r3
    mov.b @r0, r1
    mov.b r1, @r3
.L_06028D9E:
    mov.l .L_pool_06028EA0, r2
    jsr @r2
    nop
    mov.l .L_pool_06028EA4, r3
    mov.b @r3, r0
    mov.l .L_pool_06028EA8, r2
    or #0x1, r0
    mov.b r0, @r3
    mov.b r14, @r2
    mov.b @r10, r0
    add #12, r15
    lds.l @r15+, macl
    extu.b r0, r0
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
