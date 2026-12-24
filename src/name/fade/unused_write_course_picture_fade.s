/* unused_write_course_picture_fade: CCE's 0602E170-0602E181
 * VBlank routine: writes NBG1's blend ratio. */
    .global unused_write_course_picture_fade
unused_write_course_picture_fade:
    mov.l .L_DAT_0604000C_0602E27C, r2
    mov.w @r2, r3
    mov.l .L_DAT_0604001C_0602E280, r0
    shll8 r3
    mov.l .L_pool_0602E274, r2
    mov.w @r0, r1
    or r1, r3
    rts
    mov.w r3, @r2
