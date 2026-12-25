/* unused_ai_lane_change_start_call: CCE's 0603F5FE-0603F61B
 * ai_lane_change_start for the car at r4. Nothing calls it. */
    .global unused_ai_lane_change_start_call
unused_ai_lane_change_start_call:
    mov.l r14, @-r15
    sts.l pr, @-r15
    stc.l gbr, @-r15
    sts.l mach, @-r15
    sts.l macl, @-r15
    mov r4, r14
    ldc r4, gbr
    bsr ai_lane_change_start
    mov r5, r4
    lds.l @r15+, macl
    lds.l @r15+, mach
    ldc.l @r15+, gbr
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
