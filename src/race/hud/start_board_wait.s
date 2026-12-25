/* start_board_wait: CCE's 0602F072-0602F113
 * Counts the start board's 40 ticks, clears its cells and ends the task. */
    .global start_board_wait
start_board_wait:
    mov.l r14, @-r15
    sts.l pr, @-r15
    add #-0x4, r15
    mov.l .L_PAUSED_0602F0F4, r3
    mov.l r4, @r15
    mov.b @r3, r1
    tst r1, r1
    bf .L_0602F0B6
    mov.l @r15, r14
    add #0x10, r14
    mov.b @r14, r3
    add #-0x1, r3
    mov.b r3, @r14
    mov.b @r14, r2
    cmp/pl r2
    bt .L_0602F0B6
    mov #0x5, r6
    mov.w @(2, r14), r0
    mov r6, r5
    mov.l .L_pool_0602F10C, r3
    mov r0, r4
    mov.l .L_clear_tiles_0602F0C8, r2
    /* == Ultimate: start_signal == */
    nop
    nop
    nop
    nop
    jsr @r2
    add r3, r4
    mov.l @r15, r4
    mov.l .L_pool_0602F100, r3
    add #0x4, r15
    lds.l @r15+, pr
    jmp @r3
    mov.l @r15+, r14
.L_0602F0B6:
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_wpool_0602F0BE:
    /* == Ultimate: start_signal == */
.L_wpool_start_signal_board_1p:
    .2byte 0x03EA  /* 1P: row 8, cell 8 (0x25E6A410 - 0x25E6A026) */
    .balign 4
.L_TWO_PLAYER_0602F0C0:
    .4byte TWO_PLAYER
.L_pool_0602F0C4:
    .4byte BOARD_SCREEN
.L_clear_tiles_0602F0C8:
    .4byte clear_tiles
.L_pool_0602F0CC:
    .4byte BOARD_SCREEN + 5*2
.L_pool_0602F0D0:
    .4byte HUD_SCREEN + 11*0x80 + 13*2
.L_pool_0602F0D4:
    .4byte HUD_SCREEN + 8*0x80 + 13*2
.L_pool_0602F0D8:
    .4byte HUD_SCREEN + 22*0x80 + 13*2
.L_pool_0602F0DC:
    .4byte DAT_0604D174
.L_pool_0602F0E0:
    .4byte HUD_SCREEN + 10*0x80 + 18*2
.L_put_tiles_0602F0E4:
    .4byte put_tiles
.L_pool_0602F0E8:
    .4byte HUD_SCREEN + 8*0x80 + 18*2
.L_pool_0602F0EC:
    .4byte HUD_SCREEN + 22*0x80 + 18*2
.L_start_sign_task_0602F0F0:
    .4byte start_sign_task
.L_PAUSED_0602F0F4:
    .4byte PAUSED
.L_pool_0602F0F8:
    .4byte HUD_SCREEN + 14*2
.L_pool_0602F0FC:
    .4byte SIGN_GO_SIGN
.L_pool_0602F100:
    .4byte main_task_remove
.L_pool_0602F104:
    .4byte DAT_0604D180
.L_pool_0602F108:
    /* == Ultimate: start_signal == */
    .4byte HUD_SCREEN + 8*0x80 + 8*2  /* 1P board: NBG2 map row 8, cell 8 */
.L_pool_0602F10C:
    .4byte HUD_SCREEN + 19*2
.L_start_board_wait_0602F110:
    .4byte start_board_wait
