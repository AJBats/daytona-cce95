/* input_analog_pad: CCE's 06036DA6-06036E6B
 * The 3D pad's (and other analog pads') input for a tick: gears, pedals by button or trigger,
 * steering by d-pad or stick. */
    .global input_analog_pad
input_analog_pad:
    sts.l pr, @-r15
    mov.l .L_gear_buttons_06036DE4, r12
    jsr @r12
    nop
    mov.l .L_KEYS_PAD_PTR_2_06036DE8, r3
    add r13, r3
    mov.l @r3, r1
    mov.w @r1, r1
    extu.w r1, r1
    mov.l r0, @-r15
    mov.w .L_CAR_KEYS_06036DD8, r2
    add r14, r2
    mov.l @r2, r0
    mov.w .L_KEYS_GAS_06036DDA, r2
    mov.w @(r0, r2), r3
    mov.l @r15+, r0
    mov.w .L_wpool_06036DDC, r2
    and r2, r3
    tst r3, r3
    bf .L_06036DFC
    mov.l .L_steer_hold_steer_hold_06036DEC, r12
    jsr @r12
    nop
    bra .L_06036E02
    nop
.L_CAR_KEYS_06036DD8:
    .2byte CAR_KEYS
.L_KEYS_GAS_06036DDA:
    .2byte KEYS_GAS
.L_wpool_06036DDC:
    .2byte 0x0088
.L_wpool_06036DDE:
    .2byte 0x0000
    .balign 4
.L_input_analog_pad_06036DE0:
    .4byte input_analog_pad
.L_gear_buttons_06036DE4:
    .4byte gear_buttons
.L_KEYS_PAD_PTR_2_06036DE8:
    .4byte KEYS_PAD_PTR_2
.L_steer_hold_steer_hold_06036DEC:
    /* == Ultimate: steer_hold == */
    .4byte steer_hold_steer_hold
.L_brake_button_06036DF0:
    .4byte brake_button
.L_steer_dpad_06036DF4:
    .4byte steer_dpad
.L_steering_choice_steer_dispatch_06036DF8:
    /* == Ultimate: steering_choice == */
    .4byte steering_choice_steer_dispatch  /* the wheel's input step's steering, was 06037200 */
.L_06036DFC:
    mov.l .L_gas_trigger_06036E28, r12
    jsr @r12
    nop
.L_06036E02:
    mov.l r0, @-r15
    mov.w .L_CAR_KEYS_06036E22, r2
    add r14, r2
    mov.l @r2, r0
    mov.w .L_KEYS_BRAKE_06036E24, r2
    mov.w @(r0, r2), r3
    mov.l @r15+, r0
    mov.w .L_wpool_06036E26, r2
    and r2, r3
xref_06036E14:
    tst r3, r3
    bf .L_06036E30
    mov.l .L_brake_button_06036E2C, r12
    jsr @r12
    nop
    bra .L_06036E36
    nop
.L_CAR_KEYS_06036E22:
    .2byte CAR_KEYS
.L_KEYS_BRAKE_06036E24:
    .2byte KEYS_BRAKE
.L_wpool_06036E26:
    .2byte 0x0088
    .balign 4
.L_gas_trigger_06036E28:
    .4byte gas_trigger
.L_brake_button_06036E2C:
    .4byte brake_button
.L_06036E30:
    mov.l .L_brake_trigger_06036E58, r12
    jsr @r12
    nop
.L_06036E36:
    mov.l r0, @-r15
    mov.w .L_CAR_KEYS_06036E52, r2
    add r14, r2
    mov.l @r2, r0
    mov.w .L_KEYS_RIGHT_06036E54, r2
    mov.w @(r0, r2), r3
    mov.l @r15+, r0
    tst r3, r3
    bt .L_06036E60
    mov.l .L_steer_dpad_06036E5C, r12
    jsr @r12
    nop
    bra .L_06036E66
    nop
.L_CAR_KEYS_06036E52:
    .2byte CAR_KEYS
.L_KEYS_RIGHT_06036E54:
    .2byte KEYS_RIGHT
.L_wpool_06036E56:
    .2byte 0x0000
    .balign 4
.L_brake_trigger_06036E58:
    .4byte brake_trigger
.L_steer_dpad_06036E5C:
    .4byte steer_dpad
.L_06036E60:
    mov.l .L_steering_choice_steer_dispatch_06036EEC, r12
    jsr @r12
    nop
.L_06036E66:
    lds.l @r15+, pr
    rts
    nop
