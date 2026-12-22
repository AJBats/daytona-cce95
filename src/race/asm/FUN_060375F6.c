/* FUN_060375F6  0x060375F6-0x06037653  (generated naked asm shim) */
int FUN_060375F6(void) asm {
        add #32, r2
        bra grid_pedals_b_common
        add r2, r4
    grid_pedals_step:  /* r3 = raw field, r4 = target, r5 = pressed, r6 = phase word, */
        /* r8 = step up, r9 = its change on phase 0, r10 = step down */
        mov.w @r6, r7
        add #-1, r7
        cmp/pz r7
        bt grid_pedals_s_phase
        mov #2, r7
    grid_pedals_s_phase:
        mov.w r7, @r6  /* 2, 1, 0 */
        mov r3, r2
        add #-4, r2
        mov.l r5, @(r0, r2)  /* pressed flag, the field before raw */
        mov.l @(r0, r3), r11
        mov #56, r2
        cmp/ge r2, r11
        bt grid_pedals_s_rest
        mov r2, r11  /* below rest (CCE's car init leaves 0): rest, */
    grid_pedals_s_rest:  /* as DUSA's release floors it */
        cmp/gt r11, r4
        bt grid_pedals_s_up
        cmp/gt r4, r11
        bf grid_pedals_s_store
        sub r10, r11
        tst r7, r7
        bf grid_pedals_s_down
        add #-1, r11
    grid_pedals_s_down:
        cmp/gt r11, r4
        bf grid_pedals_s_store
        bra grid_pedals_s_store
        mov r4, r11
    grid_pedals_s_up:
        add r8, r11
        tst r7, r7
        bf grid_pedals_s_upped
        add r9, r11
    grid_pedals_s_upped:
        cmp/gt r4, r11
        bf grid_pedals_s_store
        mov r4, r11
    grid_pedals_s_store:
        rts
        mov.l r11, @(r0, r3)
    .L_wpool_grid_pedals_t_top:
        .2byte 0x00BC
    .L_wpool_grid_pedals_b_top:
        .2byte 0x00BA
    .L_wpool_grid_pedals_raw_throttle:
        .2byte 0x0088
    .L_wpool_grid_pedals_raw_brake:
        .2byte 0x0098
        nop  /* align */
    .L_pool_grid_pedals_phases:
        .4byte .L_wpool_grid_pedals_phase_words
    .L_wpool_grid_pedals_phase_words:
        .2byte 0x0000  /* throttle */
        .2byte 0x0000  /* brake */
}
