/* unused_sine_radians: CCE's 0603A9FC-0603AA17
 * r0 = the sine of r4, an angle in 16.16 radians: turns it into 65536ths of a turn and runs on into
 * sine. Nothing calls it. */
    .global unused_sine_radians
unused_sine_radians:
    mov.l .L_pool_0603AA90, r0
    dmuls.l r4, r0
    sts mach, r4
    nop
    /* sine: r0 = sin(r4), 16.16; r4 = an angle, 65536 to the turn */
    .global sine
sine:
    mov.l .L_pool_0603AA94, r0
    add #0x8, r4
    and r0, r4
    mov.l .L_DAT_0603B020_0603AA98, r0
    shlr2 r4
    add r4, r0
    mov.w @r0+, r0
    rts
    shll2 r0
    nop
