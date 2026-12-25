/* unused_turn_light: CCE's 06034A10-06034A47
 * Turns the CPU's light vector by the matrix at r4. */
    .global unused_turn_light
unused_turn_light:
    sts.l pr, @-r15
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pz r0
    mov.l .L_pool_06034A3C, r6
    bt .L_06034A1E
    mov.l .L_pool_06034A40, r6
.L_06034A1E:
    add #-0xC, r15
    mov r15, r5
    mov.l @(0, r6), r0
    mov.l r0, @(0, r5)
    mov.l @(4, r6), r0
    mov.l r0, @(4, r5)
    mov.l @(8, r6), r0
    mov.l r0, @(8, r5)
    mov.l .L_unused_matrix_turn_vector_06034A44, r0
    jsr @r0
    nop
    add #0xC, r15
    lds.l @r15+, pr
    rts
    nop
    .balign 4
.L_pool_06034A3C:
    .4byte RENDER_MASTER + 0x50
.L_pool_06034A40:
    .4byte RENDER_SLAVE + 0x50
.L_unused_matrix_turn_vector_06034A44:
    .4byte unused_matrix_turn_vector
