/* set_nbg1_scroll: CCE's 06028564-06028573
 * Scrolls NBG1 to r4, r5. */
    .global set_nbg1_scroll
set_nbg1_scroll:
    mov.w .L_wpool_06028596, r6
    and r6, r4
    mov.l .L_pool_060285D0, r3
    and r6, r5
    mov.l .L_pool_060285D4, r2
    mov.w r4, @r3
    rts
    mov.w r5, @r2
.L_wpool_06028596:
    .2byte 0x07FF
    .balign 4
.L_pool_060285A8:
    .4byte VDP2_MPABN0
.L_pool_060285AC:
    .4byte VDP2_MPCDN0
.L_pool_060285B0:
    .4byte VDP2_MPABN1
.L_pool_060285B4:
    .4byte VDP2_MPCDN1
.L_pool_060285B8:
    .4byte VDP2_MPABN2
.L_pool_060285BC:
    .4byte VDP2_MPCDN2
.L_pool_060285C0:
    .4byte VDP2_MPABN3
.L_pool_060285C4:
    .4byte VDP2_MPCDN3
.L_pool_060285C8:
    .4byte VDP2_SCXIN0
.L_pool_060285CC:
    .4byte VDP2_SCYIN0
.L_pool_060285D0:
    .4byte VDP2_SCXIN1
.L_pool_060285D4:
    .4byte VDP2_SCYIN1
