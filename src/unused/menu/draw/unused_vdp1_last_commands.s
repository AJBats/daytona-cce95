/* unused_vdp1_last_commands: CCE's 0603A834-0603A853
 * Writes the VDP1 command that ends the list, and notes where it is. */
    .global unused_vdp1_last_commands
unused_vdp1_last_commands:
    add #0x20, r4
    mov.w .L_wpool_0603A84C, r0
    mov.w r0, @(0, r4)
    mov #0x0, r0
    mov.l r0, @(12, r4)
    add #0x20, r4
    mov.w .L_wpool_0603A84E, r0
    mov.w r0, @(0, r4)
    mov.l .L_VDP1_LIST_ENDS_0603A850, r0
    mov.l r4, @r0
    rts
    mov.l r4, @(4, r0)
.L_wpool_0603A84C:
    .2byte 0x000A
.L_wpool_0603A84E:
    .2byte 0x8000
    .balign 4
.L_VDP1_LIST_ENDS_0603A850:
    .4byte VDP1_LIST_ENDS
