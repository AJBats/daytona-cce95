/* write_course_picture_fade: CCE's 06034C4C-06034C5D
 * VBlank routine: writes NBG1's blend ratio. */
    .global write_course_picture_fade
write_course_picture_fade:
    mov.l .L_course_picture_blend_06034D58, r2
    mov.w @r2, r3
    mov.l .L_course_picture_blend_low_06034D5C, r0
    shll8 r3
    mov.l .L_pool_06034D50, r2
    mov.w @r0, r1
    or r1, r3
    rts
    mov.w r3, @r2
