/* unused_sine_radians: CCE's 06035D54-06035D6F
 * r0 = the sine of r4, an angle in 16.16 radians: turns it into 65536ths of a turn and runs on into
 * sine. */
    .global unused_sine_radians
unused_sine_radians:
    mov.l .L_pool_06035DE8, r0
    dmuls.l r4, r0
    sts mach, r4
    nop
    mov.l .L_pool_06035DEC, r0
    add #0x8, r4
    and r0, r4
    mov.l .L_sine_table_06035DF0, r0
    shlr2 r4
    add r4, r0
    mov.w @r0+, r0
    rts
    shll2 r0
    nop
