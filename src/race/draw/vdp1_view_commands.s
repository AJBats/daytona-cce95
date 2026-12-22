/* vdp1_view_commands: CCE's 06047B00-06047B33
 * Writes the VDP1 commands that begin a view: its window and its origin, from r5, then places the
 * view's polygons and signs are linked from. */
    .global vdp1_view_commands
vdp1_view_commands:
    mov.w .L_wpool_06047B6C, r0
    mov.w r0, @(0, r4)
    mov.l @r5+, r0
    mov.l r0, @(12, r4)
    mov.l @r5+, r0
    mov.l r0, @(20, r4)
    add #0x20, r4
    mov.w .L_wpool_06047B6E, r0
    mov.w r0, @(0, r4)
    mov.l @r5+, r0
    mov.l r0, @(12, r4)
    add #0x20, r4
    mov.w .L_wpool_06047B70, r0
    mov.w r0, @(0, r4)
    mov #0x0, r0
    mov.w r0, @(2, r4)
    add #0x20, r4
    mov.w .L_wpool_06047B72, r0
    mov.w r0, @(0, r4)
    add #0x20, r4
    add #0x20, r4
    add #0x20, r4
    add #0x20, r4
    mov.w .L_wpool_06047B70, r0
    rts
    mov.w r0, @(0, r4)
