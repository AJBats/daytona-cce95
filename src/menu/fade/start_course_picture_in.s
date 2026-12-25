/* start_course_picture_in: CCE's 06034C3C-06034C43
 * Starts course_picture_fade_step towards 0. */
    .global start_course_picture_in
start_course_picture_in:
    mov.l .L_course_picture_fade_06034D54, r2
    mov #0x1, r3
    rts
    mov.b r3, @r2
