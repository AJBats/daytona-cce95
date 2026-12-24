/* unused_start_course_picture_out: CCE's 0602CF64-0602CF6B
 * Starts course_picture_fade_step towards 1Fh. */
    .global unused_start_course_picture_out
unused_start_course_picture_out:
    mov.l .L_DAT_0603E2EE_0602D074, r0
    mov #0x2, r1
    rts
    mov.b r1, @r0
