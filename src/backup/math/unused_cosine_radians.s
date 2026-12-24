/* unused_cosine_radians: CCE's 0602FFD8-0602FFF3
 * r0 = the cosine of r4, 16.16 radians. */
    .global unused_cosine_radians
unused_cosine_radians:
    mov.l .L_pool_06030050, r0
    dmuls.l r4, r0
    sts mach, r4
    nop
FUN_0602FFE0:
    mov.l .L_pool_06030054, r0
    add #0x8, r4
    and r0, r4
    mov.l .L_DAT_060305E2_0603005C, r0
    shlr2 r4
    add r4, r0
    mov.w @r0+, r0
    rts
    shll2 r0
    nop
