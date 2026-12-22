/* FUN_0603C796  0x0603C796-0x0603C96B  (generated naked asm shim) */
int FUN_0603C796(void) asm {
        /* == Ultimate: reflection == */
    reflection_reflect_tick:
        sts.l pr, @-r15
        mov.l r4, @-r15
        mov.l .L_pool_reflection_effects_at, r0
        jsr @r0  /* r4 = player as the caller set it */
        nop
        mov.l @r15+, r4  /* the player */
        mov.l .L_pool_reflection_mode_at, r0
        mov.b @r0, r0
        cmp/eq #2, r0
        bt reflection_tick_2p
        mov.l .L_pool_reflection_is_dusa_at, r0
        jsr @r0
        mov #0, r1  /* DUSA's car has DUSA's window; others keep theirs */
        bf reflection_tick_out
        bra reflection_reflect
        lds.l @r15+, pr
    reflection_tick_2p:
        mov.l .L_pool_reflection_reflect_2p_at, r0
        jmp @r0  /* r4 = player */
        lds.l @r15+, pr
    reflection_tick_out:
        lds.l @r15+, pr
        rts
        nop
        nop  /* align */
    .L_pool_reflection_effects_at:
        .4byte FUN_06037E28
    .L_pool_reflection_mode_at:
        .4byte 0x002FC233  /* 2 in two-player races */
    .L_pool_reflection_is_dusa_at:
        .4byte car_choice_is_dusa  /* patches/car_choice.s: T = player r1's car is DUSA's */
    .L_pool_reflection_reflect_2p_at:
        .4byte reflection_reflect_2p
    .L_pool_reflection_state:
        .4byte 0x00000000  /* V3 */
        .4byte 0x00000000  /* H3 */
        .4byte 0x00000000  /* previous heading */
    .L_wpool_0603C7E0:
        .2byte 0x0098
    .L_wpool_0603C7E2:
        .2byte 0x00C1
    .L_wpool_0603C7E4:
        .2byte 0x0084
    .L_wpool_0603C7E6:
        .2byte 0x0100
    .L_pool_0603C7E8:
        .4byte 0x06052994
    .L_pool_0603C7EC:
        .4byte 0x060529A8
    .L_pool_0603C7F0:
        .4byte 0x060529AC
    .L_pool_0603C7F4:
        .4byte 0x06006E58
    .L_pool_0603C7F8:
        .4byte 0x06006888
    .L_pool_0603C7FC:
        /* == Ultimate: camera == */
        /* In: r9 = player, r12 = car, r14 = camera (pivot = car position). */
        /* Sets pitch and roll; returns r0 = camera yaw (+0x142). */
        /* DUSA's pivot 1.0 ahead along the camera yaw is folded into the offset: */
        /* seen from the camera it puts the car at (0, -sin t, -cos t) from the */
        /* pivot, t the camera's downward pitch, whatever the yaw. The setup writes */
        /* views 2 and 3 with it at their view pitch (t varies with the car's pitch */
        /* by a few degrees: under 0.1 apart). So scripts, which keep the pivot on */
        /* the car, can end exactly at the chase framing. */
        /* Outside view switches the offset eases 1/8 per tick to the view's table */
        /* entry: no change after a script, which ends at the chase framing. */
        /* Two-player: CCE's code (pitch = car pitch / 2 + view pitch; the caller */
        /* already set roll to the car's). The window reflection runs from the car */
        /* effects call (patches/reflection.s), whatever the camera. */
    camera_chase:
        mov.l .L_pool_camera_chase_mode_at, r0
        mov.b @r0, r0
        cmp/eq #2, r0
        bf camera_chase_1p
        mov #0, r3
        mov.w @(12, r12), r0  /* car pitch */
        mov #50, r2
        cmp/gt r0, r3
        addc r3, r0
        shar r0
        add r14, r2
        mov.w @r2, r2  /* view pitch */
        add r2, r0
        mov.w r0, @(12, r14)
        mov.w .L_wpool_camera_cam_yaw, r0
        rts
        mov.w @(r0, r12), r0
    camera_chase_1p:
        mov.w .L_wpool_camera_cam_yaw, r0
        mov.w @(r0, r12), r0
        mov.l r0, @-r15
        sts.l pr, @-r15
        mov.l .L_pool_camera_blend_at, r1
        mov.l r1, @(4, r1)  /* for the blend: a script next finds y in the chase's form */
        mov #46, r0
        mov.b @(r0, r14), r0
        tst r0, r0
        bf camera_eased  /* switching views: the transition sets the offset */
        mov #44, r0
        mov.b @(r0, r14), r0
        extu.b r0, r0
        mov r0, r1
        shll r0
        add r1, r0
        shll2 r0  /* view x 12 */
        mov.l .L_pool_camera_views_at, r2
        add r0, r2
        mov r14, r5
        add #20, r5  /* camera offset (x, y, z) */
        mov #3, r6
    camera_ease:
        mov.l @r2+, r3
        mov.l @r5, r4
        sub r4, r3
        shar r3
        shar r3
        shar r3
        add r3, r4
        mov.l r4, @r5
        dt r6
        bf/s camera_ease
        add #4, r5
    camera_eased:
        mov.w @(12, r12), r0  /* car pitch */
        mov.l .L_pool_camera_pitch_gain, r1
        dmuls.l r0, r1
        sts mach, r1
        sts macl, r2
        xtrct r1, r2
        mov #44, r0
        mov.b @(r0, r14), r0
        cmp/eq #2, r0
        mov.w .L_wpool_camera_view2_pitch, r0  /* DUSA's view 2 */
        bt camera_pitch_base
        mov #50, r0
        mov.w @(r0, r14), r0  /* view pitch */
    camera_pitch_base:
        add r0, r2  /* target */
        mov #46, r0
        mov.b @(r0, r14), r0
        tst r0, r0
        bf camera_set_pitch  /* switching views: no smoothing */
        mov.w @(12, r14), r0
        sub r0, r2
        mov.l .L_pool_camera_pitch_step, r1
        dmuls.l r1, r2
        sts mach, r1
        sts macl, r2
        xtrct r1, r2
        add r0, r2
    camera_set_pitch:
        mov r2, r0
        mov.w r0, @(12, r14)
        mov.l .L_pool_camera_cos_at, r1
        mov.l @(4, r15), r4
        mov.l @(60, r12), r0  /* heading */
        jsr @r1
        sub r0, r4
        mov r0, r2
        mov.w @(16, r12), r0  /* car roll */
        dmuls.l r0, r2
        sts mach, r1
        sts macl, r3
        xtrct r1, r3  /* target */
        extu.b r9, r0
        add r0, r0
        mov.l .L_pool_camera_roll_at, r1
        mov.w @(r0, r1), r4  /* previous, per player */
        sub r4, r3
        mov.w .L_wpool_camera_roll_step, r5
        dmuls.l r5, r3
        sts mach, r5
        sts macl, r3
        xtrct r5, r3
        add r4, r3
        mov.w r3, @(r0, r1)
        mov r3, r0
        mov.w r0, @(16, r14)
        lds.l @r15+, pr
        rts
        mov.l @r15+, r0
    .L_wpool_camera_cam_yaw:
        .2byte 0x0142
    .L_wpool_camera_roll_step:
        .2byte 0x5EBB  /* 0.370 */
    .L_wpool_camera_view2_pitch:
        .2byte 0xF300  /* -18.3 deg */
        nop  /* align */
    .L_pool_camera_chase_mode_at:
        .4byte 0x002FC233
    .L_pool_camera_pitch_gain:
        .4byte 0x0000E100  /* 0x384 / 1024 = 0.879 */
    .L_pool_camera_pitch_step:
        .4byte 0x000026D8  /* 1 - 0.78125^(2/3) = 0.152 */
    .L_pool_camera_views_at:
        .4byte DAT_0604F0A0  /* view offsets, 12 bytes per view */
    .L_pool_camera_cos_at:
        .4byte FUN_06047D3C
    .L_pool_camera_roll_at:
        .4byte .L_wpool_camera_roll
    .L_pool_camera_blend_at:
        .4byte .L_pool_camera_blend
    .L_wpool_camera_roll:
        .2byte 0x0000
        .2byte 0x0000
        /* == Ultimate: attract == */
    attract_attract_fade:
        mov.l .L_pool_attract_attract_at, r3
        mov.b @r3, r0
        tst r0, r0
        bt attract_to_fade
        mov.b @(8, r3), r0  /* the music track asked for (06013364) */
        cmp/eq #32, r0
        bf attract_to_fade  /* the trademark notice, before the song is asked for */
        mov.l .L_pool_attract_state_at, r1
        mov.b @r1, r0
        cmp/eq #1, r0
        bf attract_to_fade
        mov.l .L_pool_attract_offsets_at, r2
        mov.w @r2, r3  /* current */
        mov.w @(12, r2), r0  /* target */
        cmp/ge r0, r3
        bt attract_to_fade  /* not fading in (a fade out, or none) */
        mov.l .L_pool_attract_cd_at, r3
        mov.w @r3, r0  /* CR1: status in the high byte */
        shlr8 r0
        and #15, r0
        cmp/eq #3, r0
        bf attract_wait
        mov.w @(8, r3), r0  /* CR3 */
        tst #255, r0
        bf attract_show
    attract_wait:
        mova .L_pool_attract_count, r0
        mov.b @r0, r3
        add #1, r3
        mov #120, r2
        cmp/hs r2, r3
        bt attract_show
        rts
        mov.b r3, @r0
    attract_show:
        mov.l .L_pool_attract_tvstat_at, r2
    attract_vblank:
        mov.w @r2, r0
        tst #8, r0  /* VBLANK */
        bt attract_vblank
        mov #2, r0
        bra attract_to_fade
        mov.b r0, @r1  /* state 2: the engine sets the offsets to their */
        /* targets at once, writes VDP2, and goes idle */
    attract_to_fade:
        mova .L_pool_attract_count, r0
        mov #0, r1
        mov.b r1, @r0  /* the next attract waits afresh */
        mov.l .L_pool_attract_fade_at, r0
        jmp @r0
        nop
    .L_pool_attract_attract_at:
        .4byte 0x0601335C  /* the attract's demo, 1-5; +8 the music track */
    .L_pool_attract_state_at:
        .4byte 0x06051F55
    .L_pool_attract_offsets_at:
        .4byte 0x06051F58
    .L_pool_attract_cd_at:
        .4byte 0x25890018
    .L_pool_attract_tvstat_at:
        .4byte 0x25F80004
    .L_pool_attract_fade_at:
        .4byte FUN_0602F8E8
}
