/* unused_transform_point_xz_store: CCE's 060400AE-060400C3
 * unused_transform_point_xz, stored at r6. Nothing calls it. */
    .global unused_transform_point_xz_store
unused_transform_point_xz_store:
    add #-0xC, r15
    mov r15, r5
    mov.l r1, @(0, r5)
    mov.l r2, @(4, r5)
    sts.l pr, @-r15
    bsr unused_transform_point_xz_store_at
    mov.l r3, @(8, r5)
    lds.l @r15+, pr
    rts
    add #0xC, r15
    nop
