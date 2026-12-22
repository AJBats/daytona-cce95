/* FUN_0603C46C  0x0603C46C-0x0603C5CB  (generated naked asm shim) */
int FUN_0603C46C(void) asm {
        shll2 r4
        mov r12, r5
        shll2 r5
        shll2 r5
        mov.l .L_pool_road_direction_find, r1
        mov.w .L_wpool_road_direction_grid, r0
        jsr @r1  /* r0 -1 and r6 = the polygon if one holds the point */
        mov.l @(r0, r14), r7  /* the car's grid */
        tst r0, r0
        bt road_direction_done
        mov.w @(2, r6), r0  /* flags, low word */
        tst #2, r0
        bt road_direction_done
        mov #-4, r1
        and r1, r0
        exts.w r0, r1
        mov.w .L_wpool_road_direction_dir, r0
        mov.l r1, @(r0, r14)
    road_direction_done:
        mov.l @r15+, r7
        mov.l @r15+, r6
        mov.l @r15+, r5
        mov.l @r15+, r4
        mov.l @r15+, r2
        lds.l @r15+, pr
    road_direction_skip:
        rts
        nop
        /* == Ultimate: rotation_clamp == */
    rotation_clamp_clamp:  /* r6 = rear rotation term, r5 = slip angle */
        mov #3, r4
        muls.w r4, r6
        neg r5, r5
        sts macl, r6  /* r6 = 3 x rotation */
        mov.w .L_wpool_rotation_clamp_third, r1
        cmp/pz r5
        bf rotation_clamp_negative
        muls.w r1, r5  /* r5 = -slip x 2/3 as r5 - floor(r5 / 3): */
        sts macl, r1  /* rounded away from 0, so a slip of one unit */
        shlr16 r1  /* still straightens */
        sub r1, r5
        cmp/gt r5, r6
        bf rotation_clamp_done
        rts
        mov r5, r6
    rotation_clamp_negative:
        neg r5, r5
        muls.w r1, r5
        sts macl, r1
        shlr16 r1
        sub r1, r5
        neg r5, r5
        neg r6, r6
        cmp/gt r6, r5
        bf rotation_clamp_done
        mov r5, r6
    rotation_clamp_done:
        rts
        nop
    .L_wpool_rotation_clamp_third:
        .2byte 0x5556  /* 65536 / 3 rounded up: exact floor(x / 3) for x < 32768 */
        /* == Ultimate: reflection == */
    reflection_reflect:
        mov.l .L_pool_reflection_p1_at, r7
        mov.l .L_pool_reflection_state_at, r5
        mov.l @(52, r7), r1  /* km/h */
        shar r1
        shar r1
        shar r1
        shar r1
        shar r1
        add #1, r1
        add r1, r1
        mov.l @r5, r2
        add r1, r2
        mov.w .L_wpool_reflection_v_wrap, r6
        cmp/hi r6, r2
        bf reflection_v_ok
        sub r6, r2
    reflection_v_ok:
        mov.l r2, @r5  /* V3 */
        mov.l @(60, r7), r1  /* heading */
        mov.l @(8, r5), r3
        mov.l r1, @(8, r5)
        sub r1, r3
        exts.w r3, r3  /* previous - heading */
        mov.l @(4, r5), r4
        cmp/pl r3
        bf reflection_h_not_up
        bra reflection_h_wrap
        add #4, r4
    reflection_h_not_up:
        cmp/pz r3
        bt reflection_h_wrap
        add #-4, r4
    reflection_h_wrap:
        add r6, r6  /* 480 */
        cmp/hi r6, r4
        bf reflection_h_ok
        mov #0, r4
    reflection_h_ok:
        mov.l r4, @(4, r5)  /* H3 */
        mov.w .L_wpool_reflection_twelfth, r1
        muls.w r1, r2
        sts macl, r2
        add r1, r1  /* a sixth: floor(x / 6) for these x as well */
        muls.w r1, r4
        shlr16 r2  /* V3 / 12 */
        sts macl, r4
        shlr16 r4  /* H3 / 6 */
        mov r2, r1
        shll2 r2
        add r1, r2
        shll2 r2
        shll2 r2  /* x 80 */
        add r4, r2  /* strip offset */
        mov.w .L_wpool_reflection_size, r6
        cmp/hs r6, r2
        bf reflection_in_strip
        sub r6, r2
    reflection_in_strip:
        mov.l .L_pool_reflection_model_at, r1
        mov.l @r1, r1
        tst r1, r1
        bt reflection_out
        mov.w .L_wpool_reflection_strip_off, r3
        add r1, r3
        add r2, r3  /* source */
        mov.w .L_wpool_reflection_srca_off, r0
        mov.w @(r0, r1), r4
        extu.w r4, r4
        shll2 r4
        shll r4
        mov.l .L_pool_reflection_vram, r1
        add r1, r4  /* window texture */
        mov.l .L_pool_reflection_block_at, r1
        mov.b @r1, r0
        cmp/eq #0x52, r0
        bf reflection_copy  /* no race block: copied now */
        mov.l r3, @(16, r1)  /* slot 0: the source, */
        mov.l r4, @(20, r1)  /* the window, */
        rts
        mov.l r6, @(24, r1)  /* 1600 bytes (last: the slot is whole once it counts) */
    reflection_copy:
        mov.l .L_pool_reflection_win_copy_at, r0
        jmp @r0  /* r3 source, r4 window, r6 bytes */
        nop
    reflection_out:
        rts
        nop
    .L_wpool_reflection_v_wrap:
        .2byte 0x00F0
    .L_wpool_reflection_twelfth:
        .2byte 0x1556  /* 65536 / 12 rounded up: floor(x / 12) for these x */
    .L_wpool_reflection_strip_off:
        .2byte 0x156C
    .L_wpool_reflection_srca_off:
        .2byte 0x018C  /* texture table +8 + 48 x 8, entry +4 */
    .L_wpool_reflection_size:
        .2byte 0x0640  /* 80 x 40, 4bpp */
        nop  /* align */
    .L_pool_reflection_p1_at:
        .4byte 0x0605224C
    .L_pool_reflection_state_at:
        .4byte .L_pool_reflection_state
    .L_pool_reflection_model_at:
        .4byte 0x0605666C  /* PLCAR09.MDL as loaded */
    .L_pool_reflection_vram:
        .4byte 0x25C00000  /* VDP1 VRAM */
    .L_pool_reflection_block_at:
        .4byte 0x06018700  /* src/race_block.s */
    .L_pool_reflection_win_copy_at:
        .4byte reflection_win_copy
        /* == Ultimate: road_direction == */
    .L_wpool_road_direction_line:
        .2byte 0x0194
    .L_wpool_road_direction_dir:
        .2byte 0x0048
    .L_wpool_road_direction_corner:
        .2byte 0x2CC0  /* atan(0.92 / 1.8) right of straight ahead (0x4000) */
    .L_wpool_road_direction_grid:
        .2byte 0x012C
    .L_pool_road_direction_reach:
        .4byte 0x0002057D  /* 2.0214 = |(0.92, 1.8)| */
    .L_pool_road_direction_sin:
        .4byte FUN_06047D20
    .L_pool_road_direction_cos:
        .4byte FUN_06047D3C
    .L_pool_road_direction_mul:
        .4byte FUN_06048180
    .L_pool_road_direction_find:
        .4byte FUN_060368D4  /* r4, r5 = x, z << 4, r7 = grid */
        /* == Ultimate: steer_hold == */
    .L_pool_steer_hold_slots:
        .4byte 0x00000000
        .4byte 0x00000000
        .4byte 0x00000000
        .4byte 0x00000000
    .L_pool_0603C5C8:
        .4byte 0x060070BE
}
