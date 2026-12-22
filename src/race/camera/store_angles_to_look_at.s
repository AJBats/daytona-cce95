/* store_angles_to_look_at: CCE's 060480C4-060480D5
 * Stores angles_to_look_at's pitch and yaw at r6. */
    .global store_angles_to_look_at
store_angles_to_look_at:
    sts.l pr, @-r15
    bsr angles_to_look_at
    mov.l r6, @-r15
    mov.l @r15+, r6
    mov.w r0, @r6
    mov r1, r0
    lds.l @r15+, pr
    rts
    mov.w r0, @(2, r6)
