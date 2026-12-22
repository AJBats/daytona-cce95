/* unused_0603CD32: CCE's 0603CD32-0603CDD7
 * A CCE function nothing runs; its space holds the attract's hold on the computer's cars. */
    .global unused_0603CD32
unused_0603CD32:
    mov.l r14, @-r15
    /* == Ultimate: attract == */
    .balign 4
.L_pool_attract_ai_hold:
    .4byte 0x00000000  /* 0603CD34: src/attract.c sets it while it places the cars */
attract_ai_gate:  /* gbr = r14 = the car, r7 = twice its level */
    mov.l .L_pool_attract_hold_at, r0
    mov.l @r0, r0
    tst r0, r0
    bt attract_ai_run
    mov.l .L_pool_attract_attract_at2, r0
    mov.b @r0, r0
    tst r0, r0
    bt attract_ai_run
    sts.l pr, @-r15
    mov.l @(0, gbr), r0  /* the placed position and angles */
    mov.l r0, @-r15
    mov.l @(4, gbr), r0
    mov.l r0, @-r15
    mov.l @(8, gbr), r0
    mov.l r0, @-r15
    mov.l @(12, gbr), r0  /* pitch, yaw */
    mov.l r0, @-r15
    mov.w @(16, gbr), r0  /* roll */
    mov.l r0, @-r15
    mova .L_pool_attract_ai_routines, r0
    add r7, r0
    add r7, r0
    mov.l @r0, r0
    jsr @r0
    nop
    mov.l @r15+, r0
    mov.w r0, @(16, gbr)
    mov.l @r15+, r0
    mov.l r0, @(12, gbr)
    mov.l @r15+, r0
    mov.l r0, @(8, gbr)
    mov.l @r15+, r0
    mov.l r0, @(4, gbr)
    mov.l @r15+, r0
    mov.l r0, @(0, gbr)
    lds.l @r15+, pr
    rts
    nop
attract_ai_run:
    mova .L_pool_attract_ai_routines, r0
    add r7, r0
    add r7, r0
    mov.l @r0, r0
    jmp @r0
    nop
    .balign 4
.L_pool_attract_hold_at:
    .4byte .L_pool_attract_ai_hold + 0x20000000  /* cache-through (the slave reads it) */
.L_pool_attract_attract_at2:
    .4byte IS_ATTRACT
.L_pool_attract_ai_routines:  /* CCE's routine for detail levels 0-5 */
    .4byte ai_car_far_step
    .4byte ai_car_far_step
    .4byte ai_car_middle_step
    .4byte ai_car_close_step
    .4byte ai_car_near_step
    .4byte ai_car_near_step
    /* == Ultimate: attract == */
attract_slave_draw:
    mov.l .L_pool_attract_ccr_at, r1
    mov #17, r0  /* cache on, purge */
    mov.b r0, @r1
    mov.l .L_pool_attract_draw_at, r0
    jmp @r0
    nop
    .balign 4
.L_pool_attract_ccr_at:
    .4byte 0xFFFFFE92
.L_pool_attract_draw_at:
    .4byte car_job_slave_cars
.L_AI_CAR_COUNT_0603CDC4:
    .4byte AI_CAR_COUNT
.L_unused_ai_car_near_step_call_0603CDC8:
    .4byte unused_ai_car_near_step_call
.L_unused_ai_car_close_step_call_0603CDCC:
    .4byte unused_ai_car_close_step_call
.L_ai_car_middle_step_call_0603CDD0:
    .4byte ai_car_middle_step_call
.L_unused_ai_car_far_step_call_0603CDD4:
    .4byte unused_ai_car_far_step_call
