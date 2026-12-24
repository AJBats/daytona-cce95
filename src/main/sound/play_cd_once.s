/* play_cd_once: CCE's 06007AF8-06007B2D
 * Plays the CD's track r4 at volume 6, once. */
    .global play_cd_once
play_cd_once:
    sts.l pr, @-r15
    add #-0x4, r15
    mov.l .L_cd_music_on_06007C20, r2
    mov.b r4, @r15
    mov.b @r2, r3
    tst r3, r3
    bt .L_06007B26
    mov #0x0, r1
    mov.l .L_cd_fade_state_06007C24, r0
    mov.b r1, @r0
    bsr set_cd_volume
    mov #0x6, r4
    mov.b @r15, r2
    mov #0x0, r1
    mov.l .L_start_cd_track_task_06007C30, r4
    mov.l .L_cd_track_06007C28, r3
    mov.b r2, @r3
    mov.l .L_cd_track_repeat_06007C2C, r2
    mov.b r1, @r2
    add #0x4, r15
    mov.l .L_task_add_06007C34, r1
    jmp @r1
    lds.l @r15+, pr
.L_06007B26:
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
