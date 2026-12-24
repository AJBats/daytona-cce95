/* gearbox_manual: CCE's 0604D94C-0604DAD7
 * The manual gearbox: takes the gear asked for (CAR_GEAR_WANTED), the downshift's rpm overshoot,
 * the rev limit, and the shown rpm. */
    .global gearbox_manual
gearbox_manual:
    sts.l pr, @-r15
    mov.w .L_CAR_SHIFT_TIMER_0604D960, r1
    mov.l @(r0, r1), r3
    tst r3, r3
    bt .L_0604D97C
    cmp/pz r3
    bf .L_0604D962
    add #-0x1, r3
    bra .L_0604D97C
    mov.l r3, @(r0, r1)
.L_CAR_SHIFT_TIMER_0604D960:
    .2byte CAR_SHIFT_TIMER
.L_0604D962:
    add #0x1, r3
    mov.l r3, @(r0, r1)
    mov.w .L_CAR_SPEED_0604D990, r2
    mov.l @(r0, r2), r1
    tst r1, r1
    /* == Ultimate: gearbox == */
    nop
    mov.w .L_CAR_DOWNSHIFT_RPM_0604D992, r2
    mov.w .L_CAR_RPM_0604D994, r1
    mov.l @(r0, r2), r3
    mov.l r3, @(r0, r1)
    mov.w .L_wpool_0604D996, r4
    sub r4, r3
    mov.l r3, @(r0, r2)
.L_0604D97C:
    mov.w .L_CAR_GEAR_0604D998, r1
    mov.w @(r0, r1), r2
    mov.w .L_CAR_GEAR_WANTED_0604D99A, r5
    mov.w @(r0, r5), r6
    cmp/eq r2, r6
    bt .L_0604DA34
    cmp/gt r2, r6
    bt .L_0604D99C
    bra .L_0604D9EC
    nop
.L_CAR_SPEED_0604D990:
    .2byte CAR_SPEED
.L_CAR_DOWNSHIFT_RPM_0604D992:
    .2byte CAR_DOWNSHIFT_RPM
.L_CAR_RPM_0604D994:
    .2byte CAR_RPM
.L_wpool_0604D996:
    /* == Ultimate: gearbox == */
    .2byte 0x009C
.L_CAR_GEAR_0604D998:
    .2byte CAR_GEAR
.L_CAR_GEAR_WANTED_0604D99A:
    .2byte CAR_GEAR_WANTED
.L_0604D99C:
    mov #0x3, r3
    cmp/eq r3, r2
    bt .L_0604DA34
    mov.w r6, @(r0, r1)
    mov.w .L_CAR_RPM_0604D9DE, r3
    mov.l @(r0, r3), r4
    shll16 r4
    mov r2, r5
    mov.l .L_tuning_gear_ratios_0604D9E4, r8
    mov r8, r9
    shll2 r5
    add r5, r8
    mov.l @r8, r7
    mov r6, r5
    dmuls.l r7, r4
    shll2 r5
    add r5, r9
    sts mach, r7
    sts macl, r4
    mov.l @r9, r5
    xtrct r7, r4
    mov.l .L_divide_fixed_0604D9E8, r0
    jsr @r0
    nop
    mov.w .L_CAR_RPM_0604D9DE, r3
    shlr16 r0
    mov r0, r4
    mov r14, r0
    mov.l r4, @(r0, r3)
    /* == Ultimate: gearbox == */
    mov #8, r5
    mov.w .L_CAR_SHIFT_TIMER_0604D9E0, r1
    bra .L_0604DA34
    mov.l r5, @(r0, r1)
.L_CAR_RPM_0604D9DE:
    .2byte CAR_RPM
.L_CAR_SHIFT_TIMER_0604D9E0:
    .2byte CAR_SHIFT_TIMER
.L_wpool_0604D9E2:
    .2byte 0x0000
    .balign 4
.L_tuning_gear_ratios_0604D9E4:
    .4byte tuning_gear_ratios
.L_divide_fixed_0604D9E8:
    .4byte divide_fixed
.L_0604D9EC:
    tst r2, r2
    bt .L_0604DA34
    mov.w r6, @(r0, r1)
    mov.w .L_CAR_RPM_0604DA70, r3
    mov.l @(r0, r3), r4
    shll16 r4
    mov r2, r5
    mov.l .L_tuning_gear_ratios_0604DA84, r8
    mov r8, r9
    shll2 r5
    add r5, r8
    mov.l @r8, r7
    mov r6, r5
    dmuls.l r7, r4
    shll2 r5
    add r5, r9
    sts mach, r7
    sts macl, r4
    mov.l @r9, r5
    xtrct r7, r4
    mov.l .L_divide_fixed_0604DA88, r0
    jsr @r0
    nop
    mov.w .L_CAR_RPM_0604DA70, r3
    shlr16 r0
    mov r0, r4
    mov r14, r0
    mov.l r4, @(r0, r3)
    mov.w .L_wpool_0604DA72, r5
    mov.w .L_CAR_DOWNSHIFT_RPM_0604DA74, r1
    add r5, r4
    mov.l r4, @(r0, r1)
    /* == Ultimate: gearbox == */
    mov #8, r4
    neg r4, r4
    mov.w .L_CAR_SHIFT_TIMER_0604DA76, r3
    mov.l r4, @(r0, r3)
.L_0604DA34:
    mov.w .L_wpool_0604DA78, r3
    mov.w .L_CAR_RPM_0604DA70, r1
    mov.l @(r0, r1), r4
    cmp/gt r4, r3
    bt .L_0604DA48
    mov #-0x1, r4
    extu.b r4, r4
    mov.w .L_CAR_BRAKE_0604DA7A, r5
    mov.l r3, @(r0, r1)
    mov.l r4, @(r0, r5)
.L_0604DA48:
    mov.w .L_CAR_ENGINE_RPM_0604DA7C, r6
    mov.w .L_CAR_WHEELSPIN_RPM_0604DA7E, r2
    mov.l @(r0, r6), r3
    mov.l @(r0, r1), r4
    mov.l @(r0, r2), r5
    add r5, r4
    sub r3, r4
    mov.w .L_CAR_GEAR_0604DA80, r1
    mov.l .L_pool_0604DA8C, r7
    mov.w @(r0, r1), r2
    shll2 r2
    shll r2
    add r2, r7
    mov.l @r7, r8
    mov.l @(4, r7), r9
    cmp/gt r8, r4
    bt .L_0604DA90
    mov r8, r4
    bra .L_0604DA96
    nop
.L_CAR_RPM_0604DA70:
    .2byte CAR_RPM
.L_wpool_0604DA72:
    /* == Ultimate: gearbox == */
    .2byte 0x04E2
.L_CAR_DOWNSHIFT_RPM_0604DA74:
    .2byte CAR_DOWNSHIFT_RPM
.L_CAR_SHIFT_TIMER_0604DA76:
    .2byte CAR_SHIFT_TIMER
.L_wpool_0604DA78:
    .2byte 0x2134
.L_CAR_BRAKE_0604DA7A:
    .2byte CAR_BRAKE
.L_CAR_ENGINE_RPM_0604DA7C:
    .2byte CAR_ENGINE_RPM
.L_CAR_WHEELSPIN_RPM_0604DA7E:
    .2byte CAR_WHEELSPIN_RPM
.L_CAR_GEAR_0604DA80:
    .2byte CAR_GEAR
.L_wpool_0604DA82:
    .2byte 0x0000
    .balign 4
.L_tuning_gear_ratios_0604DA84:
    .4byte tuning_gear_ratios
.L_divide_fixed_0604DA88:
    .4byte divide_fixed
.L_pool_0604DA8C:
    .4byte DAT_0604DAB8
.L_0604DA90:
    cmp/ge r4, r9
    bt .L_0604DA96
    mov r9, r4
.L_0604DA96:
    add r4, r3
    mov.l .L_pool_0604DAA8, r8
    mov.w .L_wpool_0604DAA6, r9
    cmp/gt r8, r3
    bt .L_0604DAAC
    mov r8, r3
    bra .L_0604DAB2
    nop
.L_wpool_0604DAA6:
    .2byte 0x2134
    .balign 4
.L_pool_0604DAA8:
    /* == Ultimate: gearbox == */
    .4byte 0x00000000  /* manual floor 500 -> 0 */
.L_0604DAAC:
    cmp/ge r3, r9
    bt .L_0604DAB2
    mov r9, r3
.L_0604DAB2:
    lds.l @r15+, pr
    rts
    mov.l r3, @(r0, r6)
    .balign 4
.L_wpool_0604DAB8:
DAT_0604DAB8:
    /* == Ultimate: gearbox == */
    .2byte 0xFFFF
    .2byte 0xFCE0
    .2byte 0x0000
    .2byte 0x0320
    .2byte 0xFFFF
    .2byte 0xFE70
    .2byte 0x0000
    .2byte 0x0190
    .2byte 0xFFFF
    .2byte 0xFF38
    .2byte 0x0000
    .2byte 0x00C8
    .2byte 0xFFFF
    .2byte 0xFF38
    .2byte 0x0000
    .2byte 0x00C8
