/* player_car_tick: CCE's 06037E28-060384C3
 * Everything a player's car does in a tick, by CAR_MODE: driving, course position, ground, walls,
 * damage and sound. r4 = the player. */

/* Ultimate, crash_inputs:
 * Inputs during a crash, as DUSA reads them. Patch 29.
 *
 * A spin-out (CCE +0xB0 = 72, DUSA +0xB8 = 48) and a flip (CCE +0xB4, DUSA
 * +0x1BC, counts from the flip's table) each run a countdown in the car.
 * Both games stop copying the pedals while either runs, so gas and brake
 * hold their values through the crash (CCE 0604D7BE, DUSA 0602F0E8).
 * CCE also zeroes the car's pad words while the flip count is 32 or more
 * (06037EFE, the racing mode's first step: the buttons and, for the wheel
 * and the 3D pad, the analog byte), so steering and the gear buttons go
 * dead too. DUSA has no such step: its input step (060302C6) reads the
 * gear buttons and the steering through the crash, so a player can pick
 * the gear for the landing (Reddit, 2026-11-09). Checked by setting the
 * count to 60 at speed with left held: the steering stayed 0 before, and
 * now ramps as it does outside a crash; the gas pedal held at 255 in both.
 */

    .global player_car_tick
player_car_tick:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    sts.l macl, @-r15
    add #-0x4, r15
    mov.l .L_cache_clear_06037E98, r3
    mov.b r4, @r15
    jsr @r3
    nop
    mov.b @r15, r14
    extu.b r14, r14
    mov.w .L_wpool_06037E94, r3
    muls.w r3, r14
    mov.l .L_CARS_06037E9C, r2
    sts macl, r14
    mov.w .L_CAR_CORNERS_06037E96, r0
    exts.w r14, r14
    add r2, r14
    mov.l @(r0, r14), r13
    mov #CAR_MODE, r0
    mov.l @(r0, r14), r0
    cmp/eq #0xA, r0
    bf .L_06037E64
    bra .L_06038496
    nop
.L_06037E64:
    mov #CAR_MODE, r0
    mov.l @(r0, r14), r0
    cmp/eq #0x6, r0
    bt/s .L_06037EB0
    mov r0, r4
    mov r4, r0
    cmp/eq #0x7, r0
    bt .L_06037EB0
    mov r4, r0
    cmp/eq #0x8, r0
    bt .L_06037EB0
    mov #CAR_PLAYER, r0
    mov.b @(r0, r14), r0
    cmp/eq #0x1, r0
    bf .L_06037EA8
    mov.l .L_TWO_CARS_06037EA0, r3
    mov.b @r3, r0
    cmp/eq #0x1, r0
    bf .L_06037EA8
    mov.l .L_ghost_input_step_06037EA4, r3
    jsr @r3
    nop
    bra .L_06037EB0
    nop
.L_wpool_06037E94:
    .2byte 0x01D8
.L_CAR_CORNERS_06037E96:
    .2byte CAR_CORNERS
    .balign 4
.L_cache_clear_06037E98:
    .4byte cache_clear
.L_CARS_06037E9C:
    .4byte CARS
.L_TWO_CARS_06037EA0:
    .4byte TWO_CARS
.L_ghost_input_step_06037EA4:
    .4byte ghost_input_step
.L_06037EA8:
    mov.l .L_recording_step_06037ED4, r3
    mov #CAR_PLAYER, r0
    jsr @r3
    mov.b @(r0, r14), r4
.L_06037EB0:
    mov.l .L_flip_step_06037ED8, r8
    mov #0x0, r11
    mov.l .L_corner_contact_06037EE4, r12
    mov #CAR_MODE, r0
    mov.l .L_car_tick_06037EDC, r9
    mov.l .L_car_hits_wall_06037EE0, r10
    mov.l @(r0, r14), r0
    mov #0xB, r1
    cmp/hs r1, r0
    bf .L_06037EC8
    bra .L_0603844C
    nop
.L_06037EC8:
    shll r0
    mov r0, r1
    mova .L_pool_06037EE8, r0
    mov.w @(r0, r1), r0
    braf r0
    nop
.L_base_06037EE8:  /* the table below counts from here */
    .balign 4
.L_recording_step_06037ED4:
    .4byte recording_step
.L_flip_step_06037ED8:
    .4byte flip_step
.L_car_tick_06037EDC:
    .4byte car_tick
.L_car_hits_wall_06037EE0:
    .4byte car_hits_wall
.L_corner_contact_06037EE4:
    .4byte corner_contact
.L_pool_06037EE8:
    .2byte .L_06037EFE - .L_base_06037EE8
    .2byte .L_06037EFE - .L_base_06037EE8
    .2byte .L_0603802C - .L_base_06037EE8
    .2byte .L_0603805E - .L_base_06037EE8
    .2byte .L_06038120 - .L_base_06037EE8
    .2byte .L_06038170 - .L_base_06037EE8
    .2byte .L_06038238 - .L_base_06037EE8
    .2byte .L_06038284 - .L_base_06037EE8
    .2byte .L_060382D6 - .L_base_06037EE8
    .2byte .L_06038312 - .L_base_06037EE8
    .2byte .L_0603844C - .L_base_06037EE8
.L_06037EFE:
    mov #0x20, r3
    mov.w .L_CAR_FLIP_06038006, r0
    mov.l @(r0, r14), r2
    cmp/hs r3, r2
    /* == Ultimate: crash_inputs == */
    bra .L_06037F2A  /* was bf: skip the pad clear always (the delay */
    /* slot's load of r0 is redone at 06037F2A) */
    mov.w .L_wpool_06038008, r0
    mov.l @(r0, r14), r2
    mov.l @r2, r1
    mov.w r11, @r1
    mov.l @(r0, r14), r2
    add #0xE, r0
    mov.l @(4, r2), r1
    mov.w r11, @r1
    mov.w @(r0, r14), r2
    mov #0x1, r1
    extu.w r2, r2
    cmp/ge r1, r2
    bf .L_06037F2A
    mov.w .L_wpool_06038008, r0
    mov.l @(r0, r14), r2
    mov.l @(8, r2), r3
    mov.b r11, @r3
.L_06037F2A:
    mov.w .L_CAR_MOVED_BY_WALL_0603800A, r0
    mov.l .L_impact_ticks_step_06038014, r3
    mov.b r11, @(r0, r14)
    jsr @r3
    mov r14, r4
    mov.l .L_count_scrape_ticks_06038018, r2
    jsr @r2
    mov r14, r4
    jsr @r9
    mov r14, r4
    bsr scrape_effects_step
    mov r14, r4
    mov.l @(CAR_EVENTS, r14), r2
    mov.w .L_wpool_0603800C, r3
    and r3, r2
    mov.w .L_wpool_0603800E, r0
    mov r2, r1
    mov.w .L_wpool_06038010, r2
    and r0, r1
    mov r1, r3
    and r2, r3
    mov r3, r1
    mov #-0x41, r0
    and r0, r1
    mov.l r1, @(CAR_EVENTS, r14)
    bsr place_corners
    mov r14, r4
    bsr car_course_position
    mov r14, r4
    bsr road_direction_step
    mov r14, r4
    mov.l @(16, r13), r6
    mov r14, r5
    mov #0x0, r7
    jsr @r12
    mov.l @r13, r4
    mov #0x4, r7
    mov.l @(20, r13), r6
    mov r14, r5
    jsr @r12
    mov.l @(4, r13), r4
    mov.l @(24, r13), r6
    mov r14, r5
    mov #0x8, r7
    jsr @r12
    mov.l @(8, r13), r4
    mov #0xC, r7
    mov.l @(28, r13), r6
    mov r14, r5
    jsr @r12
    mov.l @(12, r13), r4
    mov r14, r5
    jsr @r10
    mov #0x0, r4
    mov.w .L_CAR_MOVED_BY_WALL_0603800A, r0
    mov.b @(r0, r14), r0
    cmp/eq #0x1, r0
    bf .L_06037FCA
    bsr place_corners
    mov r14, r4
    mov #0x0, r7
    mov.l @(16, r13), r6
    mov r14, r5
    jsr @r12
    mov.l @r13, r4
    mov.l @(20, r13), r6
    mov r14, r5
    mov #0x4, r7
    jsr @r12
    mov.l @(4, r13), r4
    mov #0x8, r7
    mov.l @(24, r13), r6
    mov r14, r5
    jsr @r12
    mov.l @(8, r13), r4
    mov.l @(28, r13), r6
    mov r14, r5
    mov #0xC, r7
    jsr @r12
    mov.l @(12, r13), r4
.L_06037FCA:
    bsr car_on_ground
    mov r14, r4
    mov.l .L_spin_out_step_0603801C, r2
    jsr @r2
    mov r14, r4
    jsr @r8
xref_06037FD6:
    mov r14, r4
    mov.l .L_trouble_event_step_06038020, r3
    jsr @r3
    mov r14, r4
    bsr body_pitch_step
    mov r14, r4
    mov.l .L_car_tyre_sound_06038024, r3
    jsr @r3
    mov r14, r4
    mov.l .L_off_course_step_06038028, r2
    jsr @r2
    mov r14, r4
    mov #0x20, r3
    mov.w .L_CAR_FLIP_06038006, r0
    mov.l @(r0, r14), r2
    cmp/hs r3, r2
    bt .L_06037FFC
    bra .L_0603844C
    nop
.L_06037FFC:
    mov.w .L_CAR_WHEELSPIN_TIMER_06038012, r0
    mov.w r11, @(r0, r14)
    add #0x2, r0
    bra .L_0603844C
    mov.w r11, @(r0, r14)
.L_CAR_FLIP_06038006:
    .2byte CAR_FLIP
.L_wpool_06038008:
    .2byte 0x015C
.L_CAR_MOVED_BY_WALL_0603800A:
    .2byte CAR_MOVED_BY_WALL
.L_wpool_0603800C:
    .2byte 0xFDFF
.L_wpool_0603800E:
    .2byte 0xFEFF
.L_wpool_06038010:
    .2byte 0xFF7F
.L_CAR_WHEELSPIN_TIMER_06038012:
    .2byte CAR_WHEELSPIN_TIMER
    .balign 4
.L_impact_ticks_step_06038014:
    .4byte impact_ticks_step
.L_count_scrape_ticks_06038018:
    .4byte count_scrape_ticks
.L_spin_out_step_0603801C:
    .4byte spin_out_step
.L_trouble_event_step_06038020:
    .4byte trouble_event_step
.L_car_tyre_sound_06038024:
    .4byte car_tyre_sound
.L_off_course_step_06038028:
    .4byte off_course_step
.L_0603802C:
    bsr car_from_autopilot
    mov r14, r4
    jsr @r9
    mov r14, r4
    mov.l @(CAR_EVENTS, r14), r3
    mov.w .L_wpool_0603813E, r2
    mov.w .L_wpool_06038140, r0
    and r2, r3
    mov.w .L_wpool_06038142, r2
    mov r3, r1
    and r0, r1
    mov r1, r3
    and r2, r3
    mov r3, r1
    mov #-0x41, r0
    and r0, r1
    mov.l r1, @(CAR_EVENTS, r14)
    bsr car_course_position
    mov r14, r4
    bsr road_direction_step
    mov r14, r4
    bsr body_pitch_step
    mov r14, r4
    bra .L_06038304
    nop
.L_0603805E:
    mov.w .L_CAR_MOVED_BY_WALL_06038144, r0
    mov.l .L_impact_ticks_step_0603814C, r3
    mov.b r11, @(r0, r14)
    jsr @r3
    mov r14, r4
    mov.l .L_count_scrape_ticks_06038150, r2
    jsr @r2
    mov r14, r4
    jsr @r9
    mov r14, r4
    bsr scrape_effects_step
    mov r14, r4
    mov.l @(CAR_EVENTS, r14), r2
    mov.w .L_wpool_0603813E, r3
    and r3, r2
    mov.w .L_wpool_06038140, r0
    mov r2, r1
    mov.w .L_wpool_06038142, r2
    and r0, r1
    mov r1, r3
    and r2, r3
    mov r3, r1
    mov #-0x41, r0
    and r0, r1
    mov.l r1, @(CAR_EVENTS, r14)
    bsr place_corners
    mov r14, r4
    bsr car_course_position
    mov r14, r4
    bsr road_direction_step
    mov r14, r4
    mov.l @(16, r13), r6
    mov r14, r5
    mov #0x0, r7
    jsr @r12
    mov.l @r13, r4
    mov #0x4, r7
    mov.l @(20, r13), r6
    mov r14, r5
    jsr @r12
    mov.l @(4, r13), r4
    mov.l @(24, r13), r6
    mov r14, r5
    mov #0x8, r7
    jsr @r12
    mov.l @(8, r13), r4
    mov #0xC, r7
    mov.l @(28, r13), r6
    mov r14, r5
    jsr @r12
    mov.l @(12, r13), r4
    mov r14, r5
    jsr @r10
    mov #0x0, r4
    mov.w .L_CAR_MOVED_BY_WALL_06038144, r0
    mov.b @(r0, r14), r0
    cmp/eq #0x1, r0
    bf .L_060380FE
    bsr place_corners
    mov r14, r4
    mov #0x0, r7
    mov.l @(16, r13), r6
    mov r14, r5
    jsr @r12
    mov.l @r13, r4
    mov.l @(20, r13), r6
    mov r14, r5
    mov #0x4, r7
    jsr @r12
    mov.l @(4, r13), r4
    mov #0x8, r7
    mov.l @(24, r13), r6
    mov r14, r5
    jsr @r12
    mov.l @(8, r13), r4
    mov.l @(28, r13), r6
    mov r14, r5
    mov #0xC, r7
    jsr @r12
    mov.l @(12, r13), r4
.L_060380FE:
    bsr car_on_ground
    mov r14, r4
    bsr body_pitch_step
    mov r14, r4
    mov.l .L_spin_out_step_06038154, r3
    jsr @r3
    mov r14, r4
    jsr @r8
    mov r14, r4
    mov.l .L_trouble_event_step_06038158, r2
    jsr @r2
    mov r14, r4
    mov.l .L_off_course_step_0603815C, r3
    jsr @r3
    mov r14, r4
    bra .L_0603844C
    nop
.L_06038120:
    mov.l .L_pit_stop_reset_06038160, r3
    jsr @r3
    mov r14, r4
    mov #0x5, r3
    mov.l .L_pool_06038164, r2
    mov.w .L_CAR_MODE_STEP_06038146, r0
    mov.w r11, @(r0, r14)
    mov #CAR_MODE, r0
    mov.l r3, @(r0, r14)
    mov.b @r2, r0
    cmp/eq #0x2, r0
    bf .L_06038168
    mov.w .L_wpool_06038148, r4
    bra .L_0603816A
    nop
.L_wpool_0603813E:
    .2byte 0xFDFF
.L_wpool_06038140:
    .2byte 0xFEFF
.L_wpool_06038142:
    .2byte 0xFF7F
.L_CAR_MOVED_BY_WALL_06038144:
    .2byte CAR_MOVED_BY_WALL
.L_CAR_MODE_STEP_06038146:
    .2byte CAR_MODE_STEP
.L_wpool_06038148:
    .2byte 0x0080
.L_wpool_0603814A:
    .2byte 0xFFFF
    .balign 4
.L_impact_ticks_step_0603814C:
    .4byte impact_ticks_step
.L_count_scrape_ticks_06038150:
    .4byte count_scrape_ticks
.L_spin_out_step_06038154:
    .4byte spin_out_step
.L_trouble_event_step_06038158:
    .4byte trouble_event_step
.L_off_course_step_0603815C:
    .4byte off_course_step
.L_pit_stop_reset_06038160:
    .4byte pit_stop_reset
.L_pool_06038164:
    .4byte 0x002FC233
.L_06038168:
    mov.w .L_wpool_06038252, r4
.L_0603816A:
    mov.l .L_camera_lens_select_06038260, r1
    jsr @r1
    nop
.L_06038170:
    mov.w .L_CAR_MOVED_BY_WALL_06038254, r0
    mov.b r11, @(r0, r14)
    mov.l .L_impact_ticks_step_06038264, r3
    jsr @r3
    mov r14, r4
    mov.l .L_count_scrape_ticks_06038268, r2
    jsr @r2
    mov r14, r4
    jsr @r9
    mov r14, r4
    bsr scrape_effects_step
    mov r14, r4
    mov.l @(CAR_EVENTS, r14), r2
    mov.w .L_wpool_06038256, r3
    mov.w .L_wpool_06038258, r0
    and r3, r2
    mov r2, r1
    and r0, r1
    mov.w .L_wpool_0603825A, r2
    mov r1, r3
    and r2, r3
    mov r3, r1
    mov #-0x41, r0
    and r0, r1
    mov.l r1, @(CAR_EVENTS, r14)
    bsr place_corners
    mov r14, r4
    bsr car_course_position
    mov r14, r4
    bsr road_direction_step
    mov r14, r4
    mov #0x0, r7
    mov.l @(16, r13), r6
    mov r14, r5
    jsr @r12
    mov.l @r13, r4
    mov.l @(20, r13), r6
    mov r14, r5
    mov #0x4, r7
    jsr @r12
    mov.l @(4, r13), r4
    mov #0x8, r7
    mov.l @(24, r13), r6
    mov r14, r5
    jsr @r12
    mov.l @(8, r13), r4
    mov.l @(28, r13), r6
    mov r14, r5
    mov #0xC, r7
    jsr @r12
    mov.l @(12, r13), r4
    mov #0x4, r3
    mov.w .L_CAR_MODE_STEP_0603825C, r0
    mov.w @(r0, r14), r2
    extu.w r2, r2
    cmp/ge r3, r2
    bf .L_0603821C
    mov r14, r5
    jsr @r10
    mov #0x0, r4
    mov.w .L_CAR_MOVED_BY_WALL_06038254, r0
    mov.b @(r0, r14), r0
    cmp/eq #0x1, r0
    bf .L_0603821C
    bsr place_corners
    mov r14, r4
    mov.l @(16, r13), r6
    mov r14, r5
    mov #0x0, r7
    jsr @r12
    mov.l @r13, r4
    mov #0x4, r7
    mov.l @(20, r13), r6
xref_06038202:
    mov r14, r5
    jsr @r12
    mov.l @(4, r13), r4
    mov.l @(24, r13), r6
    mov r14, r5
    mov #0x8, r7
    jsr @r12
    mov.l @(8, r13), r4
    mov #0xC, r7
    mov.l @(28, r13), r6
    mov r14, r5
    jsr @r12
    mov.l @(12, r13), r4
.L_0603821C:
    bsr car_on_ground
    mov r14, r4
    bsr body_pitch_step
    mov r14, r4
    mov.l .L_spin_out_step_0603826C, r3
    jsr @r3
    mov r14, r4
    jsr @r8
    mov r14, r4
    mov.l .L_pit_in_step_06038270, r2
    jsr @r2
    mov r14, r4
    bra .L_0603844C
    nop
.L_06038238:
    mov.l .L_pit_stop_reset_06038274, r2
    jsr @r2
    mov r14, r4
    mov #0x7, r3
    mov.l .L_pool_06038278, r2
    mov #CAR_MODE, r0
    mov.l r3, @(r0, r14)
    mov.b @r2, r0
    cmp/eq #0x2, r0
    bf .L_0603827C
    mov.w .L_wpool_0603825E, r4
    bra .L_0603827E
    nop
.L_wpool_06038252:
    /* == Ultimate: camera == */
    /* The car's state handler (r14 = car) sets the race lens again when the */
    /* pit lane takes the car over (06038168) and in a second state (0603827C), */
    /* with the same 2-player 0x80 / else 0xE0 choice as the race start. Without */
    /* these the lens stays at 0xE0 after a pit stop, and view switches keep it. */
    .2byte 0x00A0  /* was 0xE0 */
.L_CAR_MOVED_BY_WALL_06038254:
    .2byte CAR_MOVED_BY_WALL
.L_wpool_06038256:
    .2byte 0xFDFF
.L_wpool_06038258:
    .2byte 0xFEFF
.L_wpool_0603825A:
    .2byte 0xFF7F
.L_CAR_MODE_STEP_0603825C:
    .2byte CAR_MODE_STEP
.L_wpool_0603825E:
    .2byte 0x0080
    .balign 4
.L_camera_lens_select_06038260:
    /* == Ultimate: camera == */
    /* The pit lane sets the race lens again when it takes the car (06038168, */
    /* 0603827C, with the literals above): 0x80 in two-player split, else DUSA's */
    /* 0xA0. A replay runs CCE's camera whole, its lens 0xE0 from the race start, */
    /* so there the pit lane would have turned the lens DUSA's for the rest of */
    /* the replay. Both calls to the lens setter (060456A8) go through */
    /* lens_select, which gives a replay CCE's lens and leaves two-player's 0x80 */
    /* (bit 5 clear) alone. r4 = the lens; r0 and r1 are the setter's scratch. */
    .4byte camera_lens_select  /* was 060456A8 */
.L_impact_ticks_step_06038264:
    .4byte impact_ticks_step
.L_count_scrape_ticks_06038268:
    .4byte count_scrape_ticks
.L_spin_out_step_0603826C:
    .4byte spin_out_step
.L_pit_in_step_06038270:
    .4byte pit_in_step
.L_pit_stop_reset_06038274:
    .4byte pit_stop_reset
.L_pool_06038278:
    .4byte 0x002FC233
.L_0603827C:
    mov.w .L_wpool_06038378, r4
.L_0603827E:
    mov.l .L_camera_lens_select_06038384, r1
    jsr @r1
    nop
.L_06038284:
    bsr car_from_autopilot
    mov r14, r4
    mov.l .L_impact_ticks_step_06038388, r2
    jsr @r2
    mov r14, r4
    mov.l .L_count_scrape_ticks_0603838C, r3
    jsr @r3
    mov r14, r4
    jsr @r9
    mov r14, r4
    bsr scrape_effects_step
    mov r14, r4
    mov.l @(CAR_EVENTS, r14), r3
    mov.w .L_wpool_0603837A, r2
    mov.w .L_wpool_0603837C, r0
    and r2, r3
    mov.w .L_wpool_0603837E, r2
    mov r3, r1
    and r0, r1
    mov r1, r3
    and r2, r3
    mov r3, r1
    mov #-0x41, r0
    and r0, r1
    mov.l r1, @(CAR_EVENTS, r14)
    bsr car_course_position
    mov r14, r4
    bsr road_direction_step
    mov r14, r4
    bsr body_pitch_step
    mov r14, r4
    mov.l .L_spin_out_step_06038390, r2
    jsr @r2
    mov r14, r4
    jsr @r8
    mov r14, r4
    mov.l .L_trouble_event_step_06038394, r3
    jsr @r3
    mov r14, r4
    bra .L_0603844C
    nop
.L_060382D6:
    bsr car_from_autopilot
    mov r14, r4
    jsr @r9
    mov r14, r4
    mov.l @(CAR_EVENTS, r14), r2
    mov.w .L_wpool_0603837A, r3
    and r3, r2
    mov.w .L_wpool_0603837C, r0
    mov r2, r1
    mov.w .L_wpool_0603837E, r2
    and r0, r1
    mov r1, r3
    and r2, r3
    mov r3, r1
    mov #-0x41, r0
    and r0, r1
    mov.l r1, @(CAR_EVENTS, r14)
    bsr car_course_position
    mov r14, r4
    bsr road_direction_step
    mov r14, r4
    bsr body_pitch_step
    mov r14, r4
.L_06038304:
    mov.l .L_spin_out_step_06038390, r2
    jsr @r2
    mov r14, r4
    jsr @r8
    mov r14, r4
    bra .L_0603844C
    nop
.L_06038312:
    mov.w .L_CAR_MOVED_BY_WALL_06038380, r0
    mov.b r11, @(r0, r14)
    mov.l r11, @(CAR_SPEED, r14)
    jsr @r9
    mov r14, r4
    mov.l @(CAR_EVENTS, r14), r3
    mov.w .L_wpool_0603837A, r2
    mov.w .L_wpool_0603837C, r0
    and r2, r3
    mov.w .L_wpool_0603837E, r2
    mov r3, r1
    and r0, r1
    mov r1, r3
    and r2, r3
    mov r3, r1
    mov.l .L_grid_revs_06038398, r3
    mov #-0x41, r0
    and r0, r1
    mov.l r1, @(CAR_EVENTS, r14)
    jsr @r3
    mov r14, r4
xref_0603833C:
    mov.l .L_COURSE_0603839C, r5
    mov #CAR_PLAYER, r0
    mov.l .L_pool_060383A0, r6
    mov.b @r5, r4
    mov.b @(r0, r14), r0
    mov r4, r3
    shll r4
    add r3, r4
    shll2 r4
    cmp/eq #0x1, r0
    bf/s .L_060383A8
    exts.b r4, r4
    mov.l .L_TWO_CARS_060383A4, r3
    mov.b @r3, r0
    cmp/eq #0x1, r0
    bf .L_060383A8
    mov r6, r7
    add r7, r4
    mov.l @r4, r3
    mov.l r3, @r14
    mov.b @r5, r2
    mov r2, r3
    shll r2
    add r3, r2
    shll2 r2
    exts.b r2, r2
    add r7, r2
    mov.l @(8, r2), r1
    bra .L_060383D6
    mov.l r1, @(CAR_Z, r14)
.L_wpool_06038378:
    /* == Ultimate: camera == */
    .2byte 0x00A0  /* was 0xE0 */
.L_wpool_0603837A:
    .2byte 0xFDFF
.L_wpool_0603837C:
    .2byte 0xFEFF
.L_wpool_0603837E:
    .2byte 0xFF7F
.L_CAR_MOVED_BY_WALL_06038380:
    .2byte CAR_MOVED_BY_WALL
.L_wpool_06038382:
    .2byte 0xFFFF
    .balign 4
.L_camera_lens_select_06038384:
    /* == Ultimate: camera == */
    .4byte camera_lens_select  /* was 060456A8 */
.L_impact_ticks_step_06038388:
    .4byte impact_ticks_step
.L_count_scrape_ticks_0603838C:
    .4byte count_scrape_ticks
.L_spin_out_step_06038390:
    .4byte spin_out_step
.L_trouble_event_step_06038394:
    .4byte trouble_event_step
.L_grid_revs_06038398:
    .4byte grid_revs
.L_COURSE_0603839C:
    .4byte COURSE
.L_pool_060383A0:
    .4byte DAT_0604F7E4
.L_TWO_CARS_060383A4:
    .4byte TWO_CARS
.L_060383A8:
    mov #0x3C, r7
    mov #CAR_PLAYER, r0
    mov.b @(r0, r14), r2
    mul.l r7, r2
    sts macl, r2
    add r2, r6
    add r4, r6
    mov.l @r6, r3
    mov.l r3, @r14
    mov.b @(r0, r14), r2
    mov.b @r5, r3
    mul.l r7, r2
    mov r3, r1
    sts macl, r2
    shll r3
    add r1, r3
    mov.l .L_pool_060384B0, r1
    shll2 r3
    exts.b r3, r3
    add r1, r2
    add r2, r3
    mov.l @(8, r3), r3
    mov.l r3, @(CAR_Z, r14)
.L_060383D6:
    bsr place_corners
    mov r14, r4
    bsr car_course_position
    mov r14, r4
    bsr road_direction_step
    mov r14, r4
    mov #0x0, r7
    mov.l @(16, r13), r6
    mov r14, r5
    jsr @r12
    mov.l @r13, r4
    mov.l @(20, r13), r6
    mov r14, r5
    mov #0x4, r7
    jsr @r12
    mov.l @(4, r13), r4
    mov #0x8, r7
    mov.l @(24, r13), r6
    mov r14, r5
    jsr @r12
    mov.l @(8, r13), r4
    mov.l @(28, r13), r6
    mov r14, r5
    mov #0xC, r7
    jsr @r12
    mov.l @(12, r13), r4
    mov r14, r5
    jsr @r10
    mov #0x0, r4
    mov.w .L_CAR_MOVED_BY_WALL_060384AC, r0
    mov.b @(r0, r14), r0
    cmp/eq #0x1, r0
    bf .L_06038444
    bsr place_corners
    mov r14, r4
    mov.l @(16, r13), r6
    mov r14, r5
    mov #0x0, r7
    jsr @r12
    mov.l @r13, r4
    mov #0x4, r7
    mov.l @(20, r13), r6
    mov r14, r5
    jsr @r12
    mov.l @(4, r13), r4
    mov.l @(24, r13), r6
    mov r14, r5
    mov #0x8, r7
    jsr @r12
    mov.l @(8, r13), r4
    mov #0xC, r7
    mov.l @(28, r13), r6
    mov r14, r5
    jsr @r12
    mov.l @(12, r13), r4
.L_06038444:
    bsr car_on_ground
    mov r14, r4
    bsr body_pitch_step
    mov r14, r4
.L_0603844C:
    mov.l .L_impact_shake_step_060384B4, r3
    jsr @r3
    mov r14, r4
    mov #CAR_PLAYER, r0
    mov.l @(CAR_EVENTS, r14), r2
    mov.l .L_pool_060384B8, r3
    mov.l .L_pool_060384BC, r4
    and r3, r2
    mov.l r2, @(CAR_EVENTS, r14)
    mov.l @(CAR_KMH, r14), r3
    mov.l @(CAR_DISTANCE, r14), r1
    add r3, r1
    mov.l r1, @(CAR_DISTANCE, r14)
    mov.b @(r0, r14), r0
    shll r0
    mov.w @(r0, r4), r3
    tst r3, r3
    bt .L_0603847C
    mov #CAR_PLAYER, r0
    mov.b @(r0, r14), r0
    shll r0
    mov.w @(r0, r4), r3
    add #-0x1, r3
    mov.w r3, @(r0, r4)
.L_0603847C:
    mov.l .L_pool_060384C0, r4
    mov #CAR_PLAYER, r0
    mov.b @(r0, r14), r0
    shll r0
    mov.w @(r0, r4), r3
    tst r3, r3
    bt .L_06038496
    mov #CAR_PLAYER, r0
    mov.b @(r0, r14), r0
    shll r0
    mov.w @(r0, r4), r3
    add #-0x1, r3
    mov.w r3, @(r0, r4)
.L_06038496:
    add #0x4, r15
    lds.l @r15+, macl
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_CAR_MOVED_BY_WALL_060384AC:
    .2byte CAR_MOVED_BY_WALL
.L_wpool_060384AE:
    .2byte 0xFFFF
    .balign 4
.L_pool_060384B0:
    .4byte DAT_0604F7E4
.L_impact_shake_step_060384B4:
    .4byte impact_shake_step
.L_pool_060384B8:
    .4byte 0xF7FFFFFF
.L_pool_060384BC:
    .4byte 0x060527D0
.L_pool_060384C0:
    .4byte 0x060527D4
