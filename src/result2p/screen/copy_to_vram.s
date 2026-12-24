/* copy_to_vram: CCE's 06029DC6-06029DE3
 * Copies r6 bytes from r4 to VDP2's memory at r5. */
    .global copy_to_vram
copy_to_vram:
    mov r4, r7
    mov.l .L_pool_06029E24, r3
    mov #0x0, r4
    mov r4, r2
    cmp/hs r6, r2
    bt/s .L_06029DE0
    or r3, r5
.L_06029DD4:
    mov.b @r7+, r2
    add #0x1, r4
    mov.b r2, @r5
    cmp/hs r6, r4
    bf/s .L_06029DD4
    add #0x1, r5
.L_06029DE0:
    rts
    nop
