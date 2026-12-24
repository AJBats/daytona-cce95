/* clear_vdp1_screen: CCE's 06007274-060072C3
 * Writes a VDP1 list of one command: a polygon of colour 0, 160h x E0h. */
    .global clear_vdp1_screen
clear_vdp1_screen:
    mov.l .L_pool_060072BC, r4
    mov #0x4, r2
    mov.w .L_wpool_060072B6, r3
    mov #0x0, r5
    mov.w .L_wpool_060072B8, r6
    mov.w r2, @r4
    add #0x2, r4
    mov.w r5, @r4
    add #0x2, r4
    mov.w r3, @r4
    mov.l .L_pool_060072C0, r3
    add #0x2, r4
    mov.w r5, @r4
    add #0x6, r4
    mov.w r5, @r4
    add #0x2, r4
    mov.w r5, @r4
    add #0x2, r4
    mov.w r6, @r4
    add #0x2, r4
    mov.w r5, @r4
    add #0x2, r4
    mov.w r6, @r4
    add #0x2, r4
    add #-0x80, r6
    mov.w r6, @r4
    add #0x2, r4
    mov.w r5, @r4
    add #0x2, r4
    mov.w r6, @r4
    add #0x6, r4
    rts
    mov.w r3, @r4
.L_wpool_060072B6:
    .2byte 0x00C0
.L_wpool_060072B8:
    .2byte 0x0160
    .2byte 0xFFFF
    .balign 4
.L_pool_060072BC:
    .4byte 0x25C00000
.L_pool_060072C0:
    .4byte 0x00008000
