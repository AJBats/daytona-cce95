/* unused_start_course_picture_in: CCE's 0602CF5C-0602CF63
 * Starts course_picture_fade_step towards 0. */
    .global unused_start_course_picture_in
unused_start_course_picture_in:
    mov.l .L_course_picture_fade_0602D074, r2
    mov #0x1, r3
    rts
    mov.b r3, @r2
