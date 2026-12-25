/* ai_car_near_sound: CCE's 0603DEBC-0603DEFB
 * A sound when the player comes up to a slower computer's car that is a lap ahead, while in the
 * first ten. The name is a guess. */
    .global ai_car_near_sound
ai_car_near_sound:
    mov.w .L_wpool_0603DF12, r0
    mov.w @(r0, r5), r3
    mov.w .L_wpool_0603DF14, r0
    extu.w r3, r3
    mov.b @(r0, r4), r2
    add #0x1, r3
    cmp/eq r2, r3
    bf .L_0603DEF8
    mov.w .L_wpool_0603DF16, r0
    mov #0xA, r3
    mov.b @(r0, r5), r2
    extu.b r2, r2
    cmp/ge r3, r2
    bt .L_0603DEF8
    mov.l @(48, r5), r0
    tst #0x8, r0
    bf .L_0603DEF8
    mov #0x48, r0
    mov.l @(r0, r4), r3
    shlr16 r3
    mov.l @(52, r5), r4
    exts.w r3, r3
    sub r3, r4
    cmp/pz r4
    bf .L_0603DEF8
    mov #0xD, r6
    mov.l .L_pool_0603DF24, r2
    mov #0x1, r5
    jmp @r2
    mov #0x0, r4
.L_0603DEF8:
    rts
    nop
.L_wpool_0603DF10:
    .2byte 0x0194
.L_wpool_0603DF12:
    .2byte 0x01BA
.L_wpool_0603DF14:
    .2byte 0x0095
.L_wpool_0603DF16:
    .2byte 0x01CA
    .balign 4
.L_matrix_identity_0603DF18:
    .4byte matrix_identity
.L_matrix_rotate_y_r5_0603DF1C:
    .4byte matrix_rotate_y_r5
.L_transform_point_at_call_0603DF20:
    .4byte transform_point_at_call
.L_pool_0603DF24:
    .4byte main_play_sound
