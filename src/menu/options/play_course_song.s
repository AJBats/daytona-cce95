/* play_course_song: CCE's 06032E4A-06032E77
 * Plays the song chosen for a course, r4 (track from the table 002AD5F0). */
    .global play_course_song
play_course_song:
    sts.l pr, @-r15
    mov.l .L_pool_06032F2C, r3
    add #-0x4, r15
    mov.b r4, @r15
    jsr @r3
    mov #0x1, r4
    mov.l .L_pool_06032F30, r2
    jsr @r2
    nop
    mov.b @r15, r4
    mov.l .L_pool_06032F34, r0
    mov.l .L_pool_06032F38, r3
    mov.b @(r0, r4), r4
    jsr @r3
    extu.b r4, r4
    mov.l .L_pool_06032F3C, r2
    mov.l .L_pool_06032F40, r3
    jsr @r3
    mov.b @r2, r4
    mov.l .L_save_output_setting_06032F44, r2
    add #0x4, r15
    jmp @r2
    lds.l @r15+, pr
