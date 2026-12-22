/* play_song: CCE's 06030C5A-06030C7B
 * Stops the music and plays song r4. The name is a guess. */
    .global play_song
play_song:
    sts.l pr, @-r15
    mov.l .L_pool_06030E50, r3
    add #-0x4, r15
    mov.b r4, @r15
    jsr @r3
    mov #0x1, r4
    mov.b @r15, r4
    mov.l .L_pool_06030E68, r3
    jsr @r3
    nop
    mov #0x0, r2
    mov.l .L_pool_06030E64, r3
    mov.b r2, @r3
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
