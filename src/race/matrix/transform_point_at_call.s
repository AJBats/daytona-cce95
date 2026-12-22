/* transform_point_at_call: CCE's 0603EBE2-0603EC3F
 * r6 = the point at r5 through the matrix at r4: calls transform_point_at. */
    .global transform_point_at_call
transform_point_at_call:
    sts.l pr, @-r15
    stc.l gbr, @-r15
    sts.l mach, @-r15
    sts.l macl, @-r15
    mov.l r8, @-r15
    mov.l r9, @-r15
    mov.l r10, @-r15
    mov.l r11, @-r15
    mov.l r12, @-r15
    mov.l r13, @-r15
    mov.l r14, @-r15
    mov.l .L_transform_point_at_0603EC3C, r0
    jsr @r0
    nop
    mov.l @r15+, r14
    mov.l @r15+, r13
    mov.l @r15+, r12
    mov.l @r15+, r11
    mov.l @r15+, r10
    mov.l @r15+, r9
    mov.l @r15+, r8
    lds.l @r15+, macl
    lds.l @r15+, mach
    ldc.l @r15+, gbr
    lds.l @r15+, pr
    rts
    nop
    .balign 4
.L_pool_0603EC18:
    .4byte 0xFFFFFFBC
.L_pool_0603EC1C:
    .4byte 0x00004000
.L_matrix_identity_0603EC20:
    .4byte matrix_identity
.L_ground_at_0603EC24:
    .4byte ground_at
.L_matrix_rotate_y_0603EC28:
    .4byte matrix_rotate_y
.L_transform_point_to_registers_0603EC2C:
    .4byte transform_point_to_registers
.L_atan2_0603EC30:
    .4byte atan2
.L_pool_0603EC34:
    .4byte 0x00028000
.L_sine_0603EC38:
    .4byte sine
.L_transform_point_at_0603EC3C:
    .4byte transform_point_at
