/* unused_quad_depth: CCE's 0602E064-0602E09B
 * r4 = the depth a quad is sorted by: the mean, nearest or farthest of its points, or a fixed bias,
 * by the polygon's sort bits. */
    .global unused_quad_depth
unused_quad_depth:
    mov.l @(4, r13), r7
    and #0xE, r0
    mov.l @(4, r12), r6
    mov r0, r1
    mov.l @(4, r11), r5
    mova DAT_0602E150, r0
    mov.w @(r0, r1), r1
    braf r1
    mov.l @(4, r10), r4
.L_base_0602E076:
    nop
.L_0602E078:
    add r5, r4
    add r6, r4
    add r7, r4
    rts
    shlr2 r4
    nop
.L_0602E084:
    cmp/ge r7, r4
    bf .L_0602E08A
    mov r7, r4
.L_0602E08A:
    cmp/ge r6, r4
    bf .L_0602E090
    mov r6, r4
.L_0602E090:
    cmp/ge r5, r4
    bf .L_0602E098
    rts
    mov r5, r4
.L_0602E098:
    rts
    nop
