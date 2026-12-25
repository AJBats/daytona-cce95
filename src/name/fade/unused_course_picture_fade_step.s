/* unused_course_picture_fade_step: CCE's 0602E0DC-0602E15F
 * Moves NBG1's blend ratio (CCRNA, high byte) 3 a call; the course picture fades by it. */
    .global unused_course_picture_fade_step
unused_course_picture_fade_step:
    mov.l .L_course_picture_fade_0602E124, r6
    mov #0x0, r5
    mov.l .L_course_picture_blend_0602E128, r4
    mov.w @r4, r7
    mov.l .L_course_picture_blend_low_0602E12C, r2
    shll8 r7
    mov.b @r6, r0
    mov.w @r2, r3
    cmp/eq #0x0, r0
    bt/s .L_0602E15C
    or r3, r7
    cmp/eq #0x1, r0
    bt .L_0602E130
    cmp/eq #0x2, r0
    bt .L_0602E146
    bra .L_0602E15C
    nop
.L_wpool_0602E0FE:
    .2byte 0xFF01
    .balign 4
.L_fade_speed_3_0602E100:
    .4byte fade_speed_3
.L_fade_state_0602E104:
    .4byte fade_state
.L_fade_level_0602E108:
    .4byte fade_level
.L_write_fade_0602E10C:
    .4byte write_fade
.L_pool_0602E110:
    .4byte main_add_vblank_routine
.L_pool_0602E114:
    .4byte main_remove_vblank_routine
.L_pool_0602E118:
    .4byte 0x25F80114
.L_pool_0602E11C:
    .4byte 0x25F80116
.L_pool_0602E120:
    .4byte 0x25F80118
.L_course_picture_fade_0602E124:
    .4byte course_picture_fade
.L_course_picture_blend_0602E128:
    .4byte course_picture_blend
.L_course_picture_blend_low_0602E12C:
    .4byte course_picture_blend_low
.L_0602E130:
    mov.l .L_pool_0602E274, r3
    mov.w r7, @r3
    mov.w @r4, r2
    add #-0x3, r2
    mov.w r2, @r4
    mov.w @r4, r1
    cmp/pl r1
    bt .L_0602E15C
    mov.w r5, @r4
    bra .L_0602E15C
    mov.b r5, @r6
.L_0602E146:
    mov.l .L_pool_0602E274, r1
    mov.w r7, @r1
    mov #0x1F, r7
    mov.w @r4, r3
    add #0x3, r3
    mov.w r3, @r4
    mov.w @r4, r0
    cmp/ge r7, r0
    bf .L_0602E15C
    mov.w r7, @r4
    mov.b r5, @r6
.L_0602E15C:
    rts
    nop
