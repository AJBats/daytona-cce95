/* fade_cd_out: CCE's 06007CCC-06007CE3
 * Starts fading the CD's music out. */
    .global fade_cd_out
fade_cd_out:
    mov.l .L_cd_fade_state_06007D64, r2
    mov #0x0, r1
    mov.l .L_cd_fade_count_06007D68, r0
    mov #0x2, r3
    mov.b r3, @r2
    mov #0x6, r3
    mov.b r1, @r0
    mov r3, r4
    mov.l .L_cd_fade_level_06007D6C, r1
    mov.b r3, @r1
    bra set_cd_volume
    nop
