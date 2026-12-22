/* start_board_task_a: CCE's 0602F036-0602F053
 * Task that shows the countdown board at the start, counting 40 ticks before it clears it; one of
 * two starters. The name is a guess. */
    .global start_board_task_a
start_board_task_a:
    mov r4, r5
    mov.l .L_TWO_PLAYER_0602F0C0, r1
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
    mov.l .L_start_board_wait_0602F110, r3
    bra start_board_wait
    mov.l r3, @(12, r4)
