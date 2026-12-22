/* start_board_task_b: CCE's 0602F054-0602F071
 * Task that shows the countdown board at the start; the other starter. The name is a guess. */
    .global start_board_task_b
start_board_task_b:
    mov.l .L_PAUSED_0602F0F4, r3
    mov.b @r3, r0
    tst r0, r0
    bf .L_0602F06E
    mov.l .L_start_board_wait_0602F110, r3
    /* == Ultimate: start_signal == */
    mov #16, r0
    mov #40, r2
    mov.b r2, @(r0, r4)  /* +16: the count, as before */
    mov #10, r0  /* row 20 (20 x 128) */
    shll8 r0
    mov.w r0, @(18, r4)
    bra start_board_wait  /* on to the task's code */
    mov.l r3, @(12, r4)
.L_0602F06E:
    rts
    nop
