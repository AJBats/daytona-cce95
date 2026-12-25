/* play_cd_loop: CCE's 06007A98-06007AF7
 * Plays the CD's track r4 at volume 6, over and over. */
    .global play_cd_loop
play_cd_loop:
    sts.l pr, @-r15
    add #-0x4, r15
    mov.l .L_cd_music_on_06007AE0, r2
    mov.b r4, @r15
    mov.b @r2, r3
    tst r3, r3
    bt .L_06007AC6
    mov #0x0, r1
    mov.l .L_cd_fade_state_06007AE4, r0
    mov.b r1, @r0
    bsr set_cd_volume
    mov #0x6, r4
    mov.b @r15, r2
    mov #0xF, r1
    mov.l .L_start_cd_track_task_06007AF0, r4
    mov.l .L_cd_track_06007AE8, r3
    mov.b r2, @r3
    mov.l .L_cd_track_repeat_06007AEC, r2
    mov.b r1, @r2
    add #0x4, r15
    mov.l .L_task_add_06007AF4, r1
    jmp @r1
    lds.l @r15+, pr
.L_06007AC6:
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
.L_wpool_06007ACE:
    .2byte 0x0088
.L_wpool_06007AD0:
    .2byte 0x0080
.L_wpool_06007AD2:
    .2byte 0x00C0
.L_wpool_06007AD4:
    .2byte 0x0081
    .2byte 0xFFFF
    .balign 4
.L_song_controls_by_bank_06007AD8:
    .4byte song_controls_by_bank
.L_effect_return_values_06007ADC:
    .4byte effect_return_values
.L_cd_music_on_06007AE0:
    .4byte cd_music_on
.L_cd_fade_state_06007AE4:
    .4byte cd_fade_state
.L_cd_track_06007AE8:
    .4byte cd_track
.L_cd_track_repeat_06007AEC:
    .4byte cd_track_repeat
.L_start_cd_track_task_06007AF0:
    .4byte start_cd_track_task
.L_task_add_06007AF4:
    .4byte task_add
