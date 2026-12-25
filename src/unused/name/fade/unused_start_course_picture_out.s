/* unused_start_course_picture_out: CCE's 0602E168-0602E16F
 * Starts course_picture_fade_step towards 1Fh. */
    .global unused_start_course_picture_out
unused_start_course_picture_out:
    mov.l .L_course_picture_fade_0602E278, r0
    mov #0x2, r1
    rts
    mov.b r1, @r0
