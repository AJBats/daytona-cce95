/* sine_cosine_times_store: CCE's 0603AAA0-0603AAD3
 * The same code as the race program's sine_cosine_times_store.
 * Nothing in the program leads here. */
    .global sine_cosine_times_store
sine_cosine_times_store:
    mov.l .L_pool_0603AACC, r0
    add #0x8, r4
    and r0, r4
    mov.l .L_DAT_0603B020_0603AAD0, r0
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
.L_pool_0603AACC:
    .4byte 0x0000FFF0
.L_DAT_0603B020_0603AAD0:
    .4byte DAT_0603B020
