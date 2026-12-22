/* FUN_06035EE8  0x06035EE8-0x06035F47  (generated naked asm shim) */
int FUN_06035EE8(void) asm {
        /* == Ultimate: camera == */
        /* camera yaw (car +0x134): same target, smoothing converted to 30 Hz. */
        /* The function jumps to its replacement in the cave; r0 = car. */
        mov.l .L_pool_camera_yaw_at, r1
        jmp @r1
        nop
        nop
    .L_pool_camera_yaw_at:
        .4byte camera_yaw
        /* == Ultimate: car_contact == */
    car_contact_decay:  /* r0 = car, kept; uses r1-r4, r7, r11 */
        mov.w .L_wpool_car_contact_timer, r1
        mov.w @(r0, r1), r2
        mov #2, r3
        cmp/gt r3, r2
        bf car_contact_decay_done
        mov.w .L_wpool_car_contact_yaw, r1
        mov.l @(r0, r1), r3
        mov.w .L_wpool_car_contact_slip, r4
        mov.l @(r0, r4), r7
        mov.l .L_pool_car_contact_share, r2
        dmuls.l r7, r2
        sts mach, r2
        sts macl, r11
        xtrct r2, r11  /* r11 = slip x share */
        sub r11, r7
        sub r11, r3
        mov.l r3, @(r0, r1)
        mov.l r7, @(r0, r4)
        mov #0, r11
        mov.w .L_wpool_car_contact_lateral, r1
        mov.l r11, @(r0, r1)  /* lateral forces +0xE8 and +0xEC */
        add #4, r1
        mov.l r11, @(r0, r1)
    car_contact_decay_done:
        rts
        nop
    .L_wpool_car_contact_timer:
        .2byte 0x0190
    .L_wpool_car_contact_yaw:
        .2byte 0x0064
    .L_wpool_car_contact_slip:
        .2byte 0x0068
    .L_wpool_car_contact_lateral:
        .2byte 0x00E8
        nop  /* align */
    .L_pool_car_contact_share:
        .4byte 0x00002CAD  /* 1 - 0.75^(2/3), 16.16 */
        /* == Ultimate: car_traits == */
    car_traits_lag:  /* r10 = target - rate */
        mov.l .L_pool_car_traits_lag_share, r3
        dmuls.l r3, r10
        sts mach, r3
        sts macl, r10
        xtrct r3, r10
        bra DAT_06036180  /* rate += r10, clamped, as before */
        nop
        nop  /* align */
    .L_pool_car_traits_lag_share:
        .4byte 0x00002CAD  /* 1 - (3/4)^(2/3), 16.16 */
}
