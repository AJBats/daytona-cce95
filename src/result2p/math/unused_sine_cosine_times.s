/* unused_sine_cosine_times: CCE's 0602D1A0-0602D1D7
 * r5 = r6 times the sine of r5, r6 = r6 times its cosine. */
    .global unused_sine_cosine_times
unused_sine_cosine_times:
    mov.l .L_pool_0602D1CC, r0
    add #0x8, r5
    and r0, r5
    mov.l .L_sine_table_0602D1D0, r0
    shlr2 r5
    add r5, r0
    mov.w @r0+, r1
    mov.w @r0+, r2
    shll2 r1
    dmuls.l r6, r1
    shll2 r2
    sts mach, r0
    sts macl, r5
    dmuls.l r6, r2
    xtrct r0, r5
    sts mach, r0
    sts macl, r6
    xtrct r0, r6
    rts
    neg r5, r0
    .balign 4
.L_pool_0602D1C8:
    .4byte 0x28BE60DC
.L_pool_0602D1CC:
    .4byte 0x0000FFF0
.L_sine_table_0602D1D0:
    .4byte sine_table
.L_DAT_0602D75A_0602D1D4:
    .4byte DAT_0602D75A
