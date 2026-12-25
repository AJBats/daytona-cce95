/* FUN_06034D44: CCE's 06034D44-06034D7F
 * Nothing in the program leads here. */
    .global FUN_06034D44
FUN_06034D44:
    mov.l .L_third_blend_06034D7C, r2
    mov.w @r2, r3
    mov.l .L_pool_06034D6C, r1
    shll8 r3
    rts
    mov.w r3, @r1
    .balign 4
.L_pool_06034D50:
    .4byte 0x25F80108
.L_course_picture_fade_06034D54:
    .4byte course_picture_fade
.L_course_picture_blend_06034D58:
    .4byte course_picture_blend
.L_course_picture_blend_low_06034D5C:
    .4byte course_picture_blend_low
.L_mode_fade_06034D60:
    .4byte mode_fade
.L_mode_blend_06034D64:
    .4byte mode_blend
.L_mode_blend_high_06034D68:
    .4byte mode_blend_high
.L_pool_06034D6C:
    .4byte 0x25F8010A
.L_mode_fade_speed_06034D70:
    .4byte mode_fade_speed
.L_third_fade_speed_06034D74:
    .4byte third_fade_speed
.L_third_fade_06034D78:
    .4byte third_fade
.L_third_blend_06034D7C:
    .4byte third_blend
