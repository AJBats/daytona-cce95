/* unused_sine_cosine_times: CCE's 0603AA68-0603AA9F
 * The same code as the backup program's unused_sine_cosine_times.
 * Nothing in the program leads here. */
    .global unused_sine_cosine_times
unused_sine_cosine_times:
    mov.l .L_pool_0603AA94, r0
    add #0x8, r5
    and r0, r5
    mov.l .L_sine_table_0603AA98, r0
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
.L_pool_0603AA90:
    .4byte 0x28BE60DC
.L_pool_0603AA94:
    .4byte 0x0000FFF0
.L_sine_table_0603AA98:
    .4byte sine_table
.L_DAT_0603B022_0603AA9C:
    .4byte DAT_0603B022
