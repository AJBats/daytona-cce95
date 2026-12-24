/* recolour_map_box: CCE's 0603060C-0603066B
 * Moves the box (r4,r5)-(r6,r7) of one map page on to other characters: adds 600h to the character
 * number, keeps the palette 8. */
    .global recolour_map_box
recolour_map_box:
    mov.l r14, @-r15
    mov #0x16, r3
    mov.l r12, @-r15
    extu.b r4, r14
    mov.l r10, @-r15
    extu.b r5, r12
    mov.l r9, @-r15
    shll r14
    mov.w .L_wpool_060306E0, r10
    mov.l r8, @-r15
    mov.w r3, @r15
    mov r12, r3
    mov.l @(20, r15), r2
    shll2 r3
    mov.w .L_wpool_060306DE, r8
    shll2 r3
    mov.l .L_pool_060306F4, r9
    shll2 r3
    shll r3
    add r3, r14
    bra .L_0603065A
    add r2, r14
.L_06030638:
    extu.b r4, r5
    extu.b r6, r0
    cmp/gt r0, r5
    bt/s .L_06030654
    mov r14, r1
.L_06030642:
    add #0x1, r5
    mov.w @r15, r2
    cmp/gt r0, r5
    add r10, r2
    and r8, r2
    or r9, r2
    mov.w r2, @r1
    bf/s .L_06030642
    add #0x2, r1
.L_06030654:
    mov.w .L_wpool_060306DC, r2
    add #0x1, r12
    add r2, r14
.L_0603065A:
    extu.b r7, r3
    cmp/gt r3, r12
    bf .L_06030638
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r12
    rts
    mov.l @r15+, r14
