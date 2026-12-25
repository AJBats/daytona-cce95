/* unused_write_course_picture_fade: CCE's 0602CF6C-0602CF7D
 * VBlank routine: writes NBG1's blend ratio. */
    .global unused_write_course_picture_fade
unused_write_course_picture_fade:
    mov.l .L_course_picture_blend_0602D078, r2
    mov.w @r2, r3
    mov.l .L_course_picture_blend_low_0602D07C, r0
    shll8 r3
    mov.l .L_pool_0602D070, r2
    mov.w @r0, r1
    or r1, r3
    rts
    mov.w r3, @r2
