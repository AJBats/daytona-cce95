/* roll_sines: CCE's 0604DD04-0604DD33
 * Works out CAR_ROLL_SIN and CAR_ROLL_COS. */
    .global roll_sines
roll_sines:
    sts.l pr, @-r15
    mov.w .L_CAR_ROLL_0604DD6A, r5
    mov.w @(r0, r5), r4
    mov r0, r14
    mov.l .L_sine_0604DD74, r0
    jsr @r0
    nop
    mov.w .L_CAR_ROLL_SIN_0604DD6C, r5
    add r14, r5
    mov.l r0, @r5
    mov r14, r0
    mov.w .L_CAR_ROLL_0604DD6A, r5
    mov.w @(r0, r5), r4
    mov.l .L_cosine_0604DD78, r0
    jsr @r0
    nop
    mov.w .L_CAR_ROLL_COS_0604DD6E, r5
    add r14, r5
    mov.l r0, @r5
    mov r14, r0
    lds.l @r15+, pr
    rts
    nop
.L_wpool_0604DD32:
    .2byte 0xFFFF
