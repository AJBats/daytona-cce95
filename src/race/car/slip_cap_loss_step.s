/* slip_cap_loss_step: CCE's 0604DAD8-0604DB0F
 * Counts down CAR_SLIP_CAP_TICKS and looks up CAR_SLIP_CAP_LOSS for the ticks left. */
    .global slip_cap_loss_step
slip_cap_loss_step:
    mov r14, r0
    mov #0x0, r5
    mov.w .L_CAR_SLIP_CAP_TICKS_0604DB40, r1
    mov.w @(r0, r1), r3
    tst r3, r3
    bt .L_0604DB00
    mov #0x1, r6
    sub r6, r3
    mov.w r3, @(r0, r1)
    cmp/eq r5, r3
    bt .L_0604DAFE
    cmp/eq r6, r3
    bt .L_0604DAFC
    mov #0x2, r7
    cmp/eq r7, r3
    bt .L_0604DAFA
    add #0x1, r5
.L_0604DAFA:
    add #0x1, r5
.L_0604DAFC:
    add #0x1, r5
.L_0604DAFE:
    add #0x1, r5
.L_0604DB00:
    mov.l .L_tuning_slip_cap_losses_0604DB48, r6
    shll2 r5
    add r5, r6
    mov.l @r6, r3
    mov.w .L_CAR_SLIP_CAP_LOSS_0604DB42, r1
    rts
    mov.l r3, @(r0, r1)
.L_wpool_0604DB0E:
    .2byte 0xFFFF
