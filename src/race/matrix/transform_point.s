/* transform_point: CCE's 0603FFBC-0603FFCF
 * r6 = (r1, r2, r3) through the matrix at r4. */
    .global transform_point
transform_point:
    add #-0xC, r15
    mov r15, r5
    mov.l r1, @(0, r5)
    mov.l r2, @(4, r5)
    sts.l pr, @-r15
    bsr transform_point_at
    mov.l r3, @(8, r5)
    lds.l @r15+, pr
    rts
    add #0xC, r15
