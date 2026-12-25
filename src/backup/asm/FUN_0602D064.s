/* FUN_0602D064: CCE's 0602D064-0602D09F
 * Nothing in the program leads here. */
    .global FUN_0602D064
FUN_0602D064:
    mov.l .L_third_blend_0602D09C, r2
    mov.w @r2, r3
    mov.l .L_pool_0602D08C, r1
    shll8 r3
    rts
    mov.w r3, @r1
    .balign 4
.L_pool_0602D070:
    .4byte 0x25F80108
.L_course_picture_fade_0602D074:
    .4byte course_picture_fade
.L_course_picture_blend_0602D078:
    .4byte course_picture_blend
.L_course_picture_blend_low_0602D07C:
    .4byte course_picture_blend_low
.L_mode_fade_0602D080:
    .4byte mode_fade
.L_mode_blend_0602D084:
    .4byte mode_blend
.L_mode_blend_high_0602D088:
    .4byte mode_blend_high
.L_pool_0602D08C:
    .4byte 0x25F8010A
.L_mode_fade_speed_0602D090:
    .4byte mode_fade_speed
.L_third_fade_speed_0602D094:
    .4byte third_fade_speed
.L_third_fade_0602D098:
    .4byte third_fade
.L_third_blend_0602D09C:
    .4byte third_blend
