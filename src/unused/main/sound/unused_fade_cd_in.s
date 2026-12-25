/* unused_fade_cd_in: CCE's 06007CB4-06007CCB
 * Starts fading the CD's music in. */
    .global unused_fade_cd_in
unused_fade_cd_in:
    mov.l r14, @-r15
    mov #0x1, r3
    mov.l .L_cd_fade_state_06007D64, r2
    mov #0x0, r14
    mov.l .L_cd_fade_level_06007D6C, r1
    mov r14, r4
    mov.b r3, @r2
    mov.l .L_cd_fade_count_06007D68, r3
    mov.b r14, @r3
    mov.b r14, @r1
    bra set_cd_volume
    mov.l @r15+, r14
