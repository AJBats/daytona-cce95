/* unused_matrix_rotate_z_exact: CCE's 06045238-060452CF
 * The same about z. Nothing calls it, nor the small routines after it. */
    .global unused_matrix_rotate_z_exact
unused_matrix_rotate_z_exact:
    mov r5, r0
    sts.l pr, @-r15
    mov.l r4, @-r15
    mov.l r0, @-r15
    mov.l .L_unused_sine_exact_06045258, r1
    jsr @r1
    mov r0, r4
    mov r0, r5
    mov.l @r15+, r0
    mov.l .L_unused_cosine_exact_0604525C, r1
    jsr @r1
    mov r0, r4
    mov r0, r6
    mov.l @r15+, r4
    bra xref_0604510C
    lds.l @r15+, pr
    .balign 4
.L_unused_sine_exact_06045258:
    .4byte unused_sine_exact
.L_unused_cosine_exact_0604525C:
    .4byte unused_cosine_exact
    mov.l .L_pool_0604526C, r0
    or r4, r0
    mov.l r4, @r0
    mov.l r4, @(16, r0)
    rts
    mov.l r4, @(32, r0)
    .balign 4
.L_pool_0604526C:
    .4byte 0x40000000
    mov.l .L_pool_06045280, r4
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pz r0
    bt .L_0604527C
    mov.l .L_pool_06045284, r4
.L_0604527C:
    rts
    mov r4, r0
    .balign 4
.L_pool_06045280:
    .4byte MASTER_MATRICES
.L_pool_06045284:
    .4byte SLAVE_MATRICES
    mov.l .L_pool_06045298, r4
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pz r0
    bt .L_06045294
    mov.l .L_pool_0604529C, r4
.L_06045294:
    rts
    nop
    .balign 4
.L_pool_06045298:
    .4byte MASTER_MATRICES
.L_pool_0604529C:
    .4byte SLAVE_MATRICES
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pz r0
    mov.l .L_pool_060452B0, r1
    bt .L_060452AC
    mov.l .L_pool_060452B4, r1
.L_060452AC:
    rts
    mov.l r4, @r1
    .balign 4
.L_pool_060452B0:
    .4byte RENDER_MASTER + 0x2C
.L_pool_060452B4:
    .4byte RENDER_SLAVE + 0x2C
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pz r0
    mov.l .L_pool_060452C8, r1
    bt .L_060452C4
    mov.l .L_pool_060452CC, r1
.L_060452C4:
    rts
    mov.l @r1, r4
    .balign 4
.L_pool_060452C8:
    .4byte RENDER_MASTER + 0x2C
.L_pool_060452CC:
    .4byte RENDER_SLAVE + 0x2C
