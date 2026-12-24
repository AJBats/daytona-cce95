/* scroll_vblank: CCE's 06028E4E-06028E59
 * VBlank routine: scrolls NBG1, the laps' layer, to laps_scroll. */
    .global scroll_vblank
scroll_vblank:
    mov.l .L_pool_06028EFC, r5
    mov.l .L_laps_scroll_06028F00, r4
    mov.l @r5, r5
    mov.l .L_set_nbg1_scroll_06028F04, r3
    jmp @r3
    mov.l @r4, r4
