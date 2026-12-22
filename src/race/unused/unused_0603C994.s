/* unused_0603C994: CCE's 0603C994-0603CC67
 * A CCE function nothing runs; its space holds camera choices, liveries, music tables and more of
 * ours. */

/* Ultimate, bgm_tables:
 * The race's music by BGM choice, 13 choices (docs/music.md).
 *
 * The BGM choice (Options > Sound, a byte per course at 002FC3A2) indexes
 * five tables of RACE.BIN: the song (06030B7C, from 0604F3BC), the goal
 * jingle (06030BA4, 0604F3C5) and the ending (06030C24, 0604F3CE), CD track
 * numbers, a 0 taking the course's own entry (the Medley's); a word each for
 * the goal (060318B4, 0604F49C) and for the ending scene's length in ticks
 * (06032278, 0604F4B6). They held CCE's 9 choices, packed tight. Now 13, in
 * the cave after patches/camera.s's replay selectors:
 *   0-5   CCE's: the three remixes, The Noisy Roars of Wilderness, Pounding
 *         Pavement (remix), the Medley (as before, so a beta save's CCE
 *         choices stay theirs)
 *   6-8   The King of Speed, Let's Go Away, Sky High in the version the
 *         disc carries (tracks 23-25, goals 26-28, endings 29-31): '95's,
 *         or CCE's arcade originals when the disc is built with MUSIC=original
 *         (the builder's choice, docs/options.md)
 *   9-11  the same: beta 2's choices of CCE's originals, kept so its saves
 *         play the disc's version
 *   12    Pounding Pavement '95 (22, goal 19, ending 34)
 * The goal word is the originals' 150 for all of them. The ending scene
 * runs about 30 ticks a second of its song: DUSA's endings run 33.4, 37.1,
 * 36.3 and 36.3 s; CCE's originals' 33 s take CCE's 990, which
 * patches/options/music_original.patch puts in 6-11.
 * Cave: the unreferenced function at 0603C994, after the replay selectors.
 */

    .global unused_0603C994
unused_0603C994:
    /* == Ultimate: camera == */
    /* Render setups, once a race: pick the camera (DUSA's in 1P races and our */
    /* attract's DUSA demos; CCE's in two-player races and CCE's attract demos) */
    /* and write its chase framing into the view table (views 2 and 3 offset y, */
    /* z; view 2 pitch), the scripts' chase keyframes (the 21 whose pitch is */
    /* either camera's) and y literals (view 2's), its lens and projection centre */
    /* into the race start's and the VDP1 setup's literals, clear the blend, then */
    /* go on to the VDP1 setup they called. */
camera_view_2p:
    mov.l .L_pool_camera_vdp1_2p_at, r3
camera_cce_view:
    mov.l .L_pool_camera_framing_at, r7
camera_cce_framing:
    bra camera_set_framing
    add #24, r7
camera_view_1p:
    mov.l .L_pool_camera_vdp1_1p_at, r3
    mov.l .L_pool_camera_framing_at, r7
    mov.l .L_pool_camera_demo_at, r1
    mov.b @r1, r1
    tst r1, r1
    bt camera_set_framing  /* a race */
    mov.l .L_pool_camera_choice_at, r1
    mov.b @r1, r1
    tst r1, r1
    bf camera_cce_framing  /* Options' ATTRACT : CCE */
    mov.l .L_pool_camera_course_at, r1
    mov.b @r1, r1
    mov #2, r2
    cmp/gt r2, r1
    bt camera_cce_framing  /* CCE's own course: CCE's demo */
camera_set_framing:
    mov.l .L_pool_camera_view2_offset_at, r1
    mov.l @r7+, r4
    mov.l r4, @r1  /* view 2 offset y, the scripts' after a reset */
    mov.l @r7+, r5
    mov.l r5, @(4, r1)  /* view 2 offset z, the scripts' chase keyframe distance */
    mov.l @r7+, r2
    mov.l r2, @(12, r1)  /* view 3 offset y */
    mov.l @r7+, r2
    mov.l r2, @(16, r1)  /* view 3 offset z */
    mov.w @r7+, r0
    mov.w r0, @(24, r1)  /* view 2 pitch */
    mov r0, r6
    mov.w @r7+, r0
    mov.l .L_pool_camera_lens_at, r2
    mov.w r0, @r2
    mov.w @r7+, r0
    mov.l .L_pool_camera_centre_at, r2
    mov.w r0, @r2
    mov.w @r7, r0
    mov.l .L_pool_camera_setup_blend_at, r2
    mov.w r0, @(8, r2)  /* cce_camera */
    mov #0, r0
    mov.l r0, @r2
    mov.l r4, @(4, r2)  /* the race's first script finds y at the view's (nonzero) */
    mov.l .L_pool_camera_reset_y_at, r0
    mov.l r4, @r0
    mov.l .L_pool_camera_pit_y_at, r0
    mov.l r4, @r0
    mov.l .L_pool_camera_framing_at, r2
    mov.w @(16, r2), r0
    mov r0, r7  /* DUSA's chase pitch */
    add #24, r2
    mov.w @(16, r2), r0
    mov r0, r4  /* CCE's */
    add #28, r1  /* the keyframe tables, 0604F0D8 */
    mov.w .L_wpool_camera_keyframe_longs, r2
camera_keyframe:
    mov.w @(4, r1), r0
    cmp/eq r7, r0
    bt camera_chase_keyframe
    cmp/eq r4, r0
    bf camera_keyframe_next
camera_chase_keyframe:
    mov.l r5, @r1
    mov r6, r0
    mov.w r0, @(4, r1)
camera_keyframe_next:
    dt r2
    bf/s camera_keyframe
    add #4, r1
    jmp @r3
    nop
.L_wpool_camera_keyframe_longs:
    .2byte 0x00B4  /* to 0604F3A8 */
    nop  /* align */
    .balign 4
.L_pool_camera_vdp1_1p_at:
    .4byte vdp1_setup_one_player
.L_pool_camera_vdp1_2p_at:
    .4byte vdp1_setup_two_player
.L_pool_camera_view2_offset_at:
    .4byte .L_wpool_0604F0BC
.L_pool_camera_framing_at:
    .4byte .L_pool_camera_framing_dusa
.L_pool_camera_demo_at:
    .4byte IS_ATTRACT  /* the attract's demo (1-5), 0 in races */
.L_pool_camera_choice_at:
    .4byte 0x002FC3AB  /* ATTRACT : 0 ORIGINAL, 1 CCE */
.L_pool_camera_course_at:
    .4byte COURSE  /* 3, 4: National Park, Desert City */
.L_pool_camera_lens_at:
    .4byte .L_wpool_06034D6A
.L_pool_camera_centre_at:
    .4byte .L_wpool_06047A06
.L_pool_camera_reset_y_at:
    .4byte .L_pool_06030788
.L_pool_camera_pit_y_at:
    .4byte .L_pool_0603087C
.L_pool_camera_setup_blend_at:
    .4byte .L_pool_camera_blend
.L_pool_camera_framing_dusa:  /* 24 bytes, framing_cce after it */
    .4byte 0xFFFFAFB3  /* view 2: y -0.314 */
    .4byte 0x00048CEC  /* z 4.550 */
    .4byte 0xFFFD0B2A  /* view 3: y -2.956 */
    .4byte 0x00098326  /* z 9.512 */
    .2byte 0xF300  /* pitch -18.3 deg */
    .2byte 0x00A0  /* lens */
    .2byte 0x0087  /* projection centre, VDP1 local y */
    .2byte 0x0000  /* CCE's camera */
    .balign 4
.L_pool_camera_framing_cce:
    .4byte 0xFFFE6667  /* -1.6 */
    .4byte 0x00070000  /* 7.0 */
    .4byte 0xFFFD3334  /* -2.8 */
    .4byte 0x000A8000  /* 10.5 */
    .2byte 0xFB61  /* -6.5 deg */
    .2byte 0x00E0
    .2byte 0x0070
    .2byte 0x0001
    .balign 4
.L_pool_camera_blend:
    .4byte 0x00000000  /* the bias a script's y carries */
    .4byte 0x00000000  /* nonzero: the chase ran since a script last did */
.L_wpool_camera_cce_camera:
    .2byte 0x0000
    .2byte 0x29F8
    .balign 4
.L_IS_ATTRACT_0603CA8C:
    .4byte IS_ATTRACT
.L_pool_0603CA90:
    /* == Ultimate: livery == */
livery_livery:
    sts.l pr, @-r15
    mov.l .L_pool_livery_relocate_at, r0
    jsr @r0
    mov.l r6, @-r15
    mov.l @r15+, r6  /* tables */
    mov r11, r0
    cmp/eq #9, r0  /* DUSA's body (of 1-11) */
    bf livery_livery_done
    mov r12, r0
    shll r0
    add r12, r0
    shll r0  /* player x 6 */
    mov.l .L_pool_livery_transmission_at, r1
    mov.b @(r0, r1), r0
    tst r0, r0
    bt livery_livery_done  /* automatic: the tables as loaded */
    mov #2, r1
    shll8 r1
    add r6, r1  /* table 16, the manual set */
    add #64, r6  /* table 2 */
    mov #104, r2  /* 13 tables of 32 bytes */
livery_copy:
    mov.l @r1+, r0
    mov.l r0, @r6
    dt r2
    bf/s livery_copy
    add #4, r6
livery_livery_done:
    lds.l @r15+, pr
    rts
    nop
    nop  /* align */
    .balign 4
.L_pool_livery_relocate_at:
    .4byte move_texture_list
.L_pool_livery_transmission_at:
    .4byte 0x060540B8
    /* == Ultimate: reflection == */
    /* Two-player: the routine is in the race block (src/race_block.s, */
    /* tools/race_block.py: at 06018700, its entry right after the magic word), */
    /* so this cave holds patches/camera.s's replay selectors and the BGM tables. */
    /* From reflect_tick in two-player races: r4 = player. The block's loader */
    /* copies it in at every race start, not in the attract; without its magic */
    /* word, no reflection this tick. In the unreferenced function at 0603C994, */
    /* after patches/livery.s. */
reflection_reflect_2p:
    mov.l .L_pool_reflection_block_2p_at, r1
    mov.w @r1+, r2  /* the magic word; r1 the reflection's entry after it */
    mov.w .L_wpool_reflection_magic_2p, r3
    cmp/eq r3, r2
    bf reflection_no_block_2p
    jmp @r1
    nop
reflection_no_block_2p:
    rts
    nop
.L_wpool_reflection_magic_2p:
    .2byte 0x5232
    .balign 4
.L_pool_reflection_block_2p_at:
    .4byte 0x06018700
    /* == Ultimate: camera == */
    /* Replays on CCE's camera. CCE replays a race by running it again from the */
    /* recorded inputs with the replay flag 06054923 set (from 06013360, at the */
    /* race start). A replay opens in the chase view (0602FCD4) and the buttons */
    /* switch views and trackside cameras on the way: CCE's shots, made for */
    /* CCE's framing, lens and projection centre. With DUSA's framing in the view */
    /* table and the scripts' y they sat 1.3 units lower and looked up from */
    /* under the road. So a replay takes CCE's camera whole, as two-player races */
    /* and CCE's attract demos do: the 1P setup takes the two-player setup's way */
    /* into CCE's framing (cce_view, with the 1P VDP1 setup), which writes CCE's */
    /* lens, projection centre and the cce_camera flag and leaves the script */
    /* blend out; views 2 and 3 run CCE's own code from 060303E6 (pitch = car */
    /* pitch / 2 + view pitch; the caller set roll to the car's). The flag is */
    /* read through the course byte's literal (06054920 + 3). */
    /* Cave: the two-player reflection's old place (patches/reflection.s), in */
    /* the unreferenced function at 0603C994. */
camera_setup_select:
    mov.l .L_pool_camera_sel_course_at, r1
    mov.b @(3, r1), r0  /* the replay flag */
    tst r0, r0
    bf camera_setup_replay
    bra camera_view_1p
    nop
camera_setup_replay:
    mov.l .L_pool_camera_sel_vdp1_1p_at, r3
    bra camera_cce_view
    nop
camera_chase_select:
    mov.l .L_pool_camera_sel_course_at, r1
    mov.b @(3, r1), r0
    tst r0, r0
    bf camera_cce_chase
    bra camera_chase
    nop
camera_cce_chase:
    mov #0, r3
    mov.w @(12, r12), r0  /* car pitch */
    mov #50, r2
    cmp/gt r0, r3
    addc r3, r0
    shar r0
    add r14, r2
    mov.w @r2, r2  /* view pitch */
    add r2, r0
    mov.w r0, @(12, r14)
    mov.w .L_wpool_camera_sel_cam_yaw, r0
    rts
    mov.w @(r0, r12), r0  /* camera yaw */
.L_wpool_camera_sel_cam_yaw:
    .2byte 0x0142
    nop  /* align */
    .balign 4
.L_pool_camera_sel_course_at:
    .4byte COURSE
.L_pool_camera_sel_vdp1_1p_at:
    .4byte vdp1_setup_one_player
    /* == Ultimate: bgm_tables == */
bgm_tables_bgm_songs:
    .byte 0x02, 0x03, 0x04, 0x05, 0x06, 0x07
    .byte 0x17, 0x18, 0x19
    .byte 0x17, 0x18, 0x19
    .byte 0x16
bgm_tables_bgm_goals:
    .byte 0x08, 0x09, 0x0A, 0x0B, 0x0C, 0x00
    .byte 0x1A, 0x1B, 0x1C
    .byte 0x1A, 0x1B, 0x1C
    .byte 0x13
bgm_tables_bgm_endings:
    .byte 0x0D, 0x0E, 0x0F, 0x10, 0x11, 0x00
    .byte 0x1D, 0x1E, 0x1F
    .byte 0x1D, 0x1E, 0x1F
    .byte 0x22
    .byte 0x00
.L_wpool_bgm_tables_bgm_goal_words:
    .2byte 0x0078
    .2byte 0x0096
    .2byte 0x0078
    .2byte 0x00D2
    .2byte 0x00B4
    .2byte 0x0078
    .2byte 0x0096
    .2byte 0x0096
    .2byte 0x0096
    .2byte 0x0096
    .2byte 0x0096
    .2byte 0x0096
    .2byte 0x0096
.L_wpool_bgm_tables_bgm_ending_ticks:
    .2byte 0x0474
    .2byte 0x03DE
    .2byte 0x03DE
    .2byte 0x03FC
    .2byte 0x03C0
    .2byte 0x04B0
    .2byte 0x03E8  /* Rolling Start */
    .2byte 0x0456  /* The Dream of Daytona */
    .2byte 0x0442  /* Can You Fly? */
    .2byte 0x03E8
    .2byte 0x0456
    .2byte 0x0442
    .2byte 0x0442  /* Pounding Pavement (reprise) */
    /* == Ultimate: endurance == */
endurance_endurance_entry:
    mov.l .L_pool_endurance_ee_block_at, r1
    mov.w @r1+, r2  /* the magic word */
    mov.w .L_wpool_endurance_ee_magic, r3
    cmp/eq r3, r2
    bf endurance_ee_plain
    add #4, r1  /* past the reflection's entry */
    jmp @r1
    nop
endurance_ee_plain:
    mov.l .L_pool_endurance_ee_song_at, r0
    jmp @r0
    nop
.L_wpool_endurance_ee_magic:
    .2byte 0x5232
    .balign 4
.L_pool_endurance_ee_block_at:
    .4byte 0x06018700
.L_pool_endurance_ee_song_at:
    .4byte play_course_song
    /* == Ultimate: camera == */
    /* Cave: the unreferenced function at 0603C994, after patches/endurance.s. */
camera_ending_select:
    mov.l .L_pool_camera_end_tail_at, r3
    bra camera_cce_view
    nop
camera_end_tail:
    mov.l .L_pool_camera_end_centre_at, r1
    mov.w @r1, r0  /* CCE's projection centre, as cce_view wrote it */
    mov.l .L_pool_camera_end_local_at, r1
    mov.w r0, @r1
    mov.l .L_pool_camera_end_setup_at, r1
    jmp @r1
    nop
    .balign 4
.L_pool_camera_end_tail_at:
    .4byte camera_end_tail
.L_pool_camera_end_centre_at:
    .4byte .L_wpool_06047A06
.L_pool_camera_end_local_at:
    .4byte 0x0601BD2E
.L_pool_camera_end_setup_at:
    .4byte ending_start
    /* == Ultimate: camera == */
    /* Cave: the unreferenced function at 0603C994, after ending_select. */
camera_lens_select:
    mov.l .L_pool_camera_ls_course_at, r1
    mov.b @(3, r1), r0  /* the replay flag */
    tst r0, r0
    bt camera_ls_set
    mov r4, r0
    tst #0x20, r0
    bt camera_ls_set  /* two-player's 0x80 stays */
    mov #-32, r4
    extu.b r4, r4  /* 0xE0, CCE's lens */
camera_ls_set:
    mov.l .L_pool_camera_ls_setter_at, r1
    jmp @r1
    nop
    .balign 4
.L_pool_camera_ls_course_at:
    .4byte COURSE
.L_pool_camera_ls_setter_at:
    .4byte set_lens
    /* == Ultimate: camera == */
    /* Each camera keeps its own blend state. In Link Battle (and XBAND) every */
    /* Saturn runs both players' cameras, its own player's on screen: the */
    /* rolling start's first script calls came for camera 0 first, which took the */
    /* one-shot "the chase ran" mark and the bias, so camera 1 (Player 2's */
    /* screen) kept the chase's y through CCE's shots, 1.29 units low, under the */
    /* road at the start. Camera 0 (06051FAC) keeps blend, which the setup */
    /* resets; camera 1 (06052020) has its own in the race block (src/race_block.s, */
    /* blend_cam1), which the block's copy at every race start resets. The two */
    /* entries point the chase's and the blend's literals at the camera's state. */
    /* One player races only camera 0; two-player races leave the blend out. */
    /* Cave: the unreferenced function at 0603C994, after lens_select. */
camera_pick_chase:  /* 060303E6's call, r14 = the camera */
    mov.l .L_pool_camera_pk_chase_go, r2
    mov.l .L_pool_camera_pk_chase_lit, r3
    mov.l .L_pool_camera_pk_cam_at, r1
    bra camera_pick
    mov r14, r0
camera_pick_script:  /* 060308C0's jump, r4/r5 the script player's */
    mov.l .L_pool_camera_pk_script_go, r2
    mov.l .L_pool_camera_pk_script_lit, r3
    mov.l .L_pool_camera_pk_cam_at, r1
    mov.l @r1, r0  /* the camera */
camera_pick:
    add #-116, r1  /* camera 1, 06052020 */
    cmp/eq r1, r0
    mov.l .L_pool_camera_pk_blend_cam1, r0
    bt camera_pick_set
    mov.l .L_pool_camera_pk_blend, r0
camera_pick_set:
    jmp @r2
    mov.l r0, @r3
    .balign 4
.L_pool_camera_pk_chase_go:
    .4byte camera_chase_select
.L_pool_camera_pk_chase_lit:
    .4byte .L_pool_camera_blend_at
.L_pool_camera_pk_cam_at:
    .4byte CAMERA  /* the camera running */
.L_pool_camera_pk_script_go:
    .4byte camera_script_blend
.L_pool_camera_pk_script_lit:
    .4byte .L_pool_camera_sb_blend_at
.L_pool_camera_pk_blend_cam1:
    .4byte 0x060189DC  /* src/race_block.s, blend_cam1 */
.L_pool_camera_pk_blend:
    .4byte .L_pool_camera_blend
    mov.l r3, @(8, r15)
.L_0603CC2E:
    mov.l .L_pool_0603CCD8, r1
    mov.l @(8, r15), r3
    mov.b @r1, r2
    /* == Ultimate: car_choice == */
    /* The car load's car number: the config's car from 1, 9 for DUSA's body. */
car_choice_car_number:
    sts.l pr, @-r15
    mov.l .L_pool_car_choice_number_cars, r0
    mov.b @(r0, r11), r11
    add #1, r11
    mov.l .L_pool_car_choice_is_dusa_at, r0
    jsr @r0
    mov r12, r1
    bf car_choice_number_done
    mov #9, r11
car_choice_number_done:
    lds.l @r15+, pr
    rts
    nop
    .balign 4
.L_pool_car_choice_number_cars:
    .4byte 0x060540B6
.L_pool_car_choice_is_dusa_at:
    .4byte car_choice_is_dusa
    /* Each car's body, by car from 0: 0 CCE's only, 1 DUSA's or CCE's as */
    /* chosen, 3 DUSA's always (the secret car). The 1s are the Hornet (DUSA's */
    /* own Gallop) and the cars in tools/liveries.py's NINETY_FIVE, which */
    /* tools/car_convert.py checks against this table. */
.L_wpool_car_choice_bodies:  /* a byte a car, two a word */
    .2byte 0x0101  /* Hornet, Gallop */
    .2byte 0x0101  /* Max, Phoenix */
    .2byte 0x0101  /* Oriole, Magic */
    .2byte 0x0101  /* Wolf, Balance */
    .2byte 0x0300  /* the secret car, horse 1 */
    .2byte 0x0000  /* horse 2 */
    bra FUN_0603CC68
    mov.l @r15+, r14
    /* == Ultimate: camera == */
    /* In: r4 = keyframes, r5 = the script (steps a keyframe, keyframes), the */
    /* camera at *06052094 with its keyframe at +60 and step at +62. Once the 1P */
    /* setup has put the chase framing in the view table and the keyframes (not */
    /* in two-player races, nor in the attract before a 1P race): the bias is our */
    /* chase y's lead on CCE's times the weight of chase keyframes where the */
    /* script is, ((this one's ? steps - step : 0) + (the next's ? step : 0)) / */
    /* steps, and y takes its change. A script that starts */
    /* from the chase finds y with its view's lead in it (views 2, 3), from */
    /* views 0 and 1 without. The reset between scripts and the pit lane's ease */
    /* back aim at CCE's y plus the bias, so the next script or the chase takes */
    /* over with y as it was. */
camera_script_blend:
    mov.l .L_pool_camera_sb_framing_at, r3
    mov.l .L_pool_camera_sb_view2_at, r0

/* FUN_0603CC68 (CCE's 0603CC68-0603CD31). The code above runs straight on into it */
    .global FUN_0603CC68
FUN_0603CC68:
    mov.l @r0, r0
    mov.l @r3, r1
    cmp/eq r1, r0
    bf camera_sb_play  /* CCE's framing in the view table: two players, or no 1P race yet */
    sts.l macl, @-r15
    mov.l .L_pool_camera_sb_cam_at, r6
    mov.l @r6, r6
    mov.l .L_pool_camera_sb_blend_at, r7
    mov.l @(4, r7), r0
    tst r0, r0
    bt camera_sb_weight
    mov #0, r2
    mov.l r2, @(4, r7)
    mov #CAM_VIEW, r0
    mov.b @(r0, r6), r0  /* view */
    add #-2, r0
    mov #2, r1
    cmp/hs r1, r0
    bt camera_sb_lead
    shll2 r0
    shll r0  /* view 3's entries 8 bytes on */
    add r3, r0
    mov.l @r0, r2  /* our chase y */
    mov.l @(24, r0), r1  /* CCE's */
    sub r1, r2
camera_sb_lead:
    mov.l r2, @r7
camera_sb_weight:
    mov.w @r5, r1  /* steps */
    mov #CAM_SCRIPT_TICKS, r0
    mov.w @(r0, r6), r2  /* step */
    mov #CAM_SCRIPT_KEY, r0
    mov.w @(r0, r6), r0  /* keyframe */
    shll2 r0
    shll r0
    add r4, r0
    mov.l @(4, r3), r7  /* the chase keyframes' distance */
    mov.l @(8, r0), r3  /* the next keyframe's */
    cmp/eq r7, r3
    mov #0, r3
    bf camera_sb_this
    mov r2, r3
camera_sb_this:
    mov.l @r0, r0  /* this one's */
    cmp/eq r7, r0
    bf camera_sb_bias
    add r1, r3
    sub r2, r3
camera_sb_bias:
    mov.l .L_pool_camera_sb_framing_at, r7
    mov.l @r7, r0
    mov.l @(24, r7), r7
    sub r7, r0  /* the chase's lead, 1.286 */
    mul.l r0, r3
    sts macl, r3
    mov #-1, r7
    shll8 r7  /* the divider, FFFFFF00 */
    stc sr, r2
    mov r2, r0
    or #0xF0, r0
    .balign 4
.L_pool_0603CCD8:
    ldc r0, sr
    mov.l r1, @r7
    mov.l r3, @(4, r7)
    mov.l @(4, r7), r3  /* bias */
    ldc r2, sr
    mov.l .L_pool_camera_sb_blend_at, r7
    mov.l @r7, r0
    mov.l r3, @r7
    sub r0, r3
    mov.l @(CAM_OFFSET_Y, r6), r0  /* offset y */
    add r3, r0
    mov.l r0, @(CAM_OFFSET_Y, r6)
    mov.l .L_pool_camera_sb_framing_at, r0
    mov.l @(24, r0), r0  /* CCE's y */
    mov.l @r7, r3
    add r3, r0
    mov.l .L_pool_camera_sb_reset_y_at, r1
    mov.l r0, @r1
    mov.l .L_pool_camera_sb_pit_y_at, r1
    mov.l r0, @r1
    lds.l @r15+, macl
camera_sb_play:
    mov.l .L_pool_camera_sb_back_at, r1
    mov.l r14, @-r15
    mov #CAM_SCRIPT_KEY, r0
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    jmp @r1
    mov.l r10, @-r15
    nop  /* align */
    .balign 4
.L_pool_camera_sb_view2_at:
    .4byte .L_wpool_0604F0BC
.L_pool_camera_sb_cam_at:
    .4byte CAMERA
.L_pool_camera_sb_blend_at:
    .4byte .L_pool_camera_blend
.L_pool_camera_sb_framing_at:
    .4byte .L_pool_camera_framing_dusa
.L_pool_camera_sb_reset_y_at:
    .4byte .L_pool_06030788
.L_pool_camera_sb_pit_y_at:
    .4byte .L_pool_0603087C
.L_pool_camera_sb_back_at:
    .4byte DAT_060308CC
    mov.l @r15+, r14
