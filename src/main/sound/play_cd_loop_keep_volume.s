/* play_cd_loop_keep_volume: CCE's 06007A74-06007A97
 * play_cd_loop that leaves the volume as it is. */
    .global play_cd_loop_keep_volume
play_cd_loop_keep_volume:
    mov.l .L_cd_music_on_06007AE0, r2
    mov.b @r2, r3
    tst r3, r3
    bt .L_06007A94
    mov.l .L_cd_fade_state_06007AE4, r0
    mov #0xF, r2
    mov.l .L_cd_track_06007AE8, r3
    mov #0x0, r1
    mov.b r1, @r0
    mov.b r4, @r3
    mov.l .L_cd_track_repeat_06007AEC, r1
    mov.b r2, @r1
    mov.l .L_start_cd_track_task_06007AF0, r4
    mov.l .L_task_add_06007AF4, r2
    jmp @r2
    nop
.L_06007A94:
    rts
    nop
