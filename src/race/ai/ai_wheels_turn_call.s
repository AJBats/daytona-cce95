/* ai_wheels_turn_call: CCE's 0603EE34-0603EE47
 * ai_wheels_turn for the car at r4. */
    .global ai_wheels_turn_call
ai_wheels_turn_call:
    stc.l gbr, @-r15
    sts.l pr, @-r15
    mov.l r14, @-r15
    mov r4, r14
    bsr ai_wheels_turn
    ldc r14, gbr
    mov.l @r15+, r14
    lds.l @r15+, pr
    rts
    ldc.l @r15+, gbr
