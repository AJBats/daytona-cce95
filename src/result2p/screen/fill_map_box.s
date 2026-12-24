/* fill_map_box: CCE's 06029BA8-06029BF9
 * Fills the box (r4,r5)-(r6,r7) of one map page with one cell. */
    .global fill_map_box
fill_map_box:
    mov.l r14, @-r15
    extu.b r4, r14
    mov.l r12, @-r15
    extu.b r5, r12
    mov.l r11, @-r15
    mov r12, r3
    mov.l r9, @-r15
    shll2 r3
    mov.l @(20, r15), r11
    shll2 r3
    mov.l @(16, r15), r2
    shlr2 r11
    mov.w .L_wpool_06029C30, r9
    shll2 r3
    shlr2 r11
    shlr r11
    shll r14
    shll r3
    add r3, r14
    bra .L_06029BEA
    add r2, r14
.L_06029BD2:
    extu.b r4, r5
    extu.b r6, r0
    cmp/gt r0, r5
    bt/s .L_06029BE6
    mov r14, r1
.L_06029BDC:
    mov.w r11, @r1
    add #0x1, r5
    cmp/gt r0, r5
    bf/s .L_06029BDC
    add #0x2, r1
.L_06029BE6:
    add #0x1, r12
    add r9, r14
.L_06029BEA:
    extu.b r7, r3
    cmp/gt r3, r12
    bf .L_06029BD2
    mov.l @r15+, r9
    mov.l @r15+, r11
    mov.l @r15+, r12
    rts
    mov.l @r15+, r14
