/* unused_load_normal: CCE's 0602DE54-0602DE6F
 * Takes the polygon's normal. */
    .global unused_load_normal
unused_load_normal:
    mov #0x40, r0
    add r14, r0
    mov.w @r8+, r1
    mov.w @r8+, r2
    shll2 r1
    mov.w @r8+, r3
    shll2 r2
    mov.l r1, @(0, r0)
    shll2 r3
    mov.l r2, @(4, r0)
    rts
    mov.l r3, @(8, r0)
.L_wpool_0602DE6C:
    .2byte 0x0200
    .2byte 0x0009
