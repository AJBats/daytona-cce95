/* unused_ai_car_detail_call: CCE's 0603FAD4-0603FAE9
 * Calls ai_car_detail. Nothing calls it. */
    .global unused_ai_car_detail_call
unused_ai_car_detail_call:
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.w .L_wpool_0603FC34, r1
    add r7, r1
    mov.l .L_ai_car_detail_0603FC54, r0
    jsr @r0
    mov.w @r1, r8
    lds.l @r15+, pr
    mov.l @r15+, r8
    rts
    nop
