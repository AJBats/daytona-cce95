/* set_nbg1_maps: CCE's 06028E2E-06028E7B
 * Points NBG1 at the map pages r4 and r5. */
    .global set_nbg1_maps
set_nbg1_maps:
    mov #0x3F, r6
    mov.l .L_pool_06028E74, r3
    mov #0x1, r1
    mov.l .L_pool_06028E78, r2
    mov r4, r7
    shlr8 r7
    shlr2 r7
    shlr2 r7
    shlr r7
    and r6, r7
    shlr8 r5
    shlr2 r5
    shlr2 r5
    shlr r5
    and r6, r5
    shll8 r5
    mov r5, r6
    or r7, r6
    shlr16 r4
    mov.w r6, @r3
    shlr2 r4
    mov.w r6, @r2
    add #-0x8, r3
    shlr r4
    and r1, r4
    rts
    mov.w r4, @r3
.L_wpool_06028E64:
    .2byte 0x0FFF
.L_wpool_06028E66:
    .2byte 0x1000
.L_wpool_06028E68:
    .2byte 0x0080
    .2byte 0xFFFF
    .balign 4
.L_pool_06028E6C:
    .4byte VDP2_MPABN0
.L_pool_06028E70:
    .4byte VDP2_MPCDN0
.L_pool_06028E74:
    .4byte VDP2_MPABN1
.L_pool_06028E78:
    .4byte VDP2_MPCDN1
