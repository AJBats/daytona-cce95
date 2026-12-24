/* unused_clear_map_box: CCE's 0602C8FE-0602C957
 * Fills the box (r4,r5)-(r6,r7) of one map page with empty cells of a palette. */
    .global unused_clear_map_box
unused_clear_map_box:
    mov.l r14, @-r15
    mov.l r12, @-r15
    extu.b r4, r14
    mov.l r11, @-r15
    extu.b r5, r12
    mov.l r9, @-r15
    mov #0xF, r11
    mov.l @(20, r15), r0
    shll r14
    mov.l @(16, r15), r2
    mov r12, r3
    mov.w .L_wpool_0602C98C, r9
    shlr2 r0
    shlr2 r0
    and r0, r11
    shll8 r11
    shll2 r11
    shll2 r11
    shll2 r3
    shll2 r3
    shll2 r3
    shll r3
    add r3, r14
    bra .L_0602C948
    add r2, r14
.L_0602C930:
    extu.b r4, r5
    extu.b r6, r0
    cmp/gt r0, r5
    bt/s .L_0602C944
    mov r14, r1
.L_0602C93A:
    add #0x1, r5
    mov.w r11, @r1
    cmp/gt r0, r5
    bf/s .L_0602C93A
    add #0x2, r1
.L_0602C944:
    add #0x1, r12
    add r9, r14
.L_0602C948:
    extu.b r7, r3
    cmp/gt r3, r12
    bf .L_0602C930
    mov.l @r15+, r9
    mov.l @r15+, r11
    mov.l @r15+, r12
    rts
    mov.l @r15+, r14
