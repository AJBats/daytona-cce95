/* set_sound_output: CCE's 06007BE6-06007C4F
 * Stereo or mono by r4: sets or clears bit 7 of the driver's byte 25A00483. Which is which is not
 * checked. */
    .global set_sound_output
set_sound_output:
    extu.b r4, r0
    sts.l pr, @-r15
    tst r0, r0
    add #-0x10, r15
    bt .L_06007BF6
    mov.w .L_wpool_06007C1C, r5
    bra .L_06007BF8
    nop
.L_06007BF6:
    mov #0x0, r5
.L_06007BF8:
    mov.l .L_pool_06007C48, r2
    extu.b r4, r4
    tst r4, r4
    bf/s .L_06007C12
    mov.b r5, @r2
    mov.l .L_reset_cd_direction_task_06007C4C, r4
    mov.l .L_task_add_06007C34, r3
    jsr @r3
    nop
    mov r0, r4
    add #0x10, r4
    mov #0x2, r2
    mov.b r2, @r4
.L_06007C12:
    add #0x10, r15
    lds.l @r15+, pr
    rts
    nop
.L_wpool_06007C1A:
    .2byte 0x00FF
.L_wpool_06007C1C:
    .2byte 0x0080
    .2byte 0xFFFF
    .balign 4
.L_cd_music_on_06007C20:
    .4byte cd_music_on
.L_cd_fade_state_06007C24:
    .4byte cd_fade_state
.L_cd_track_06007C28:
    .4byte cd_track
.L_cd_track_repeat_06007C2C:
    .4byte cd_track_repeat
.L_start_cd_track_task_06007C30:
    .4byte start_cd_track_task
.L_task_add_06007C34:
    .4byte task_add
.L_cd_get_status_06007C38:
    .4byte cd_get_status
.L_cd_play_06007C3C:
    .4byte cd_play
.L_task_remove_06007C40:
    .4byte task_remove
.L_cd_seek_06007C44:
    .4byte cd_seek
.L_pool_06007C48:
    .4byte 0x25A00483
.L_reset_cd_direction_task_06007C4C:
    .4byte reset_cd_direction_task
