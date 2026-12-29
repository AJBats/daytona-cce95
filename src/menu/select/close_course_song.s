    /* == Ultimate: course_song == */
/* close_course_song: the course select is left. A song that was heard stops and the menu's tune comes
 * back; a changed choice is saved, but not in a linked game, where the other console would wait. */
    .global close_course_song
close_course_song:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov.l .L_course_song_wait_close, r14
    mov.b @(1, r14), r0
    tst r0, r0
    bt .L_quiet_close
    mov #0x0, r0
    mov.b r0, @r14
    mov.b r0, @(1, r14)
    mov.l .L_pause_cd_close, r2
    jsr @r2
    mov #0x1, r4
    mov #0x0, r6
    mov r6, r5
    mov.l .L_play_sound_close, r2
    jsr @r2
    mov r6, r4
.L_quiet_close:
    mov.b @(2, r14), r0
    tst r0, r0
    bt .L_done_close
    mov #0x0, r0
    mov.b r0, @(2, r14)
    mov.l .L_shared_mode_close, r1
    mov.b @r1, r0
    mov #0x3, r1
    cmp/ge r1, r0
    bt .L_done_close
    mov.l .L_write_save_close, r2
    jsr @r2
    nop
.L_done_close:
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
    .balign 4
.L_course_song_wait_close:
    .4byte course_song_wait
.L_shared_mode_close:
    .4byte SHARED_MODE
.L_pause_cd_close:
    .4byte main_pause_cd
.L_play_sound_close:
    .4byte main_play_sound
.L_write_save_close:
    .4byte write_save
