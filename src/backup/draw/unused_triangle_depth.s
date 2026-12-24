/* unused_triangle_depth: CCE's 0602E0E0-0602E109
 * quad_depth for a triangle. */
    .global unused_triangle_depth
unused_triangle_depth:
    mov.l @(4, r12), r6
    and #0xE, r0
    mov.l @(4, r11), r5
    mov r0, r1
    mova DAT_0602E15C, r0
    mov.w @(r0, r1), r1
    braf r1
    mov.l @(4, r10), r4
.L_base_0602E0F0:
.L_0602E0F0:
    mov.l .L_pool_0602E14C, r0
    add r5, r4
    add r6, r4
    dmuls.l r0, r4
    rts
    sts mach, r4
.L_0602E0FC:
    cmp/ge r6, r4
    bf .L_0602E102
    mov r6, r4
.L_0602E102:
    cmp/ge r5, r4
    bf .L_0602E098
    rts
    mov r5, r4
