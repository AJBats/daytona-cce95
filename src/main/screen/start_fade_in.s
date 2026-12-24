/* start_fade_in: CCE's 06006268-0600626F
 * Starts a fade from fade_level up. */
    .global start_fade_in
start_fade_in:
    mov.l .L_fade_state_06006294, r0
    mov #0x1, r2
    rts
    mov.b r2, @r0
