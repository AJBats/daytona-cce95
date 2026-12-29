/* ai_car_sounds: CCE's 0603DC9C-0603DD17
 * The sounds a computer's car makes for the player: when it passes, and when it comes near after
 * an overtaking. */
    .global ai_car_sounds
ai_car_sounds:
    mov.l r14, @-r15
    mov r4, r14
    mov.l .L_CARS_0603DD4C, r5
    sts.l pr, @-r15
    mov.w .L_wpool_0603DD40, r0
    add #-0x4, r15
    mov.b @(r0, r14), r3
    tst r3, r3
    bf .L_0603DCC2
    mov.w .L_wpool_0603DD42, r0
    mov.b @(r0, r14), r0
    extu.b r0, r0
    cmp/eq #0x4, r0
    bf .L_0603DCC2
    mov #0x1, r6
    bsr ai_car_pass_sound
    mov r14, r4
    bra .L_0603DCDC
    nop
.L_0603DCC2:
    mov.w .L_wpool_0603DD40, r0
    mov.b @(r0, r14), r0
    extu.b r0, r0
    cmp/eq #0x3, r0
    bf .L_0603DCDC
    mov.w .L_wpool_0603DD42, r0
    mov.b @(r0, r14), r0
    extu.b r0, r0
    cmp/eq #0x4, r0
    bf .L_0603DCDC
    mov #-0x1, r6
    bsr ai_car_pass_sound
    mov r14, r4
.L_0603DCDC:
    mov.l .L_CARS_0603DD4C, r5
    mov r14, r4
    mov.l .L_coach_near, r3
    jsr @r3
    mov #0, r6
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
    .balign 4
.L_coach_near:
    .4byte coach_near
