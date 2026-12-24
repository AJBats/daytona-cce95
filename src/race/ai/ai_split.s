/* ai_split: ours, not in CCE
 * Before the race's tick: waits for the slave to finish the last one's cars. */

    .balign 4
    /* == Ultimate: ai_split == */
ai_split_tick_start:
    sts.l pr, @-r15
    mov.l .L_pool_ai_split_wait_at, r0
    jsr @r0
    nop
    lds.l @r15+, pr
    mov.l .L_pool_ai_split_frc_at, r0
    jmp @r0
    nop
    .balign 4
.L_pool_ai_split_wait_at:
    .4byte main_wait_slave
.L_pool_ai_split_frc_at:
    .4byte main_timer_start
    .balign 4
