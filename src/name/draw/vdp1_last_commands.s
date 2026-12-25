/* vdp1_last_commands: CCE's 06035B8C-06035BAB
 * Writes the VDP1 command that ends the list, and notes where it is. */
    .global vdp1_last_commands
vdp1_last_commands:
    add #0x20, r4
    mov.w .L_wpool_06035BA4, r0
    mov.w r0, @(0, r4)
    mov #0x0, r0
    mov.l r0, @(12, r4)
    add #0x20, r4
    mov.w .L_wpool_06035BA6, r0
    mov.w r0, @(0, r4)
    mov.l .L_VDP1_LIST_ENDS_06035BA8, r0
    mov.l r4, @r0
    rts
    mov.l r4, @(4, r0)
.L_wpool_06035BA4:
    .2byte 0x000A
.L_wpool_06035BA6:
    .2byte 0x8000
    .balign 4
.L_VDP1_LIST_ENDS_06035BA8:
    .4byte VDP1_LIST_ENDS
