/* set_fade_speed: CCE's 060062AC-060062BF
 * Sets how much a step of the fade is. */
    .global set_fade_speed
set_fade_speed:
    mov.l .L_fade_speed_060062E4, r5
    extu.w r4, r0
    tst r0, r0
    bt .L_060062B8
    bra .L_060062BC
    mov.w r4, @r5
.L_060062B8:
    mov #0x6, r2
    mov.w r2, @r5
.L_060062BC:
    rts
    nop
