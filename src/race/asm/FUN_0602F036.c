/* FUN_0602F036  0x0602F036-0x0602F053  (generated naked asm shim) */
int FUN_0602F036(void) asm {
        mov r4, r5
        mov.l .L_pool_0602F0C0, r1
        mov #0x28, r3
        add #0x10, r5
        mov.b r3, @r5
        mov.b @r1, r2
        /* == Ultimate: start_signal == */
        mov.w .L_wpool_start_signal_board_1p, r0
        tst r2, r2  /* r2: the two-player flag */
        bt start_signal_board_set
        mov #3, r0  /* 2P player 1: row 6 (6 x 128) */
        shll8 r0
    start_signal_board_set:
        mov.w r0, @(2, r5)
        mov.l .L_pool_0602F110, r3
        bra FUN_0602F072
        mov.l r3, @(12, r4)
}
