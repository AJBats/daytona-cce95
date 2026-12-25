/* unused_set_light: CCE's 0603F488-0603F507
 * Sets the CPU's light vector from three angles and a strength. Nothing calls it. The name is a
 * guess. */
    .global unused_set_light
unused_set_light:
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l r5, @-r15
    mov.l r6, @-r15
    mov.l .L_unused_set_light_straight_0603F4F4, r0
    jsr @r0
    mov.l r7, @-r15
    mov.l .L_unused_matrix_reset_0603F4F8, r3
    jsr @r3
    mov r0, r8
    mov.l .L_unused_matrix_rotate_z_0603F4FC, r0
    jsr @r0
    mov.l @r15+, r0
    mov.l .L_unused_matrix_rotate_y_0603F500, r0
    jsr @r0
    mov.l @r15+, r0
    mov.l .L_unused_matrix_rotate_x_0603F504, r0
    jsr @r0
    mov.l @r15+, r0
    mov r8, r5
    clrmac
    mac.l @r4+, @r5+
    mac.l @r4+, @r5+
    mac.l @r4+, @r5+
    add #0x4, r4
    add #-0xC, r5
    sts mach, r0
    sts macl, r1
    xtrct r0, r1
    clrmac
    mac.l @r4+, @r5+
    mac.l @r4+, @r5+
    mac.l @r4+, @r5+
    add #0x4, r4
    add #-0xC, r5
    sts mach, r0
    sts macl, r2
    xtrct r0, r2
    clrmac
    mac.l @r4+, @r5+
    mac.l @r4+, @r5+
    mac.l @r4+, @r5+
    add #-0x2C, r4
    add #-0xC, r5
    sts mach, r0
    sts macl, r3
    xtrct r0, r3
    mov.l r1, @(0, r5)
    mov.l r2, @(4, r5)
    mov.l r3, @(8, r5)
    lds.l @r15+, pr
    rts
    mov.l @r15+, r8
    .2byte 0x0000
    .balign 4
.L_unused_set_light_straight_0603F4F4:
    .4byte unused_set_light_straight
.L_unused_matrix_reset_0603F4F8:
    .4byte unused_matrix_reset
.L_unused_matrix_rotate_z_0603F4FC:
    .4byte unused_matrix_rotate_z
.L_unused_matrix_rotate_y_0603F500:
    .4byte unused_matrix_rotate_y
.L_unused_matrix_rotate_x_0603F504:
    .4byte unused_matrix_rotate_x
