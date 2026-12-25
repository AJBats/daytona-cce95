/* FUN_0602E268: CCE's 0602E268-0602E2A3
 * Nothing in the program leads here. */
    .global FUN_0602E268
FUN_0602E268:
    mov.l .L_third_blend_0602E2A0, r2
    mov.w @r2, r3
    mov.l .L_pool_0602E290, r1
    shll8 r3
    rts
    mov.w r3, @r1
    .balign 4
.L_pool_0602E274:
    .4byte 0x25F80108
.L_course_picture_fade_0602E278:
    .4byte course_picture_fade
.L_course_picture_blend_0602E27C:
    .4byte course_picture_blend
.L_course_picture_blend_low_0602E280:
    .4byte course_picture_blend_low
.L_mode_fade_0602E284:
    .4byte mode_fade
.L_mode_blend_0602E288:
    .4byte mode_blend
.L_mode_blend_high_0602E28C:
    .4byte mode_blend_high
.L_pool_0602E290:
    .4byte 0x25F8010A
.L_mode_fade_speed_0602E294:
    .4byte mode_fade_speed
.L_third_fade_speed_0602E298:
    .4byte third_fade_speed
.L_third_fade_0602E29C:
    .4byte third_fade
.L_third_blend_0602E2A0:
    .4byte third_blend
