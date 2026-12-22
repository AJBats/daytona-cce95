/* unused_quick_distance_call: CCE's 0603FBFC-0603FC0F
 * quick_distance for the car at r4. Nothing calls it. */
    .global unused_quick_distance_call
unused_quick_distance_call:
    sts.l pr, @-r15
    mov.l r14, @-r15
    mov r4, r14
    mov r5, r4
    bsr quick_distance
    mov r6, r5
    mov.l @r15+, r14
    lds.l @r15+, pr
    rts
    mov r6, r0
