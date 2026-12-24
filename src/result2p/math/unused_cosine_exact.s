/* unused_cosine_exact: CCE's 0602D080-0602D11F
 * r0 = the cosine of r4, 16.16 radians, worked out by a series instead of the table; sine_exact is
 * the second entry. */
    .global unused_cosine_exact
unused_cosine_exact:
    mov.l .L_pool_0602D114, r0
    add r0, r4
    /* ? */
    .global unused_sine_exact
unused_sine_exact:
    tst r4, r4
    bt .L_0602D10E
    mov r15, r3
    add #-0x14, r15
    mov.l .L_pool_0602D118, r1
    mov.l .L_pool_0602D11C, r0
.L_0602D090:
    cmp/ge r4, r0
    bt .L_0602D098
    bra .L_0602D090
    sub r1, r4
.L_0602D098:
    neg r0, r0
.L_0602D09A:
    cmp/ge r0, r4
    bt .L_0602D0A2
    bra .L_0602D09A
    add r1, r4
.L_0602D0A2:
    mov r4, r1
    cmp/pz r1
    bt .L_0602D0AA
    neg r1, r1
.L_0602D0AA:
    mov.l .L_pool_0602D114, r0
    sub r0, r1
    dmuls.l r1, r1
    sts mach, r0
    sts macl, r1
    xtrct r0, r1
    dmuls.l r1, r1
    sts mach, r0
    sts macl, r2
    xtrct r0, r2
    mov.l r2, @-r3
    dmuls.l r1, r2
    sts mach, r0
    sts macl, r2
    xtrct r0, r2
    mov.l r2, @-r3
    dmuls.l r1, r2
    sts mach, r0
    sts macl, r2
    xtrct r0, r2
    mov.l r2, @-r3
    dmuls.l r1, r2
    sts mach, r0
    sts macl, r2
    xtrct r0, r2
    mov.l r2, @-r3
    dmuls.l r1, r2
    sts mach, r0
    sts macl, r2
    xtrct r0, r2
    mov.l r2, @-r3
    clrmac
    mova DAT_0602D120, r0
    mac.l @r0+, @r3+
    mac.l @r0+, @r3+
    mac.l @r0+, @r3+
    mac.l @r0+, @r3+
    mac.l @r0+, @r3+
    sts mach, r2
    shar r1
    sub r1, r2
    mov #0x1, r0
    shll16 r0
    add r2, r0
    cmp/pz r4
    bt .L_0602D108
    neg r0, r0
.L_0602D108:
    add #0x14, r15
    rts
    nop
.L_0602D10E:
    rts
    mov #0x0, r0
    .2byte 0x0000
    .balign 4
.L_pool_0602D114:
    .4byte 0x00019220
.L_pool_0602D118:
    .4byte 0x0006487F
.L_pool_0602D11C:
    .4byte 0x0003243F
