/* start_sign_start: CCE's 0602EF10-0602EF35
 * Starts start_sign_task on the first view, or the only one. */
    .global start_sign_start
start_sign_start:
    mov.l .L_TWO_PLAYER_0602F0C0, r2
    mov r4, r5
    add #0x10, r5
    mov #0x3, r3
    mov.b r3, @r5
    mov #0x0, r6
    mov r6, r0
    mov.b r0, @(1, r5)
    mov.b @r2, r3
    tst r3, r3
    bf .L_0602EF2A
    bra .L_0602EF2C
    mov #0x8, r0
.L_0602EF2A:
    mov #0x6, r0
.L_0602EF2C:
    mov.w r0, @(2, r5)
    mov.l r6, @r4
    mov.l .L_start_sign_task_0602F0F0, r3
    bra start_sign_task
    mov.l r3, @(12, r4)
