/* unused_ai_car_near_sound_call: CCE's 0603E472-0603E487
 * Calls ai_car_near_sound for the first player. Nothing calls it. */
    .global unused_ai_car_near_sound_call
unused_ai_car_near_sound_call:
    mov.l r0, @-r15
    mov.l r1, @-r15
    sts.l pr, @-r15
    mov.l .L_CARS_0603E4E4, r5
    mov.l .L_ai_car_near_sound_0603E4EC, r0
    jsr @r0
    stc gbr, r4
    lds.l @r15+, pr
    mov.l @r15+, r1
    rts
    mov.l @r15+, r0
