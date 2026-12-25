/* unused_ai_car_pass_sound_call: CCE's 0603E45C-0603E471
 * Calls ai_car_pass_sound for the first player. Nothing calls it. */
    .global unused_ai_car_pass_sound_call
unused_ai_car_pass_sound_call:
    mov.l r1, @-r15
    sts.l pr, @-r15
    mov r4, r6
    mov.l .L_CARS_0603E4E4, r5
    mov.l .L_ai_car_pass_sound_0603E4E8, r0
    jsr @r0
    stc gbr, r4
    lds.l @r15+, pr
    mov.l @r15+, r1
    rts
    mov.l @r15+, r0
