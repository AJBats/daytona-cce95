/* unused_turn_light: CCE's 06031B88-06031BBF
 * Turns the CPU's light vector by the matrix at r4. */
    .global unused_turn_light
unused_turn_light:
    sts.l pr, @-r15
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pz r0
    mov.l .L_DAT_06057850_06031BB4, r6
    bt .L_06031B96
    mov.l .L_DAT_06057C50_06031BB8, r6
.L_06031B96:
    add #-0xC, r15
    mov r15, r5
    mov.l @(0, r6), r0
    mov.l r0, @(0, r5)
    mov.l @(4, r6), r0
    mov.l r0, @(4, r5)
    mov.l @(8, r6), r0
    mov.l r0, @(8, r5)
    mov.l .L_unused_matrix_turn_vector_06031BBC, r0
    jsr @r0
    nop
    add #0xC, r15
    lds.l @r15+, pr
    rts
    nop
    .balign 4
.L_DAT_06057850_06031BB4:
    .4byte DAT_06057850
.L_DAT_06057C50_06031BB8:
    .4byte DAT_06057C50
.L_unused_matrix_turn_vector_06031BBC:
    .4byte unused_matrix_turn_vector
