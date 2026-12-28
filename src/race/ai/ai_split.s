/* ai_split: ours, not in CCE
 * Before the race's tick: waits for the slave to finish the last one's cars, and says whether the race can take an extra
 * step on a 50 Hz Saturn (src/main/main/pal_step.s). Not over the link cable, and not in the '95 demo or its title, which
 * go by the clock (src/attract.c). */

    .balign 4
    /* == Ultimate: ai_split == */
ai_split_tick_start:
    sts.l pr, @-r15
    mov.l .L_pool_ai_split_wait_at, r0
    jsr @r0
    nop
    lds.l @r15+, pr
    mov #3, r1
    mov.l .L_ai_split_mode_at, r0
    mov.b @r0, r0
    cmp/ge r1, r0
    bt ai_split_no_extra_step
    mov.l .L_ai_split_is_attract_at, r0
    mov.b @r0, r0
    tst r0, r0
    bt ai_split_extra_step
    mov.l .L_ai_split_hold_at, r0
    mov.l @r0, r0
    tst r0, r0
    bf ai_split_no_extra_step
ai_split_extra_step:
    mov.l .L_ai_split_allowed_at, r1
    mov #1, r0
    mov.b r0, @r1
    sts.l pr, @-r15
    mov.l .L_ai_split_tween_note_at, r0
    jsr @r0
    nop
    lds.l @r15+, pr
ai_split_no_extra_step:
    mov.l .L_pool_ai_split_frc_at, r0
    jmp @r0
    nop
    .balign 4
.L_pool_ai_split_wait_at:
    .4byte main_wait_slave
.L_pool_ai_split_frc_at:
    .4byte main_timer_start
.L_ai_split_tween_note_at:
    .4byte tween_note
.L_ai_split_mode_at:
    .4byte SHARED_MODE
.L_ai_split_is_attract_at:
    .4byte IS_ATTRACT
.L_ai_split_hold_at:
    .4byte .L_pool_attract_ai_hold + 0x20000000
.L_ai_split_allowed_at:
    .4byte main_extra_step_allowed
    .balign 4
