/* unused_cosine_exact: CCE's 06035CA0-06035D3F
 * r0 = the cosine of r4, 16.16 radians, worked out by a series instead of the table; sine_exact is
 * the second entry. */
    .global unused_cosine_exact
unused_cosine_exact:
    mov.l .L_pool_06035D34, r0
    add r0, r4
    /* ? */
    .global unused_sine_exact
unused_sine_exact:
    tst r4, r4
    bt .L_06035D2E
    mov r15, r3
    add #-0x14, r15
    mov.l .L_pool_06035D38, r1
    mov.l .L_pool_06035D3C, r0
.L_06035CB0:
    cmp/ge r4, r0
    bt .L_06035CB8
    bra .L_06035CB0
    sub r1, r4
.L_06035CB8:
    neg r0, r0
.L_06035CBA:
    cmp/ge r0, r4
    bt .L_06035CC2
    bra .L_06035CBA
    add r1, r4
.L_06035CC2:
    mov r4, r1
    cmp/pz r1
    bt .L_06035CCA
    neg r1, r1
.L_06035CCA:
    mov.l .L_pool_06035D34, r0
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
    mova DAT_06035D40, r0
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
    bt .L_06035D28
    neg r0, r0
.L_06035D28:
    add #0x14, r15
    rts
    nop
.L_06035D2E:
    rts
    mov #0x0, r0
    .2byte 0x0000
    .balign 4
.L_pool_06035D34:
    .4byte 0x00019220
.L_pool_06035D38:
    .4byte 0x0006487F
.L_pool_06035D3C:
    .4byte 0x0003243F
