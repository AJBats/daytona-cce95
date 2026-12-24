/* triangle_depth: CCE's 06033E78-06033EA1
 * quad_depth for a triangle. */
    .global triangle_depth
triangle_depth:
    mov.l @(4, r12), r6
    and #0xE, r0
    mov.l @(4, r11), r5
    mov r0, r1
    mova DAT_06033EF4, r0
    mov.w @(r0, r1), r1
    braf r1
    mov.l @(4, r10), r4
.L_base_06033E88:
.L_06033E88:
    mov.l .L_pool_06033EE4, r0
    add r5, r4
    add r6, r4
    dmuls.l r0, r4
    rts
    sts mach, r4
.L_06033E94:
    cmp/ge r6, r4
    bf .L_06033E9A
    mov r6, r4
.L_06033E9A:
    cmp/ge r5, r4
    bf .L_06033E30
    rts
    mov r5, r4
