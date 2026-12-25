/* unused_atan2_radians: CCE's 06035E2C-06035E47
 * atan2 in 16.16 radians. */
    .global unused_atan2_radians
unused_atan2_radians:
    sts.l pr, @-r15
    bsr unused_atan2
    nop
    mov.l .L_pool_06035E44, r1
    dmuls.l r0, r1
    sts mach, r1
    sts macl, r0
    xtrct r1, r0
    lds.l @r15+, pr
    rts
    nop
    .2byte 0x0000
    .balign 4
.L_pool_06035E44:
    .4byte 0x0006487F
