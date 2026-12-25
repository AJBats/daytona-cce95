/* unused_quad_depth: CCE's 0602B120-0602B157
 * r4 = the depth a quad is sorted by: the mean, nearest or farthest of its points, or a fixed bias,
 * by the polygon's sort bits. */
    .global unused_quad_depth
unused_quad_depth:
    mov.l @(4, r13), r7
    and #0xE, r0
    mov.l @(4, r12), r6
    mov r0, r1
    mov.l @(4, r11), r5
    mova DAT_0602B20C, r0
    mov.w @(r0, r1), r1
    braf r1
    mov.l @(4, r10), r4
.L_base_0602B132:
    nop
.L_0602B134:
    add r5, r4
    add r6, r4
    add r7, r4
    rts
    shlr2 r4
    nop
.L_0602B140:
    cmp/ge r7, r4
    bf .L_0602B146
    mov r7, r4
.L_0602B146:
    cmp/ge r6, r4
    bf .L_0602B14C
    mov r6, r4
.L_0602B14C:
    cmp/ge r5, r4
    bf .L_0602B154
    rts
    mov r5, r4
.L_0602B154:
    rts
    nop
