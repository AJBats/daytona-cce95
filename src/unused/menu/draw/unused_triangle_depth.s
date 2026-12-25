/* unused_triangle_depth: CCE's 06038B20-06038B49
 * quad_depth for a triangle. */
    .global unused_triangle_depth
unused_triangle_depth:
    mov.l @(4, r12), r6
    and #0xE, r0
    mov.l @(4, r11), r5
    mov r0, r1
    mova DAT_06038B9C, r0
    mov.w @(r0, r1), r1
    braf r1
    mov.l @(4, r10), r4
.L_base_06038B30:
.L_06038B30:
    mov.l .L_pool_06038B8C, r0
    add r5, r4
    add r6, r4
    dmuls.l r0, r4
    rts
    sts mach, r4
.L_06038B3C:
    cmp/ge r6, r4
    bf .L_06038B42
    mov r6, r4
.L_06038B42:
    cmp/ge r5, r4
    bf .L_06038AD8
    rts
    mov r5, r4
