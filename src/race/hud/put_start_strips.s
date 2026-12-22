/* put_start_strips: CCE's 0602ED5A-0602ED83
 * Puts two strips of characters on the lower screen map for the rolling start. */
    .global put_start_strips
put_start_strips:
    mov #0x3, r7
    mov.l .L_pool_0602EE30, r5
    sts.l pr, @-r15
    mov.w .L_wpool_0602EE14, r3
    mov.l r3, @-r15
    mov.l .L_pool_0602EE34, r4
    mov.l .L_put_tiles_added_0602EE38, r2
    jsr @r2
xref_0602ED6A:
    mov #0x5, r6
    mov.w .L_wpool_0602EE14, r3
    mov #0x4, r7
    mov.l .L_pool_0602EE3C, r5
    mov.l r3, @-r15
    mov.l .L_pool_0602EE40, r4
    mov.l .L_put_tiles_added_0602EE38, r2
    jsr @r2
    mov #0x28, r6
    add #0x8, r15
    lds.l @r15+, pr
    rts
    nop
