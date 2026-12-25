/* unused_vdp1_setup_one_player: CCE's 0602CDF2-0602CE23
 * The first VDP1 commands of one player's view: the clip area and the picture's centre. */
    .global unused_vdp1_setup_one_player
unused_vdp1_setup_one_player:
    sts.l pr, @-r15
    mov.l .L_pool_0602CE6C, r1
    mov #0x0, r0
    mov.l .L_pool_0602CE70, r4
    bsr unused_vdp1_first_commands
    mov.b r0, @r1
    mov.w .L_wpool_0602CE64, r0
    mov.w r0, @(0, r4)
    mov.w .L_wpool_0602CE66, r0
    bsr unused_vdp1_last_commands
    mov.w r0, @(2, r4)
    mov.l .L_pool_0602CE74, r4
    mov.l .L_DAT_0602CE18_0602CE78, r5
    bsr unused_vdp1_view_commands
    nop
    lds.l @r15+, pr
    rts
    nop
    nop
    .balign 4
DAT_0602CE18:
    .byte 0x00, 0x00, 0x00, 0x00, 0x01, 0x5F, 0x00, 0xDF, 0x00, 0xB0, 0x00, 0x70
