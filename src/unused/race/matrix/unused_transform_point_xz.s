/* unused_transform_point_xz: CCE's 0604006C-0604007F
 * The x and z of (r1, r2, r3) through the matrix at r4. Nothing calls it. */
    .global unused_transform_point_xz
unused_transform_point_xz:
    add #-0xC, r15
    mov r15, r5
    mov.l r1, @(0, r5)
    mov.l r2, @(4, r5)
    sts.l pr, @-r15
    bsr unused_transform_point_xz_at
    mov.l r3, @(8, r5)
    lds.l @r15+, pr
    rts
    add #0xC, r15
