/* view_matrix_inverse: CCE's 06029CA0-06029D8B
 * r5 = the way back from the view's matrix at r4, for points of the view to the course; with the
 * mirror taken off. */
    .global view_matrix_inverse
view_matrix_inverse:
    sts.l pr, @-r15
    mov.l r4, @-r15
    mov.l r5, @-r15
    mov.l .L_pool_06029CC8, r5
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pl r0
    bt .L_06029CB2
    mov.l .L_pool_06029CCC, r5
.L_06029CB2:
    mov.l .L_VIEW_MIRRORED_06029CD0, r0
    mov.b @r0, r0
    tst r0, r0
    bf/s .L_06029CD8
    nop
    mov.l .L_matrix_store_06029CD4, r0
    jsr @r0
    nop
    bra .L_06029D26
    nop
.L_wpool_06029CC6:
    .2byte 0x0000
    .balign 4
.L_pool_06029CC8:
    .4byte VIEW_INVERSE
.L_pool_06029CCC:
    .4byte VIEW_INVERSE_2
.L_VIEW_MIRRORED_06029CD0:
    .4byte VIEW_MIRRORED
.L_matrix_store_06029CD4:
    .4byte matrix_store
.L_06029CD8:
    mov r5, r10
    mov r5, r4
    mov.l .L_matrix_identity_06029D78, r0
    jsr @r0
    nop
    mov.l @r15+, r5
    mov.l r5, @-r15
    mov r5, r11
    add #0x14, r5
    mov.l .L_matrix_translate_by_06029D7C, r0
    jsr @r0
    nop
    mov r11, r8
    mov.w @(16, r8), r0
    mov.l .L_matrix_rotate_z_06029D80, r1
    jsr @r1
    neg r0, r0
    mov.w @(12, r8), r0
    mov.l .L_matrix_rotate_x_06029D84, r1
    jsr @r1
    neg r0, r0
    mov.w @(14, r8), r0
    mov.l .L_matrix_rotate_y_06029D88, r1
    jsr @r1
    neg r0, r0
    mov.l @(0, r8), r5
    mov.l @(4, r8), r6
    mov.l @(8, r8), r7
    neg r5, r5
    neg r6, r6
    neg r7, r7
    mov.l r7, @-r15
    mov.l r6, @-r15
    mov.l r5, @-r15
    mov.l .L_matrix_translate_by_06029D7C, r0
    jsr @r0
    mov r15, r5
    add #0xC, r15
    mov r10, r5
.L_06029D26:
    mov r5, r4
    mov r4, r0
    mov.l @r0, r1
    neg r1, r1
    mov.l r1, @r0
    add #0x14, r0
    mov.l @r0, r1
    neg r1, r1
    mov.l r1, @r0
    add #0x14, r0
    mov.l @r0, r1
    neg r1, r1
    mov.l r1, @r0
    mov.l @r15+, r5
    mov #0x3, r3
    mov r5, r7
    mov #0x20, r0
    mov r5, r6
    add r0, r6
.L_06029D4C:
    clrmac
    mov r5, r0
    add #0x14, r0
    mac.l @r4+, @r0+
    mac.l @r4+, @r0+
    mac.l @r4+, @r0+
    add #0x4, r4
    sts mach, r1
    sts macl, r2
    mov.l @r7+, r0
    xtrct r1, r2
    add r0, r2
    mov.l r2, @r6
    dt r3
    bf/s .L_06029D4C
    add #0x4, r6
    add #-0x30, r4
    mov.l @r15+, r4
    lds.l @r15+, pr
    rts
    nop
.L_wpool_06029D76:
    .2byte 0x0000
    .balign 4
.L_matrix_identity_06029D78:
    .4byte matrix_identity
.L_matrix_translate_by_06029D7C:
    .4byte matrix_translate_by
.L_matrix_rotate_z_06029D80:
    .4byte matrix_rotate_z
.L_matrix_rotate_x_06029D84:
    .4byte matrix_rotate_x
.L_matrix_rotate_y_06029D88:
    .4byte matrix_rotate_y
