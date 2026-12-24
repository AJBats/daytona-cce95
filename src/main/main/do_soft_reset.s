/* do_soft_reset: CCE's 06005478-060054D3
 * Answers a soft reset: stops the files and sets everything up again, or leaves the game
 * (leave_game) where reset_leaves_game is set. Returns 2, or 0 where soft resets are off. */
    .global do_soft_reset
do_soft_reset:
    sts.l pr, @-r15
    mov.l .L_soft_reset_on_060054B8, r1
    mov.b @r1, r0
    tst r0, r0
    bt .L_060054AA
    mov.l .L_clear_file_queue_060054BC, r3
    jsr @r3
    nop
    mov.l .L_reset_leaves_game_060054C0, r1
    mov.b @r1, r0
    tst r0, r0
    bt .L_06005496
    mov.l .L_leave_game_060054C4, r3
    jsr @r3
    mov #0x1, r4
.L_06005496:
    bsr init_after_reset
    nop
    mov.l .L_clear_vdp1_screen_060054C8, r3
    jsr @r3
    nop
    mov.l .L_program_flags_to_attract_060054CC, r2
    jsr @r2
    nop
    bra .L_060054AC
    mov #0x2, r4
.L_060054AA:
    mov #0x0, r4
.L_060054AC:
    mov.l .L_soft_reset_asked_060054D0, r3
    mov #0x0, r2
    mov.b r2, @r3
    lds.l @r15+, pr
    rts
    mov r4, r0
    .balign 4
.L_soft_reset_on_060054B8:
    .4byte soft_reset_on
.L_clear_file_queue_060054BC:
    .4byte clear_file_queue
.L_reset_leaves_game_060054C0:
    .4byte reset_leaves_game
.L_leave_game_060054C4:
    .4byte leave_game
.L_clear_vdp1_screen_060054C8:
    .4byte clear_vdp1_screen
.L_program_flags_to_attract_060054CC:
    .4byte program_flags_to_attract
.L_soft_reset_asked_060054D0:
    .4byte soft_reset_asked
