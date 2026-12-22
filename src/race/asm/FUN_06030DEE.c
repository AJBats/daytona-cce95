/* FUN_06030DEE  0x06030DEE-0x06030E31  (generated naked asm shim) */
int FUN_06030DEE(void) asm {
        /* == Ultimate: start_signal == */
    start_signal_lights_start:
        add r2, r4  /* the player's lights */
        mov.l .L_pool_start_signal_start_at, r3
        mov.l @r3+, r1
        mov.l r1, @(4, r4)  /* x */
        mov.l @r3+, r1
        mov.l .L_pool_start_signal_two_p_at, r2
        mov.b @r2, r2
        tst r2, r2
        bf start_signal_lights_y
        mov #3, r2  /* 1P: 1.5 higher */
        shll16 r2
        shar r2
        add r2, r1
    start_signal_lights_y:
        mov.l r1, @(8, r4)  /* y */
        mov.l @r3, r1
        mov.l r1, @(12, r4)  /* z */
        mov #64, r1
        shll8 r1
        mov.l r1, @(52, r4)  /* +52: 0, +54: 0x4000, as before */
        mov #-31, r2
        extu.b r2, r2
        mov.w r2, @r4  /* the count: 225 */
        rts
        lds.l @r15+, macl
        nop  /* align */
    .L_pool_start_signal_start_at:
        .4byte DAT_060515F4  /* CCE's start, (0, 4, 17) */
    .L_pool_start_signal_two_p_at:
        .4byte 0x0605492A  /* two-player flag */
        nop
    .L_06030E2A:
        add #0x4, r15
        lds.l @r15+, pr
        rts
        nop
}
