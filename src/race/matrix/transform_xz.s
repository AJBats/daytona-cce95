/* transform_xz: CCE's 0603EC40-0603EC53
 * (r1, r3) through the matrix at r4, without heights. */
    .global transform_xz
transform_xz:
    add #-0xC, r15
    mov r15, r5
    mov.l r1, @(0, r5)
    sts.l pr, @-r15
    bsr transform_xz_at
    mov.l r3, @(8, r5)
    lds.l @r15+, pr
    rts
    add #0xC, r15
    nop
