/* input_wheel: CCE's 06036D7C-06036DA5
 * input_step for the wheel. */
    .global input_wheel
input_wheel:
    sts.l pr, @-r15
    mov.l .L_gear_buttons_06036DE4, r12
    jsr @r12
    nop
    mov.l .L_KEYS_HELD_PTR_06036DE8, r3
    add r13, r3
    mov.l @r3, r1
    mov.w @r1, r1
    extu.w r1, r1
    mov.l .L_steer_hold_steer_hold_06036DEC, r12
    jsr @r12
    nop
    mov.l .L_brake_button_06036DF0, r12
    jsr @r12
    nop
    mov.l .L_steering_choice_steer_dispatch_06036DF8, r12
    jsr @r12
    nop
    lds.l @r15+, pr
    rts
    nop
