/* start_course_picture_out: CCE's 06034C44-06034C4B
 * Starts course_picture_fade_step towards 1Fh. */
    .global start_course_picture_out
start_course_picture_out:
    mov.l .L_course_picture_fade_06034D54, r0
    mov #0x2, r1
    rts
    mov.b r1, @r0
