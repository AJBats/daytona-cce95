/* unused_cosine_radians: CCE's 06035D70-06035D8B
 * r0 = the cosine of r4, 16.16 radians. */
    .global unused_cosine_radians
unused_cosine_radians:
    mov.l .L_pool_06035DE8, r0
    dmuls.l r4, r0
    sts mach, r4
    nop
FUN_06035D78:
    mov.l .L_pool_06035DEC, r0
    add #0x8, r4
    and r0, r4
    mov.l .L_DAT_0603637A_06035DF4, r0
    shlr2 r4
    add r4, r0
    mov.w @r0+, r0
    rts
    shll2 r0
    nop
