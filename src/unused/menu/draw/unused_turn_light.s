/* unused_turn_light: CCE's 0603F450-0603F487
 * Turns the CPU's light vector by the matrix at r4. Nothing calls it. */
    .global unused_turn_light
unused_turn_light:
    sts.l pr, @-r15
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pz r0
    mov.l .L_DAT_06057850_0603F47C, r6
    bt .L_0603F45E
    mov.l .L_FUN_06057C50_0603F480, r6
.L_0603F45E:
    add #-0xC, r15
    mov r15, r5
    mov.l @(0, r6), r0
    mov.l r0, @(0, r5)
    mov.l @(4, r6), r0
    mov.l r0, @(4, r5)
    mov.l @(8, r6), r0
    mov.l r0, @(8, r5)
    mov.l .L_unused_matrix_turn_vector_0603F484, r0
    jsr @r0
    nop
    add #0xC, r15
    lds.l @r15+, pr
    rts
    nop
    .balign 4
.L_DAT_06057850_0603F47C:
    .4byte DAT_06057850
.L_FUN_06057C50_0603F480:
    .4byte FUN_06057C50
.L_unused_matrix_turn_vector_0603F484:
    .4byte unused_matrix_turn_vector
