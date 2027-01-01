/* race_load: CCE's 06028DCA-060291DF
 * Loads a race: course and mode flags, course files, models, hoods, sounds; registers the VBlank
 * list copy. */
    .global race_load
race_load:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_06028EAC, r8
    mov.l .L_pool_06028E38, r3
    mov.b @r3, r0
    cmp/eq #0x4, r0
    bf .L_06028DF2
    mov.l .L_pool_06028EB0, r2
    mov.l @r2, r1
    jsr @r1
    nop
    tst r0, r0
    movt r0
    mov.b r0, @r8
.L_06028DF2:
    mov #0x0, r11
    mov.l .L_pool_06028E38, r3
    mov.l .L_TWO_PLAYER_06028EB4, r9
    mov.b @r3, r0
    cmp/eq #0x2, r0
    bt/s .L_06028E04
    mov #0x1, r14
    bra .L_06028E06
    mov.b r11, @r9
.L_06028E04:
    mov.b r14, @r9
.L_06028E06:
    mov.l .L_pool_06028EB8, r4
    mov.l .L_pool_06028E38, r2
    mov.b @r2, r3
    cmp/gt r14, r3
    bt .L_06028EBC
    mov.b r14, @r4
    bra .L_06028EC0
    mov.b r11, @r8
.L_wpool_06028E16:
    .2byte 0xFFFF
    .balign 4
.L_race_frame_two_player_06028E18:
    .4byte race_frame_two_player
.L_pool_06028E1C:
    .4byte SHARED_TWO_PLAYER_TYPE
.L_ai_early_frame_end_at:
    .4byte ai_early_frame_end  /* the computer's cars while the slave draws, then waits for it: src/race/ai/ai_early.s */
.L_link_commands_call_06028E24:
    .4byte undrawn_step_link_commands  /* link_commands_call, but for the extra steps at 50 Hz */
.L_RESTART_ASKED_06028E28:
    .4byte RESTART_ASKED
.L_clear_race_memory_06028E2C:
    .4byte clear_race_memory
.L_RACE_PHASE_06028E30:
    .4byte RACE_PHASE
.L_fade_in_06028E34:
    .4byte fade_in
.L_pool_06028E38:
    .4byte SHARED_MODE
.L_pool_06028E3C:
    .4byte main_is_replay
.L_pool_06028E40:
    .4byte LAP_RECORD_DONE
.L_save_result_06028E44:
    .4byte save_result
.L_pool_06028E48:
    .4byte main_replay_kind
.L_IS_REPLAY_06028E4C:
    .4byte IS_REPLAY
.L_save_result_and_record_06028E50:
    .4byte save_result_and_record
.L_ATTRACT_RESULT_06028E54:
    .4byte ATTRACT_RESULT
.L_pool_06028E58:
    .4byte main_clear_vblank_routines
.L_pool_06028E5C:
    .4byte main_set_frame_rate
.L_pool_06028E60:
    .4byte main_tasks_init
.L_pool_06028E64:
    .4byte main_pause_cd
.L_pool_06028E68:
    .4byte main_set_cd_volume
.L_title_title_leave_06028E6C:
    /* == Ultimate: title == */
    .4byte title_title_leave  /* was 0602E732, in the race's teardown */
.L_stop_sounds_06028E70:
    .4byte stop_sounds
.L_SOUND_ON_06028E74:
    .4byte SOUND_ON
.L_pool_06028E78:
    .4byte main_clear_vdp1_screen
.L_pool_06028E7C:
    .4byte SHARED_DISC_GHOST
.L_IS_ATTRACT_06028E80:
    .4byte IS_ATTRACT
.L_pool_06028E84:
    .4byte SAVED_LEVEL
.L_pool_06028E88:
    .4byte SHARED_SKILL
.L_pool_06028E8C:
    .4byte SHARED_ARCADE_TYPE
.L_pool_06028E90:
    .4byte SAVED_RACE_TYPE
.L_pool_06028E94:
    .4byte SAVED_COURSE
.L_pool_06028E98:
    .4byte SHARED_COURSE
.L_pool_06028E9C:
    .4byte SAVED_MODE
.L_pool_06028EA0:
    /* == Ultimate: attract == */
    .4byte vdp1x_block  /* was 0602F8E8, the fade engine: vdp1x's pass, then attract_fade */
.L_pool_06028EA4:
    .4byte main_pads_off
.L_pool_06028EA8:
    .4byte main_not_loading
.L_pool_06028EAC:
    .4byte SHARED_LINK_PLAYER
.L_pool_06028EB0:
    .4byte XBAND_IS_SECOND
.L_TWO_PLAYER_06028EB4:
    .4byte TWO_PLAYER
.L_pool_06028EB8:
    .4byte CARS_PLAYED
.L_06028EBC:
    mov #0x2, r3
    mov.b r3, @r4
.L_06028EC0:
    mov.l .L_IS_REPLAY_06029030, r10
    mov.l .L_pool_06029034, r3
    mov.l .L_COURSE_06029038, r12
    mov.b @r3, r2
    mov.b r2, @r10
    mov.l .L_pool_0602903C, r2
    mov.b @r2, r4
    tst r4, r4
    bt .L_06028EEE
    exts.b r4, r0
    cmp/eq #0x2, r0
    bf .L_06028EE4
    mov.b @r12, r4
    mov.l .L_load_course_gst_06029040, r1
    jsr @r1
    extu.b r4, r4
    mov.l .L_pool_06029044, r3
    mov.b r14, @r3
.L_06028EE4:
    mov.l .L_ghost_load_06029048, r2
    jsr @r2
    nop
    bra .L_06028EF6
    nop
.L_06028EEE:
    mov.l .L_pool_0602904C, r1
    mov.l .L_VIEW_MIRRORED_06029050, r3
    mov.b @r1, r0
    mov.b r0, @r3
.L_06028EF6:
    mov.l .L_pool_06029054, r4
    mov.l .L_pool_06029058, r13
    mov.b @r10, r0
    tst r0, r0
    bt .L_06028F12
    mov.l .L_pool_0602903C, r3
    mov.b @r3, r0
    tst r0, r0
    bt .L_06028F0C
    bra .L_06028F6A
    mov.b r11, @r13
.L_06028F0C:
    mov.b @r4, r1
    bra .L_06028F6A
    mov.b r1, @r13
.L_06028F12:
    mov.b r11, @r13
    mov.l .L_IS_ATTRACT_0602905C, r3
    mov.b @r3, r2
    tst r2, r2
    bf .L_06028F66
    mov.l .L_pool_06029060, r0
    mov.b @r0, r1
    tst r1, r1
    bf .L_06028F66
    mov.b @r8, r5
    mov r5, r3
    mov.l .L_PADS_06029064, r0
    shll r5
    add r3, r5
    shll2 r5
    exts.b r5, r5
    mov.w @(r0, r5), r5
    extu.w r5, r0
    and #0x70, r0
    cmp/eq #0x10, r0
    bt .L_06028F58
    cmp/eq #0x20, r0
    bt .L_06028F54
    cmp/eq #0x40, r0
    bt .L_06028F50
    cmp/eq #0x50, r0
    bt .L_06028F62
    cmp/eq #0x60, r0
    bt .L_06028F5C
    bra .L_06028F66
    nop
.L_06028F50:
    bra .L_06028F66
    mov.b r14, @r13
.L_06028F54:
    bra .L_06028F5E
    mov #0x2, r2
.L_06028F58:
    bra .L_06028F64
    mov #0x3, r1
.L_06028F5C:
    mov #0x4, r2
.L_06028F5E:
    bra .L_06028F66
    mov.b r2, @r13
.L_06028F62:
    mov #0x5, r1
.L_06028F64:
    mov.b r1, @r13
.L_06028F66:
    mov.b @r13, r2
    mov.b r2, @r4
.L_06028F6A:
    mov.l .L_pool_06029068, r3
    jsr @r3
    mov #0x1, r4
    mov.l .L_set_background_priority_0602906C, r2
    jsr @r2
    nop
    mov.l .L_draw_setup_06029070, r3
    jsr @r3
    nop
    mov.b @r12, r4
    mov.l .L_load_sector_map_06029074, r2
    jsr @r2
    extu.b r4, r4
    mov.b @r12, r4
    mov.l .L_load_ai_paths_06029078, r3
    jsr @r3
    extu.b r4, r4
    mov.l .L_pool_0602907C, r4
    mov.l .L_set_model_space_06029080, r2
    jsr @r2
    nop
    mov.l .L_pool_06029084, r4
    mov.l .L_set_texture_space_06029088, r3
    jsr @r3
    nop
    mov.b @r12, r4
    mov.l .L_load_course_models_0602908C, r2
    jsr @r2
    extu.b r4, r4
    mov.l .L_pool_06029090, r3
    extu.b r14, r0
    tst r0, r0
    bt/s .L_06028FB4
    mov.b r14, @r3
    mov.l .L_load_course_objects_06029094, r2
    jsr @r2
    nop
.L_06028FB4:
    mov.l .L_recording_start_06029098, r1
    jsr @r1
    nop
    mov.l .L_load_cars_0602909C, r2
    jsr @r2
    nop
    mov.l .L_pool_060290A0, r1
    mov.b @r1, r0
    cmp/eq #0x0, r0
    bt .L_06028FD0
    cmp/eq #0x3, r0
    bt .L_06028FD6
    bra .L_06028FDE
    nop
.L_06028FD0:
    mov.b @r12, r4
    bra .L_06028FD8
    extu.b r4, r4
.L_06028FD6:
    mov #0x1, r4
.L_06028FD8:
    mov.l .L_load_ai_cars_060290A4, r3
    jsr @r3
    nop
.L_06028FDE:
    mov.b @r13, r0
    cmp/eq #0x0, r0
    bt .L_06028FFC
    cmp/eq #0x1, r0
    bt .L_06029002
    cmp/eq #0x2, r0
    bt .L_06029006
    cmp/eq #0x3, r0
    bt .L_06028FFC
    cmp/eq #0x4, r0
    bt .L_06029006
    cmp/eq #0x5, r0
    bt .L_06029002
    bra .L_0602900E
    nop
.L_06028FFC:
    mov.b @r12, r4
    bra .L_06029008
    extu.b r4, r4
.L_06029002:
    bra .L_06029008
    mov #0x5, r4
.L_06029006:
    mov #0x6, r4
.L_06029008:
    mov.l .L_load_far_background_060290A8, r3
    jsr @r3
    nop
.L_0602900E:
    mov.l .L_PLAYER_CONFIG_060290AC, r13
    mov.b @r9, r3
    tst r3, r3
    bf .L_060290B4
    mov.b @r8, r4
    mov r4, r3
    shll r4
    shll2 r3
    add r3, r4
    mov.l .L_load_hood_picture_060290B0, r3
    exts.b r4, r4
    add r13, r4
    mov.b @(1, r4), r0
    jsr @r3
    mov r0, r4
    bra .L_060290CA
    nop
    .balign 4
.L_IS_REPLAY_06029030:
    .4byte IS_REPLAY
.L_pool_06029034:
    .4byte main_is_replay
.L_COURSE_06029038:
    .4byte COURSE
.L_pool_0602903C:
    .4byte main_replay_kind
.L_load_course_gst_06029040:
    .4byte load_course_gst
.L_pool_06029044:
    .4byte SHARED_DISC_GHOST
.L_ghost_load_06029048:
    .4byte ghost_load
.L_pool_0602904C:
    .4byte SHARED_MIRRORED
.L_VIEW_MIRRORED_06029050:
    .4byte VIEW_MIRRORED
.L_pool_06029054:
    .4byte SHARED_BACKGROUND
.L_pool_06029058:
    .4byte BACKGROUND_CHOICE
.L_IS_ATTRACT_0602905C:
    .4byte IS_ATTRACT
.L_pool_06029060:
    .4byte main_xband_on
.L_PADS_06029064:
    .4byte PADS
.L_pool_06029068:
    .4byte main_set_frame_rate
.L_set_background_priority_0602906C:
    .4byte set_background_priority
.L_draw_setup_06029070:
    .4byte draw_setup
.L_load_sector_map_06029074:
    .4byte load_sector_map
.L_load_ai_paths_06029078:
    .4byte load_ai_paths
.L_pool_0602907C:
    .4byte MODELS
.L_set_model_space_06029080:
    .4byte set_model_space
.L_pool_06029084:
    .4byte TEXTURES
.L_set_texture_space_06029088:
    .4byte set_texture_space
.L_load_course_models_0602908C:
    .4byte load_course_models
.L_pool_06029090:
    .4byte COURSE_OBJECTS_LOADED
.L_load_course_objects_06029094:
    .4byte load_course_objects
.L_recording_start_06029098:
    .4byte recording_start
.L_load_cars_0602909C:
    .4byte load_cars
.L_pool_060290A0:
    .4byte SHARED_MODE
.L_load_ai_cars_060290A4:
    .4byte load_ai_cars
.L_load_far_background_060290A8:
    .4byte load_far_background
.L_PLAYER_CONFIG_060290AC:
    .4byte PLAYER_CONFIG
.L_load_hood_picture_060290B0:
    .4byte load_hood_picture
.L_060290B4:
    mov.b @(1, r13), r0
    mov r0, r5
    mov.l .L_load_hood_picture_two_player_06029190, r3
    jsr @r3
    mov #0x0, r4
    mov.l .L_pool_06029194, r5
    mov.l .L_load_hood_picture_two_player_06029190, r3
    mov.b @(1, r5), r0
    mov r0, r5
    jsr @r3
    mov #0x1, r4
.L_060290CA:
    mov.l .L_pool_06029198, r3
    mov.b @r3, r0
    tst r0, r0
    bt .L_060290FC
    mov.l .L_pool_0602919C, r5
    mov.l .L_pool_060291A0, r4
    mov.l .L_pool_060291A4, r2
    jsr @r2
    nop
    mov.l .L_pool_060291A8, r3
    mov.b r14, @r3
    mov.l .L_pool_060291AC, r4
.L_060290E2:
    mov.b @r4, r3
    extu.b r3, r3
    and r14, r3
    cmp/eq r14, r3
    bt .L_060290E2
    mov.b r14, @r4
    mov #0x1A, r3
    mov.l .L_pool_060291B0, r2
    mov.b r3, @r2
.L_060290F4:
    mov.b @r4, r0
    extu.b r0, r0
    tst r14, r0
    bf .L_060290F4
.L_060290FC:
    mov.b @r9, r2
    tst r2, r2
    bt/s .L_06029108
    mov.b @r12, r0
    bra .L_0602910A
    mov r14, r13
.L_06029108:
    mov r11, r13
.L_0602910A:
    extu.b r0, r0
    cmp/eq #0x3, r0
    bt .L_06029118
    cmp/eq #0x4, r0
    bt .L_0602911C
    bra .L_0602911E
    nop
.L_06029118:
    bra .L_0602911E
    add #0x3, r13
.L_0602911C:
    add #0x5, r13
.L_0602911E:
    mov.l .L_pool_060291B4, r2
    jsr @r2
    extu.b r13, r4
    mov.l .L_arcade_lines_load, r2
    jsr @r2
    nop
    mov.l .L_vdp1x_list_copy_060291B8, r4
    mov.l .L_pool_060291BC, r3
    jsr @r3
    nop
    mov.l .L_load_records_060291C0, r2
    jsr @r2
    nop
    mov.l .L_pool_060291C4, r4
    mov.b @r10, r3
    tst r3, r3
    bt .L_06029142
    mov.l .L_pool_060291C8, r2
    mov.b @r2, r1
    tst r1, r1
    bt .L_06029144
.L_06029142:
    mov.b r11, @r4
.L_06029144:
    mov.b @r10, r3
    tst r3, r3
    bf .L_06029176
    mov.l .L_IS_ATTRACT_060291CC, r1
    mov.b @r1, r2
    tst r2, r2
    bf .L_06029176
    mov.l .L_pool_060291D0, r0
    mov.b @r0, r3
    tst r3, r3
    bf .L_06029176
    mov #0x8, r2
    mov.l .L_PLAYER_CONFIG_060291D4, r3
    mov.b @(1, r3), r0
    cmp/gt r2, r0
    bt .L_06029176
    mov.l .L_PADS_060291D8, r3
    mov #-0x71, r1
    mov.w .L_wpool_0602918C, r0
    mov.w @r3, r2
    extu.w r2, r2
    and r1, r2
    cmp/eq r0, r2
    bf .L_06029176
    mov.b r14, @r4
.L_06029176:
    mov.l .L_pool_060291DC, r2
    mov.b r14, @r2
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_0602918C:
    .2byte 0x5080
.L_wpool_0602918E:
    .2byte 0xFFFF
    .balign 4
.L_load_hood_picture_two_player_06029190:
    .4byte load_hood_picture_two_player
.L_pool_06029194:
    .4byte PLAYER_CONFIG_2
.L_pool_06029198:
    .4byte main_xband_on
.L_pool_0602919C:
    .4byte LINK_ERROR_PICTURES
.L_pool_060291A0:
    .4byte xberr_bin_name
.L_pool_060291A4:
    .4byte main_load_file
.L_pool_060291A8:
    .4byte LINK_MESSAGE_LOADED
.L_pool_060291AC:
    .4byte SMPC_SF
.L_pool_060291B0:
    .4byte SMPC_COMREG
.L_pool_060291B4:
    .4byte main_load_sounds
.L_arcade_lines_load:
    .4byte arcade_lines_load
.L_vdp1x_list_copy_060291B8:
    /* == Ultimate: vdp1x == */
    /* Whether VDP1 drew each list to its end: the race registers its list copy */
    /* (06047B90, which DMAs the next list over VDP1's command table) as a VBlank */
    /* task, from the literal at 060291B8; the kernel runs it in the VBlank-IN */
    /* handler when it takes a list, VDP1's deadline. Registered here instead, */
    /* the copy first notes VDP1's end status: count (0603E43C) counts the frames */
    /* where VDP1 was still drawing the list the copy replaces (the frame goes out */
    /* cut short, its end lost), for the debugger and the measuring tools */
    /* (docs/performance.md). Then, with the race block there (its first byte */
    /* 0x52; the main program's zeros before the first race), the copy goes */
    /* through the block's win_upload (its third entry, 0601870A: the window */
    /* reflection's uploads, src/race_block.s), which goes on to the copy. */
    .4byte vdp1x_list_copy  /* was 06047B90 */
.L_pool_060291BC:
    .4byte main_add_vblank_routine
.L_load_records_060291C0:
    .4byte load_records
.L_pool_060291C4:
    .4byte SHARED_HELD_BUTTONS_CODE
.L_pool_060291C8:
    .4byte main_replay_kind
.L_IS_ATTRACT_060291CC:
    .4byte IS_ATTRACT
.L_pool_060291D0:
    .4byte SHARED_MODE
.L_PLAYER_CONFIG_060291D4:
    .4byte PLAYER_CONFIG
.L_PADS_060291D8:
    .4byte PADS
.L_pool_060291DC:
    .4byte SHARED_CAME_FROM
