/* unused_vdp1_setup_two_player: CCE's 0602FD64-0602FDC7
 * Writes the VDP1 commands that begin and end every frame of a split-screen race. */
    .global unused_vdp1_setup_two_player
unused_vdp1_setup_two_player:
    sts.l pr, @-r15
    mov.l .L_VDP1_IS_SPLIT_0602FDAC, r1
    mov #0x1, r0
    mov.l .L_pool_0602FDB0, r4
    bsr unused_vdp1_whole_screen_command
    mov.b r0, @r1
    mov.w .L_wpool_0602FDA6, r2
    mov.w .L_wpool_0602FDA8, r3
    bsr unused_vdp1_begin_commands
    nop
    mov.w .L_wpool_0602FDA4, r0
    mov.w r0, @(0, r4)
    mov r2, r0
    mov.w r0, @(2, r4)
    add #0x20, r4
    mov.w .L_wpool_0602FDA4, r0
    mov.w r0, @(0, r4)
    mov r3, r0
    mov.w r0, @(2, r4)
    bsr unused_vdp1_last_commands
    nop
    mov.l .L_pool_0602FDB4, r4
    mov.l .L_DAT_0602FDC8_0602FDBC, r5
    bsr unused_vdp1_view_commands
    nop
    mov.l .L_pool_0602FDC0, r4
    mov.l .L_DAT_0602FDD4_0602FDC4, r5
    bsr unused_vdp1_view_commands
    nop
    lds.l @r15+, pr
    rts
    nop
.L_wpool_0602FDA4:
    .2byte 0x6000
.L_wpool_0602FDA6:
    .2byte 0x01A0
.L_wpool_0602FDA8:
    .2byte 0x01C0
    .2byte 0x0000
    .balign 4
.L_VDP1_IS_SPLIT_0602FDAC:
    .4byte VDP1_IS_SPLIT
.L_pool_0602FDB0:
    .4byte COMMANDS
.L_pool_0602FDB4:
    .4byte COMMANDS_VIEW_1
.L_DAT_0602FD58_0602FDB8:
    .4byte DAT_0602FD58
.L_DAT_0602FDC8_0602FDBC:
    .4byte DAT_0602FDC8
.L_pool_0602FDC0:
    .4byte COMMANDS_VIEW_2
.L_DAT_0602FDD4_0602FDC4:
    .4byte DAT_0602FDD4
