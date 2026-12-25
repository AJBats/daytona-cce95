/* unused_cosine_radians: CCE's 0602D150-0602D16B
 * r0 = the cosine of r4, 16.16 radians. */
    .global unused_cosine_radians
unused_cosine_radians:
    mov.l .L_pool_0602D1C8, r0
    dmuls.l r4, r0
    sts mach, r4
    nop
FUN_0602D158:
    mov.l .L_pool_0602D1CC, r0
    add #0x8, r4
    and r0, r4
    mov.l .L_DAT_0602D75A_0602D1D4, r0
    shlr2 r4
    add r4, r0
    mov.w @r0+, r0
    rts
    shll2 r0
    nop
