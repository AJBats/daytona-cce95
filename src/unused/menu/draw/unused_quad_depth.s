/* unused_quad_depth: CCE's 06038AA4-06038ADB
 * r4 = the depth a quad is sorted by: the mean, nearest or farthest of its points, or a fixed bias,
 * by the polygon's sort bits. */
    .global unused_quad_depth
unused_quad_depth:
    mov.l @(4, r13), r7
    and #0xE, r0
    mov.l @(4, r12), r6
    mov r0, r1
    mov.l @(4, r11), r5
    mova DAT_06038B90, r0
    mov.w @(r0, r1), r1
    braf r1
    mov.l @(4, r10), r4
.L_base_06038AB6:
    nop
.L_06038AB8:
    add r5, r4
    add r6, r4
    add r7, r4
    rts
    shlr2 r4
    nop
.L_06038AC4:
    cmp/ge r7, r4
    bf .L_06038ACA
    mov r7, r4
.L_06038ACA:
    cmp/ge r6, r4
    bf .L_06038AD0
    mov r6, r4
.L_06038AD0:
    cmp/ge r5, r4
    bf .L_06038AD8
    rts
    mov r5, r4
.L_06038AD8:
    rts
    nop
