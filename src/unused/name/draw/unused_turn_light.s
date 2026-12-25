/* unused_turn_light: CCE's 0603A7A8-0603A7DF
 * Turns the CPU's light vector by the matrix at r4. */
    .global unused_turn_light
unused_turn_light:
    sts.l pr, @-r15
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pz r0
    mov.l .L_pool_0603A7D4, r6
    bt .L_0603A7B6
    mov.l .L_pool_0603A7D8, r6
.L_0603A7B6:
    add #-0xC, r15
    mov r15, r5
    mov.l @(0, r6), r0
    mov.l r0, @(0, r5)
    mov.l @(4, r6), r0
    mov.l r0, @(4, r5)
    mov.l @(8, r6), r0
    mov.l r0, @(8, r5)
    mov.l .L_unused_matrix_turn_vector_0603A7DC, r0
    jsr @r0
    nop
    add #0xC, r15
    lds.l @r15+, pr
    rts
    nop
    .balign 4
.L_pool_0603A7D4:
    .4byte RENDER_MASTER + 0x50
.L_pool_0603A7D8:
    .4byte RENDER_SLAVE + 0x50
.L_unused_matrix_turn_vector_0603A7DC:
    .4byte unused_matrix_turn_vector
