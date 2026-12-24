/* unused_sine_cosine_times_store: CCE's 0602D1D8-0602D20B
 * r7 times the sine and cosine of r4, to r5 and r6. */
    .global unused_sine_cosine_times_store
unused_sine_cosine_times_store:
    mov.l .L_pool_0602D204, r0
    add #0x8, r4
    and r0, r4
    mov.l .L_sine_table_0602D208, r0
    shlr2 r4
    add r4, r0
    mov.w @r0+, r1
    mov.w @r0+, r2
    shll2 r1
    dmuls.l r7, r1
    shll2 r2
    sts mach, r0
    sts macl, r1
    dmuls.l r7, r2
    xtrct r0, r1
    mov.l r1, @r5
    sts mach, r0
    sts macl, r2
    xtrct r0, r2
    rts
    mov.l r2, @r6
    .2byte 0x0000
    .balign 4
.L_pool_0602D204:
    .4byte 0x0000FFF0
.L_sine_table_0602D208:
    .4byte sine_table
