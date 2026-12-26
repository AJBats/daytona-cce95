/* ai_speed_step: CCE's 0603EE64-0603EEBB
 * Moves a computer's car's speed toward the one it wants, no faster than it can speed up at that
 * speed or brake. */
    .global ai_speed_step
ai_speed_step:
    mov.b @(148, gbr), r0
    tst r0, r0
    bt .L_0603EE6E
    rts
    nop
.L_0603EE6E:
    mov.b @(150, gbr), r0
    tst r0, r0
    bt .L_0603EE78
    rts
    nop
.L_0603EE78:
    mov.b @(151, gbr), r0
    tst r0, r0
    bt .L_0603EE82
    rts
    nop
.L_0603EE82:
    mov.l @(72, gbr), r0
    mov.l .L_pool_0603F098, r4
    mov r0, r1
    shlr16 r0
    add r14, r4
    mov.l @r4, r5
    /* == Ultimate: arcade_ai == */
    mov r0, r2
    mov.w @(CAR_WANTED, gbr), r0  /* km/h, 1/64: 0 but in one player's races */
    tst r0, r0
    bt .L_arcade_ai_speed
    mov r0, r5
    shll8 r5
    shll2 r5
    mov #0, r0
    mov.w r0, @(CAR_WANTED, gbr)
.L_arcade_ai_speed:
    mov r2, r0
    mov.l .L_pool_0603F09C, r4
    shll2 r0
    mov.l @(r0, r4), r6
    mov.l @(120, gbr), r0
    mov.l .L_pool_0603F0A0, r7
    dmuls.l r6, r0
    sts mach, r0
    sts macl, r6
    xtrct r0, r6
    sub r1, r5
    cmp/gt r6, r5
    bf .L_0603EEA8
    mov r6, r5
.L_0603EEA8:
    cmp/ge r7, r5
    bt .L_0603EEAE
    mov r7, r5
.L_0603EEAE:
    mov r1, r0
    add r5, r0
    cmp/pz r0
    bt .L_0603EEB8
    mov #0x0, r0
.L_0603EEB8:
    rts
    mov.l r0, @(72, gbr)
