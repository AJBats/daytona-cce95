/* speed_step: CCE's 060366EC-06036763
 * Adds CAR_ACCEL to CAR_SPEED, and works out the rpm from it and how far it is past the limit. */
    .global speed_step
speed_step:
    mov r14, r0
    mov.l @(CAR_SPEED, r0), r4
    mov.w .L_CAR_ACCEL_0603673A, r2
    mov.l @(r0, r2), r3
    add r3, r4
    mov.l r4, @(CAR_SPEED, r0)
    cmp/pz r4
    bt .L_06036702
    mov #0x0, r3
    mov.l r3, @(CAR_SPEED, r0)
    mov.l r3, @(r0, r2)
.L_06036702:
    mov.w .L_CAR_GEAR_0603673C, r2
    mov.l @(CAR_SPEED, r0), r3
    mov.w @(r0, r2), r4
    mov.l .L_tuning_gear_ratios_06036740, r5
    shll2 r4
    add r5, r4
    mov.l @r4, r4
    mov.l .L_pool_06036744, r5
    dmuls.l r3, r4
    nop
    nop
    sts mach, r3
    sts macl, r4
    xtrct r3, r4
    dmuls.l r4, r5
    mov.w .L_CAR_RPM_0603673E, r1
    mov #0x0, r3
    sts mach, r4
    sts macl, r5
    xtrct r4, r5
    shlr16 r5
    mov r5, r6
    mov.l .L_pool_06036748, r4
    cmp/gt r3, r5
    bt .L_0603674C
    mov r3, r5
    bra .L_06036752
    nop
.L_CAR_ACCEL_0603673A:
    .2byte CAR_ACCEL
.L_CAR_GEAR_0603673C:
    .2byte CAR_GEAR
.L_CAR_RPM_0603673E:
    .2byte CAR_RPM
    .balign 4
.L_tuning_gear_ratios_06036740:
    .4byte tuning_gear_ratios
.L_pool_06036744:
    .4byte 0x0332ED21
.L_pool_06036748:
    .4byte 0x00002134
.L_0603674C:
    cmp/gt r5, r4
    bt .L_06036752
    mov r4, r5
.L_06036752:
    mov.l r5, @(r0, r1)
    sub r5, r6
    cmp/pz r6
    bt .L_0603675C
    mov #0x0, r6
.L_0603675C:
    mov.w .L_CAR_RPM_OVER_0603678E, r1
    mov.l r6, @(r0, r1)
    rts
    nop
.L_CAR_RPM_OVER_0603678E:
    .2byte CAR_RPM_OVER
