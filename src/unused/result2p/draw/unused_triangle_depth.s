/* unused_triangle_depth: CCE's 0602B19C-0602B1C5
 * quad_depth for a triangle. */
    .global unused_triangle_depth
unused_triangle_depth:
    mov.l @(4, r12), r6
    and #0xE, r0
    mov.l @(4, r11), r5
    mov r0, r1
    mova DAT_0602B218, r0
    mov.w @(r0, r1), r1
    braf r1
    mov.l @(4, r10), r4
.L_base_0602B1AC:
.L_0602B1AC:
    mov.l .L_pool_0602B208, r0
    add r5, r4
    add r6, r4
    dmuls.l r0, r4
    rts
    sts mach, r4
.L_0602B1B8:
    cmp/ge r6, r4
    bf .L_0602B1BE
    mov r6, r4
.L_0602B1BE:
    cmp/ge r5, r4
    bf .L_0602B154
    rts
    mov r5, r4
