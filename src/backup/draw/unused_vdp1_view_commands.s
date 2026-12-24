/* unused_vdp1_view_commands: CCE's 0602FE14-0602FE47
 * Writes the VDP1 commands that begin a view: its window and its origin, from r5, then places the
 * view's polygons and signs are linked from. */
    .global unused_vdp1_view_commands
unused_vdp1_view_commands:
    mov.w .L_wpool_0602FE80, r0
    mov.w r0, @(0, r4)
    mov.l @r5+, r0
    mov.l r0, @(12, r4)
    mov.l @r5+, r0
    mov.l r0, @(20, r4)
    add #0x20, r4
    mov.w .L_wpool_0602FE82, r0
    mov.w r0, @(0, r4)
    mov.l @r5+, r0
    mov.l r0, @(12, r4)
    add #0x20, r4
    mov.w .L_wpool_0602FE84, r0
    mov.w r0, @(0, r4)
    mov #0x0, r0
    mov.w r0, @(2, r4)
    add #0x20, r4
    mov.w .L_wpool_0602FE86, r0
    mov.w r0, @(0, r4)
    add #0x20, r4
    add #0x20, r4
    add #0x20, r4
    add #0x20, r4
    mov.w .L_wpool_0602FE84, r0
    rts
    mov.w r0, @(0, r4)
