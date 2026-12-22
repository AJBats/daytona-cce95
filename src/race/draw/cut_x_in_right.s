/* cut_x_in_right: CCE's 06047250-06047261
 * cut_left_right, for an edge that comes in from the right. */
    .global cut_x_in_right
cut_x_in_right:
    sts.l pr, @-r15
    bsr cut_x_add_point
    mov r8, r3
    mov.b @(154, gbr), r0
    add #0x1, r0
    mov.b r0, @(154, gbr)
    lds.l @r15+, pr
    rts
    nop
