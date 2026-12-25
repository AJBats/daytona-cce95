/* vdp1_setup_one_player: CCE's 06035ACA-06035AFB
 * The first VDP1 commands of one player's view: the clip area and the picture's centre. */
    .global vdp1_setup_one_player
vdp1_setup_one_player:
    sts.l pr, @-r15
    mov.l .L_VDP1_IS_SPLIT_06035B44, r1
    mov #0x0, r0
    mov.l .L_pool_06035B48, r4
    bsr vdp1_whole_screen_command
    mov.b r0, @r1
    mov.w .L_wpool_06035B3C, r0
    mov.w r0, @(0, r4)
    mov.w .L_wpool_06035B3E, r0
    bsr vdp1_last_commands
    mov.w r0, @(2, r4)
    mov.l .L_pool_06035B4C, r4
    mov.l .L_DAT_06035AF0_06035B50, r5
    bsr vdp1_view_commands
    nop
    lds.l @r15+, pr
    rts
    nop
    nop
    .balign 4
DAT_06035AF0:
    .byte 0x00, 0x00, 0x00, 0x00, 0x01, 0x5F, 0x00, 0xFF, 0x00, 0xB0, 0x00, 0x80
