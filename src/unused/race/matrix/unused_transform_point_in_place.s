/* unused_transform_point_in_place: CCE's 06040018-0604002B
 * r1, r2, r3 = themselves through the matrix at r4. Nothing calls it. */
    .global unused_transform_point_in_place
unused_transform_point_in_place:
    add #-0xC, r15
    mov r15, r5
    mov.l r1, @(0, r5)
    mov.l r2, @(4, r5)
    sts.l pr, @-r15
    bsr transform_point_to_registers
    mov.l r3, @(8, r5)
    lds.l @r15+, pr
    rts
    add #0xC, r15
