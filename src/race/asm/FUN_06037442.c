/* FUN_06037442  0x06037442-0x06037483  (generated naked asm shim) */
int FUN_06037442(void) asm {
        /* == Ultimate: trigger_pedals == */
    trigger_pedals_trigger_brake:
        mov.l @(16, r13), r2
        mov.b @r2, r2
        extu.b r2, r2  /* the trigger */
        mov #56, r6  /* target: rest */
        mov #8, r3
        cmp/hi r3, r2
        bf/s trigger_pedals_b_go  /* within the dead zone */
        movt r5  /* pressed: past it */
        add #-8, r2  /* the travel past it */
        mov #-16, r3
        extu.b r3, r3  /* 240 */
        cmp/hs r3, r2
        bt trigger_pedals_b_full
        shll r2
        mov.w .L_wpool_trigger_pedals_k5, r3
        mulu.w r3, r2
        sts macl, r2
        shlr16 r2  /* travel x 2 / 5 = travel x 96 / 240 */
        bra trigger_pedals_b_go
        add r2, r6
    trigger_pedals_b_full:  /* the button itself: a target it never reaches */
        mov #127, r6
        shll r6  /* 254 */
    trigger_pedals_b_go:
        bra trigger_pedals_brake_approach
        nop
    .L_wpool_trigger_pedals_k5:
        .2byte 0x3334  /* 65536 / 5, rounded up: exact for travel x 2 up to 478 */
        mov.l r5, @(r0, r4)
        mov.l .L_pool_060374C0, r3
        add r3, r2
        mov.w .L_wpool_060374BA, r4
        mov.l r2, @(r0, r4)
        rts
        nop
        nop
}
