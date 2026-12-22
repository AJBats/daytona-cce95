/* window_reflection: ours, not in CCE
 * The reflection in the player car's windows: a strip that scrolls with speed and heading. */

    .balign 4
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
    .balign 4
.L_pool_reflection_effects_at:
    .4byte player_car_tick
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
    /* == Ultimate: reflection == */
reflection_reflect:
    mov.l .L_pool_reflection_p1_at, r7
    mov.l .L_pool_reflection_state_at, r5
    mov.l @(CAR_KMH, r7), r1  /* km/h */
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
    mov.l @(CAR_HEADING, r7), r1  /* heading */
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
    .balign 4
.L_pool_reflection_p1_at:
    .4byte CARS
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
    /* == Ultimate: reflection == */
    /* Two-player: the routine is in the race block (src/race_block.s, */
    /* tools/race_block.py: at 06018700, its entry right after the magic word), */
    /* so this cave holds patches/camera.s's replay selectors and the BGM tables. */
    /* From reflect_tick in two-player races: r4 = player. The block's loader */
    /* copies it in at every race start, not in the attract; without its magic */
    /* word, no reflection this tick. In the unreferenced function at 0603C994, */
    /* after patches/livery.s. */
reflection_reflect_2p:
    mov.l .L_pool_reflection_block_2p_at, r1
    mov.w @r1+, r2  /* the magic word; r1 the reflection's entry after it */
    mov.w .L_wpool_reflection_magic_2p, r3
    cmp/eq r3, r2
    bf reflection_no_block_2p
    jmp @r1
    nop
reflection_no_block_2p:
    rts
    nop
.L_wpool_reflection_magic_2p:
    .2byte 0x5232
    .balign 4
.L_pool_reflection_block_2p_at:
    .4byte 0x06018700
    /* == Ultimate: reflection == */
    /* The window copied by the slave (the attract before the first race): the */
    /* master leaves the source, the window and the count in the job's words */
    /* (06005104-0600510C, which the slave's job loop purges before it reads) and */
    /* starts slave_copy (06007500 returns to reflect_tick's caller). The slave */
    /* purges its cache first, as its car job does: it may hold whatever was */
    /* there before PLCAR09.MDL was loaded. */
reflection_win_copy:
    mov.l .L_pool_reflection_job_args_at, r1
    mov.l r3, @(4, r1)
    mov.l r4, @(8, r1)
    mov.l r6, @(12, r1)
    mov.l .L_pool_reflection_slave_copy_at, r4
    mov.l .L_pool_reflection_job_start2_at, r0
    jmp @r0
    nop
reflection_slave_copy:
    mov.l .L_pool_reflection_job_args_at, r1
    mov.l @(4, r1), r3
    mov.l @(8, r1), r4
    mov.l @(12, r1), r6
    mov.l .L_pool_reflection_ccr_at2, r1
    mov #17, r0
    mov.b r0, @r1  /* cache on, purged */
reflection_slave_copy_byte:
    mov.b @r3+, r1
    mov.b r1, @r4
    dt r6
    bf/s reflection_slave_copy_byte
    add #1, r4
    rts
    nop
    .balign 4
.L_pool_reflection_job_args_at:
    .4byte 0x06005100
.L_pool_reflection_slave_copy_at:
    .4byte reflection_slave_copy
.L_pool_reflection_job_start2_at:
    .4byte 0x06007500
.L_pool_reflection_ccr_at2:
    .4byte 0xFFFFFE92
    .balign 4
