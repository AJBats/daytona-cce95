/* unused_vdp1_setup_one_player: CCE's 0603A772-0603A7A3
 * The first VDP1 commands of one player's view: the clip area and the picture's centre. */
    .global unused_vdp1_setup_one_player
unused_vdp1_setup_one_player:
    sts.l pr, @-r15
    mov.l .L_VDP1_IS_SPLIT_0603A7EC, r1
    mov #0x0, r0
    mov.l .L_pool_0603A7F0, r4
    bsr vdp1_whole_screen_command
    mov.b r0, @r1
    mov.w .L_wpool_0603A7E4, r0
    mov.w r0, @(0, r4)
    mov.w .L_wpool_0603A7E6, r0
    bsr unused_vdp1_last_commands
    mov.w r0, @(2, r4)
    mov.l .L_pool_0603A7F4, r4
    mov.l .L_DAT_0603A798_0603A7F8, r5
    bsr unused_vdp1_view_commands
    nop
    lds.l @r15+, pr
    rts
    nop
    nop
    .balign 4
DAT_0603A798:
    .byte 0x00, 0x00, 0x00, 0x00, 0x01, 0x5F, 0x00, 0xFF, 0x00, 0xB0, 0x00, 0x80
