/* unused_wrap_radians: CCE's 0603FF48-0603FF63
 * Brings r4, 16.16 radians, into half a turn either way. Nothing calls it. */
    .global unused_wrap_radians
unused_wrap_radians:
    mov.l .L_pool_06040238, r1
    cmp/pz r4
    mov r1, r2
    bt/s .L_0603FF56
    mov r4, r0
    neg r0, r0
    neg r2, r2
.L_0603FF56:
    cmp/gt r0, r1
    bt .L_0603FF5E
    shll r2
    sub r2, r4
.L_0603FF5E:
    rts
    nop
    nop
