/* quad_depth: CCE's 06033DFC-06033E33
 * r4 = the depth a quad is sorted by: the mean, nearest or farthest of its points, or a fixed bias,
 * by the polygon's sort bits. */
    .global quad_depth
quad_depth:
    mov.l @(4, r13), r7
    and #0xE, r0
    mov.l @(4, r12), r6
    mov r0, r1
    mov.l @(4, r11), r5
    mova DAT_06033EE8, r0
    mov.w @(r0, r1), r1
    braf r1
    mov.l @(4, r10), r4
.L_base_06033E0E:
    nop
.L_06033E10:
    add r5, r4
    add r6, r4
    add r7, r4
    rts
    shlr2 r4
    nop
.L_06033E1C:
    cmp/ge r7, r4
    bf .L_06033E22
    mov r7, r4
.L_06033E22:
    cmp/ge r6, r4
    bf .L_06033E28
    mov r6, r4
.L_06033E28:
    cmp/ge r5, r4
    bf .L_06033E30
    rts
    mov r5, r4
.L_06033E30:
    rts
    nop
