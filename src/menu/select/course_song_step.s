    /* == Ultimate: course_song == */
/* course_song_step: a tick of the song on the course select. L and R step the course's song, the
 * setting Options > Sound has, and the song plays once the pad has been still for 20 ticks, so a run of
 * presses moves the drive once. From then on another course plays its own. Each linked console reads
 * its own player's pad for its own music. L and R with X, Y or Z held are the hidden button
 * combinations'. */
    .global course_song_step
course_song_step:
    mov.l r14, @-r15
    mov.l r13, @-r15
    sts.l pr, @-r15
    mov.l .L_course_song_wait_step, r14
    mov.l .L_shared_course_step, r1
    mov.b @r1, r13
    mov.l .L_shared_songs_step, r1
    mov.b @(3, r14), r0
    cmp/eq r13, r0
    bt/s .L_same_course_step
    add r13, r1
    mov r13, r0
    mov.b r0, @(3, r14)
    mov r1, r13
    bsr draw_course_song
    nop
    mov.b @(1, r14), r0
    tst r0, r0
    bf .L_play_soon_step
    bra .L_waiting_step
    nop
.L_same_course_step:
    mov r1, r13
    mov.l .L_main_pads_step, r2
    mov.l .L_shared_mode_step, r1
    mov.b @r1, r0
    mov #0x3, r3
    cmp/ge r3, r0
    bf .L_pad_step
    mov.l .L_shared_link_player_step, r1
    mov.b @r1, r0
    tst r0, r0
    bt .L_pad_step
    mov.l .L_main_pad_2_step, r2
.L_pad_step:
    mov.w @r2, r0
    tst #0x70, r0
    bf .L_waiting_step
    mov.w @(2, r2), r0
    mov.l .L_next_songs_step, r3
    tst #0x80, r0
    bf .L_step_step
    mov.l .L_previous_songs_step, r3
    tst #0x8, r0
    bt .L_waiting_step
.L_step_step:
    mov.b @r13, r0
    extu.b r0, r0
    mov #0xC, r1
    cmp/hi r1, r0
    bf .L_known_step
    mov #0x9, r0
.L_known_step:
    mov.b @(r0, r3), r0
    mov.b r0, @r13
    mov #0x1, r0
    mov.b r0, @(2, r14)
    bsr draw_course_song
    nop
    mov #0x1, r6
    mov r6, r5
    mov.l .L_play_sound_step, r2
    jsr @r2
    mov #0x0, r4
    mov.l .L_shared_music_volume_step, r1
    mov.b @r1, r0
    tst r0, r0
    bt .L_waiting_step  /* the music is off: the menu's tune goes on */
    mov.b @(1, r14), r0
    tst r0, r0
    bf .L_play_soon_step
    mov #0x1, r0
    mov.b r0, @(1, r14)
    mov #0x0, r6
    mov r6, r5
    mov.l .L_stop_sound_step, r2
    jsr @r2
    mov r6, r4
.L_play_soon_step:
    mov.l .L_pause_cd_step, r2
    jsr @r2
    mov #0x1, r4
    mov #0x14, r0
    bra .L_done_step
    mov.b r0, @r14
.L_waiting_step:
    mov.b @r14, r0
    tst r0, r0
    bt .L_done_step
    add #-0x1, r0
    tst r0, r0
    bf/s .L_done_step
    mov.b r0, @r14
    /* The drive has to have paused: the task that starts a track waits for it, and would start it
     * after the page has been left. */
    add #-0xC, r15
    mov.l .L_cd_get_status_step, r2
    jsr @r2
    mov r15, r4
    mov.b @r15, r0
    add #0xC, r15
    cmp/eq #0x1, r0
    bt .L_play_step
    mov #0x1, r0
    bra .L_done_step
    mov.b r0, @r14
.L_play_step:
    mov.b @r13, r0
    extu.b r0, r0
    mov #0xC, r1
    cmp/hi r1, r0
    bt .L_done_step
    mov.l .L_song_tracks_step, r1
    mov.l .L_play_cd_loop_step, r2
    jsr @r2
    mov.b @(r0, r1), r4
    mov.l .L_shared_music_volume_step, r1
    mov.l .L_set_cd_volume_step, r2
    jsr @r2
    mov.b @r1, r4
.L_done_step:
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
    .balign 4
.L_course_song_wait_step:
    .4byte course_song_wait
.L_shared_course_step:
    .4byte SHARED_COURSE
.L_shared_songs_step:
    .4byte SHARED_SONGS
.L_shared_mode_step:
    .4byte SHARED_MODE
.L_shared_link_player_step:
    .4byte SHARED_LINK_PLAYER
.L_shared_music_volume_step:
    .4byte SHARED_MUSIC_VOLUME
.L_main_pads_step:
    .4byte main_pads
.L_main_pad_2_step:
    .4byte main_pad_2
.L_next_songs_step:
    .4byte next_songs
.L_previous_songs_step:
    .4byte previous_songs
.L_song_tracks_step:
    .4byte song_tracks
.L_play_sound_step:
    .4byte main_play_sound
.L_stop_sound_step:
    .4byte main_stop_sound
.L_pause_cd_step:
    .4byte main_pause_cd
.L_cd_get_status_step:
    .4byte main_cd_get_status
.L_play_cd_loop_step:
    .4byte main_play_cd_loop
.L_set_cd_volume_step:
    .4byte main_set_cd_volume
    /* By song: the next and the previous, in the order of Options > Sound (tools/options_sound.py's
     * ORDER: 6 7 8 12 0 1 2 3 4 5, with 9 to 11 the same songs as 6 to 8), and the CD track. */
next_songs:
    .byte 1, 2, 3, 4, 5, 6, 7, 8, 12, 7, 8, 12, 0
previous_songs:
    .byte 12, 0, 1, 2, 3, 4, 5, 6, 7, 5, 6, 7, 8
song_tracks:
    .byte 2, 3, 4, 5, 6, 7, 23, 24, 25, 23, 24, 25, 22
    .balign 4
