/* set_nbg3_scroll: CCE's 06029E0E-06029E47
 * The same code as the name program's set_nbg3_scroll.
 * Nothing in the program leads here. */
    .global set_nbg3_scroll
set_nbg3_scroll:
    mov.w .L_wpool_06029E22, r6
    mov.l .L_pool_06029E40, r3
    and r6, r5
    mov.l .L_pool_06029E44, r2
    and r6, r4
    mov.w r4, @r3
    rts
    mov.w r5, @r2
.L_wpool_06029E1E:
    .2byte 0x0FFF
.L_wpool_06029E20:
    .2byte 0x1000
.L_wpool_06029E22:
    .2byte 0x07FF
    .balign 4
.L_pool_06029E24:
    .4byte VDP2_VRAM
.L_pool_06029E28:
    .4byte VDP2_SCXIN0
.L_pool_06029E2C:
    .4byte VDP2_SCYIN0
.L_pool_06029E30:
    .4byte VDP2_SCXIN1
.L_pool_06029E34:
    .4byte VDP2_SCYIN1
.L_pool_06029E38:
    .4byte VDP2_SCXN2
.L_pool_06029E3C:
    .4byte VDP2_SCYN2
.L_pool_06029E40:
    .4byte VDP2_SCXN3
.L_pool_06029E44:
    .4byte VDP2_SCYN3
