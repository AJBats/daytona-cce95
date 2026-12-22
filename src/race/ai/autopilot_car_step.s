/* autopilot_car_step: CCE's 0603CDD8-0603CE87
 * A tick of a player's car that drives itself. */
    .global autopilot_car_step
autopilot_car_step:
    mov.l r14, @-r15
    mov r4, r14
    mov.l .L_COURSE_0603CE6C, r3
    sts.l pr, @-r15
    mov.l .L_pool_0603CE70, r2
    add #-0x18, r15
    mov.w .L_wpool_0603CE66, r0
    mov.b @r3, r4
    mov.w @(r0, r14), r3
    extu.b r4, r4
    shll2 r4
    add r2, r4
    add #0x8, r0
    mov.l @(r0, r14), r1
    add r1, r3
    mov.b @r3, r3
    mov.w @r4, r1
    extu.b r3, r3
    extu.w r1, r1
    cmp/eq r1, r3
    bf .L_0603CE0A
    mov.l .L_pool_0603CE74, r1
    mov.w .L_wpool_0603CE68, r0
    bra .L_0603CE26
    mov.l r1, @(r0, r14)
.L_0603CE0A:
    mov.w .L_wpool_0603CE66, r0
    mov.w @(r0, r14), r3
    add #0x8, r0
    mov.l @(r0, r14), r1
    add r1, r3
    mov.b @r3, r3
    extu.b r3, r3
    mov.w @(2, r4), r0
    extu.w r0, r0
    cmp/eq r0, r3
    bf .L_0603CE26
    mov.l .L_pool_0603CE78, r1
    mov.w .L_wpool_0603CE68, r0
    mov.l r1, @(r0, r14)
.L_0603CE26:
    mov.l .L_ai_car_middle_step_call_0603CE7C, r3
    jsr @r3
    mov r14, r4
    mov.w .L_wpool_0603CE68, r0
    mov r15, r6
    mov.l .L_ground_at_0603CE80, r3
    mov r14, r5
    mov.l @(r0, r14), r7
    add #0x4, r6
    mov.l r5, @r15
    mov.l @(8, r5), r5
    mov.l @r15, r4
    jsr @r3
    mov.l @r4, r4
    mov.w @(20, r15), r0
    cmp/eq #0x2, r0
    bf/s .L_0603CE52
    mov r14, r4
    mov #0x1, r2
    mov #0x13, r0
    bra .L_0603CE58
    mov.b r2, @(r0, r14)
.L_0603CE52:
    mov #0x0, r1
    mov #0x13, r0
    mov.b r1, @(r0, r14)
.L_0603CE58:
    mov.l .L_ai_wheels_turn_call_0603CE84, r3
    jsr @r3
    nop
    add #0x18, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_wpool_0603CE66:
    .2byte 0x0080
.L_wpool_0603CE68:
    .2byte 0x00A8
.L_wpool_0603CE6A:
    .2byte 0xFFFF
    .balign 4
.L_COURSE_0603CE6C:
    .4byte COURSE
.L_pool_0603CE70:
    .4byte DAT_0604F9BC
.L_pool_0603CE74:
    .4byte 0x00224000
.L_pool_0603CE78:
    .4byte 0x00220000
.L_ai_car_middle_step_call_0603CE7C:
    .4byte ai_car_middle_step_call
.L_ground_at_0603CE80:
    .4byte ground_at
.L_ai_wheels_turn_call_0603CE84:
    .4byte ai_wheels_turn_call
