/* load_sounds: CCE's 0600765C-06007849
 * Loads the sound file for r4 and tells the driver: 0 and 1 DAYTONA, 2 SELECT, 3 and 4 DAY3, 5 and
 * 6 DAY4, 7 GOAL, 8 LETTERS (ours, the name entry's); 1, 4 and 6 are the two-player files, one or the other by a flag. */
    .global load_sounds

/* Ultimate, both coaches: load_file for a sound file. The race's nine, DAY..., are on the disc twice, with DUSA's coach
 * and as .CCE with CCE's: SHARED_COACH says which. */
load_sound_file:
    mov.l .L_SHARED_COACH_load, r1
    mov.b @r1, r0
    tst r0, r0
    bt .L_load_as_named
    mov.b @r4, r0
    cmp/eq #0x44, r0  /* D */
    bf .L_load_as_named
    sts.l pr, @-r15
    add #-0x10, r15
    mov r15, r1
.L_name_to_the_dot:
    mov.b @r4+, r0
    mov.b r0, @r1
    cmp/eq #0x2E, r0
    bf/s .L_name_to_the_dot
    add #0x1, r1
    mov #0x43, r0  /* CCE */
    mov.b r0, @r1
    mov.b r0, @(1, r1)
    mov #0x45, r0
    mov.b r0, @(2, r1)
    mov #0x0, r0
    mov.b r0, @(3, r1)
    mov.l .L_load_file_real, r3
    jsr @r3
    mov r15, r4
    add #0x10, r15
    lds.l @r15+, pr
    rts
    nop
.L_load_as_named:
    mov.l .L_load_file_real, r3
    jmp @r3
    nop
    .balign 4
.L_SHARED_COACH_load:
    .4byte SHARED_COACH
.L_load_file_real:
    .4byte load_file

load_sounds:
    mov.l r14, @-r15
    mov #0x10, r0
    mov.l .L_sound_set_0600775C, r3
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov r4, r10
    sts.l pr, @-r15
    mov #0x1, r4
    add #-0x14, r15
    mov.b r10, @r3
    mov.b r0, @(4, r15)
    mov r4, r0
    mov.b r0, @(6, r15)
    mov r4, r0
    mov.b r0, @(7, r15)
    mov r4, r0
    mov.b r0, @(8, r15)
    mov r4, r0
    mov.b r0, @(9, r15)
    mov r4, r0
    mov.b r0, @(10, r15)
    mov r15, r4
    add #0x4, r4
    bsr send_sound_command
    nop
    bsr run_sound_commands
    nop
    extu.b r10, r5
    mov.l .L_sound_area_maps_06007760, r0
    mov #0x0, r4
    mov.l .L_sound_area_map_sizes_06007768, r3
    shll2 r5
    mov.l .L_pool_06007764, r7
    mov.l r5, @r15
    mov.l @(r0, r5), r5
    mov.l @r15, r6
    bra .L_060076B4
    add r3, r6
.L_060076AC:
    mov.b @r5+, r3
    add #0x1, r4
    mov.b r3, @r7
    add #0x1, r7
.L_060076B4:
    mov.l @r6, r2
    cmp/hs r2, r4
    bf .L_060076AC
    mov #0x8, r11
    mov r11, r0
    mov #0x0, r12
    mov.b r0, @(4, r15)
    mov r15, r4
    mov r12, r0
    add #0x4, r4
    mov.b r0, @(6, r15)
    bsr send_sound_command
    nop
    extu.b r10, r0
    mov.l .L_pool_0600776C, r4
    cmp/eq #0x0, r0
    mov.l .L_pool_06007770, r13
    mov.l .L_load_file_06007774, r14
    bt .L_060076FA
    cmp/eq #0x1, r0
    bt .L_06007700
    cmp/eq #0x2, r0
    bt .L_06007718
    cmp/eq #0x3, r0
    bt .L_0600771E
    cmp/eq #0x4, r0
    bt .L_06007724
    cmp/eq #0x5, r0
    bt .L_0600773C
    cmp/eq #0x6, r0
    bt .L_06007742
    cmp/eq #0x7, r0
    bt .L_060077A0
    cmp/eq #0x8, r0
    bt load_letters
    bra .L_060077A8
    nop
.L_060076FA:
    mov.l .L_daytona_snd_name_06007778, r4
    bra .L_060077A4
    mov r13, r5
.L_06007700:
    mov.b @r4, r0
    tst r0, r0
    bt .L_0600770C
    mov.l .L_dayt2pm_snd_name_0600777C, r4
    bra .L_06007710
    mov r13, r5
.L_0600770C:
    mov.l .L_dayt2p_snd_name_06007780, r4
    mov r13, r5
.L_06007710:
    jsr @r14
    nop
    bra .L_060077A8
    nop
.L_06007718:
    mov.l .L_select_snd_name_06007784, r4
    bra .L_060077A4
    mov r13, r5
.L_0600771E:
    mov.l .L_day3_1p_snd_name_06007788, r4
    bra .L_060077A4
    mov r13, r5
.L_06007724:
    mov.b @r4, r0
    tst r0, r0
    bt .L_06007730
    mov.l .L_day3_2pm_snd_name_0600778C, r4
    bra .L_06007734
    mov r13, r5
.L_06007730:
    mov.l .L_day3_2p_snd_name_06007790, r4
    mov r13, r5
.L_06007734:
    jsr @r14
    nop
    bra .L_060077A8
    nop
.L_0600773C:
    mov.l .L_day4_1p_snd_name_06007794, r4
    bra .L_060077A4
    mov r13, r5
.L_06007742:
    mov.b @r4, r0
    tst r0, r0
    bt .L_0600774E
    mov.l .L_day4_2pm_snd_name_06007798, r4
    bra .L_06007752
    mov r13, r5
.L_0600774E:
    mov r13, r5
    mov.l .L_day4_2p_snd_name_0600779C, r4
.L_06007752:
    jsr @r14
    nop
    bra .L_060077A8
    nop
    .2byte 0xFFFF
    .balign 4
.L_sound_set_0600775C:
    .4byte sound_set
.L_sound_area_maps_06007760:
    .4byte sound_area_maps
.L_pool_06007764:
    .4byte SOUND_MAPS
.L_sound_area_map_sizes_06007768:
    .4byte sound_area_map_sizes
.L_pool_0600776C:
    .4byte SOUND_IS_MONO
.L_pool_06007770:
    .4byte SOUND_FILE
.L_load_file_06007774:
    .4byte load_sound_file
.L_daytona_snd_name_06007778:
    .4byte daytona_snd_name
.L_dayt2pm_snd_name_0600777C:
    .4byte dayt2pm_snd_name
.L_dayt2p_snd_name_06007780:
    .4byte dayt2p_snd_name
.L_select_snd_name_06007784:
    .4byte select_snd_name
.L_day3_1p_snd_name_06007788:
    .4byte day3_1p_snd_name
.L_day3_2pm_snd_name_0600778C:
    .4byte day3_2pm_snd_name
.L_day3_2p_snd_name_06007790:
    .4byte day3_2p_snd_name
.L_day4_1p_snd_name_06007794:
    .4byte day4_1p_snd_name
.L_day4_2pm_snd_name_06007798:
    .4byte day4_2pm_snd_name
.L_day4_2p_snd_name_0600779C:
    .4byte day4_2p_snd_name
.L_060077A0:
    mov.l .L_goal_snd_name_060078A4, r4
    mov r13, r5
.L_060077A4:
    jsr @r14
    nop
    bra .L_060077A8
    nop
load_letters:
    mov.l .L_letters_snd_name, r4
    jsr @r14
    mov r13, r5
.L_060077A8:
    mov.w .L_wpool_0600789A, r5
    mov r12, r4
    mov.l .L_sound_area_map_sizes_060078B0, r3
    mov.l .L_pool_060078A8, r2
    mov.l .L_pool_060078AC, r6
    mov.b r5, @r2
    mov.l @r15, r7
    bra .L_060077C0
    add r3, r7
.L_060077BA:
    add #0x1, r4
    mov.b r5, @r6
    add #0x8, r6
.L_060077C0:
    mov.l @r7, r3
    add #-0x2, r3
    shlr2 r3
    shlr r3
    cmp/hs r3, r4
    bf .L_060077BA
    mov.w .L_wpool_0600789C, r0
    mov r15, r4
    mov.b r0, @(4, r15)
    add #0x4, r4
    mov r12, r0
    mov.b r0, @(6, r15)
    bsr send_sound_command
    nop
    mov.w .L_wpool_0600789E, r0
    mov r15, r4
    mov.b r0, @(4, r15)
    add #0x4, r4
    mov r12, r0
    mov.b r0, @(6, r15)
    mov r12, r0
    mov.b r0, @(7, r15)
    bsr send_sound_command
    nop
    bsr run_sound_commands
    nop
    mov #0x5, r0
    mov #0x0, r14
    mov.b r0, @(4, r15)
    mov #0x7F, r0
    mov.b r0, @(7, r15)
    mov r12, r0
    mov.b r0, @(8, r15)
.L_06007802:
    mov r14, r0
    mov.b r0, @(6, r15)
    mov r15, r4
    add #0x4, r4
    bsr send_sound_command
    nop
    add #0x1, r14
    mov r14, r0
    mov r15, r4
    mov.b r0, @(6, r15)
    add #0x4, r4
    bsr send_sound_command
    nop
    add #0x1, r14
    cmp/hs r11, r14
    bf .L_06007802
    bsr run_sound_commands
    nop
    mov r15, r4
    mov.w .L_wpool_060078A0, r0
    add #0x4, r4
    mov.b r0, @(4, r15)
    mov #0xF, r0
    mov.b r0, @(6, r15)
    bsr send_sound_command
    nop
    bsr run_sound_commands
    nop
    add #0x14, r15
    lds.l @r15+, pr
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
