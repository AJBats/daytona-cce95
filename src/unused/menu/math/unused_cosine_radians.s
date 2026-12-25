/* unused_cosine_radians: CCE's 0603AA18-0603AA33
 * r0 = the cosine of r4, an angle in 16.16 radians: turns it into 65536ths of a turn and runs on
 * into cosine, which only code nothing uses calls. */
    .global unused_cosine_radians
unused_cosine_radians:
    mov.l .L_pool_0603AA90, r0
    dmuls.l r4, r0
    sts mach, r4
    nop
    /* cosine: r0 = cos(r4), 16.16; r4 = an angle, 65536 to the turn */
    .global cosine
cosine:
    mov.l .L_pool_0603AA94, r0
    add #0x8, r4
    and r0, r4
    mov.l .L_DAT_0603B022_0603AA9C, r0
    shlr2 r4
    add r4, r0
    mov.w @r0+, r0
    rts
    shll2 r0
    nop
