/* clear_hud: CCE's 0602D37E-0602D391
 * Clears the HUD's two screen maps. */
    .global clear_hud
clear_hud:
    mov #0x1C, r6
    mov.l .L_pool_0602D48C, r4
    sts.l pr, @-r15
    bsr clear_tiles
    mov #0x40, r5
    mov.l .L_pool_0602D490, r4
    mov #0x1C, r6
    mov #0x40, r5
    bra clear_tiles
    lds.l @r15+, pr
