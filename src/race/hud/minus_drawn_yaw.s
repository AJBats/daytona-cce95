/* minus_drawn_yaw: CCE's 06044834-06044847
 * r0 = minus the way a car points as drawn: its yaw and the turns of a spin-out and a flip. */
    .global minus_drawn_yaw
minus_drawn_yaw:
    mov.w @(14, r4), r0
    mov r0, r1
    mov #0x1A, r0
    mov.w @(r0, r4), r0
    add r0, r1
    mov #0x1E, r0
    mov.w @(r0, r4), r0
    add r0, r1
    rts
    neg r1, r0
