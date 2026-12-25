/* unused_rotate_xy: CCE's 06036238-06036283
 * Turns the point (r5, r6) by r4, 65536 to the turn. */
    .global unused_rotate_xy
unused_rotate_xy:
    mov.l .L_pool_0603627C, r0
    add #0x8, r4
    and r0, r4
    mov.l .L_sine_table_06036280, r0
    shlr2 r4
    add r4, r0
    mov.w @r0+, r1
    mov.w @r0+, r2
    shll2 r1
    shll2 r2
    neg r1, r0
    mov.l r2, @-r15
    mov.l r1, @-r15
    mov.l r0, @-r15
    mov.l r2, @-r15
    mov r15, r2
    mov.l r6, @-r15
    mov.l r5, @-r15
    mov.l r6, @-r15
    mov.l r5, @-r15
    clrmac
    mac.l @r15+, @r2+
    mac.l @r15+, @r2+
    sts mach, r0
    sts macl, r5
    xtrct r0, r5
    clrmac
    mac.l @r15+, @r2+
    mac.l @r15+, @r2+
    sts mach, r0
    sts macl, r6
    xtrct r0, r6
    rts
    add #0x10, r15
    .balign 4
.L_pool_0603627C:
    .4byte 0x0000FFF0
.L_sine_table_06036280:
    .4byte sine_table
