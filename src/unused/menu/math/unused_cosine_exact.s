/* unused_cosine_exact: CCE's 0603A948-0603A9E7
 * r0 = the cosine of r4, 16.16 radians, worked out by a series instead of the table; sine_exact is
 * the second entry. Only the unused exact rotations call them. */
    .global unused_cosine_exact
unused_cosine_exact:
    mov.l .L_pool_0603A9DC, r0
    add r0, r4
unused_sine_exact:
    tst r4, r4
    bt .L_0603A9D6
    mov r15, r3
    add #-0x14, r15
    mov.l .L_pool_0603A9E0, r1
    mov.l .L_pool_0603A9E4, r0
.L_0603A958:
    cmp/ge r4, r0
    bt .L_0603A960
    bra .L_0603A958
    sub r1, r4
.L_0603A960:
    neg r0, r0
.L_0603A962:
    cmp/ge r0, r4
    bt .L_0603A96A
    bra .L_0603A962
    add r1, r4
.L_0603A96A:
    mov r4, r1
    cmp/pz r1
    bt .L_0603A972
    neg r1, r1
.L_0603A972:
    mov.l .L_pool_0603A9DC, r0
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
    mova DAT_0603A9E8, r0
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
    bt .L_0603A9D0
    neg r0, r0
.L_0603A9D0:
    add #0x14, r15
    rts
    nop
.L_0603A9D6:
    rts
    mov #0x0, r0
    .2byte 0x0000
    .balign 4
.L_pool_0603A9DC:
    .4byte 0x00019220
.L_pool_0603A9E0:
    .4byte 0x0006487F
.L_pool_0603A9E4:
    .4byte 0x0003243F
