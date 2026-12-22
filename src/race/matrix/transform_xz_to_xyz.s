/* transform_xz_to_xyz: CCE's 0603F75C-0603F76F
 * (r1, 0, r3) through the matrix at r4, to r1, r2, r3. */
    .global transform_xz_to_xyz
transform_xz_to_xyz:
    add #-0xC, r15
    mov r15, r5
    mov.l r1, @(0, r5)
    sts.l pr, @-r15
    bsr transform_xz_to_xyz_at
    mov.l r3, @(8, r5)
    lds.l @r15+, pr
    rts
    add #0xC, r15
    nop
