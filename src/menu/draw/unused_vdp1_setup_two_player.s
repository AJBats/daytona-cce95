/* unused_vdp1_setup_two_player: CCE's 0603A7A4-0603A807
 * Writes the VDP1 commands that begin and end every frame of a split-screen race. */
    .global unused_vdp1_setup_two_player
unused_vdp1_setup_two_player:
    sts.l pr, @-r15
    mov.l .L_VDP1_IS_SPLIT_0603A7EC, r1
    mov #0x1, r0
    mov.l .L_pool_0603A7F0, r4
    bsr vdp1_whole_screen_command
    mov.b r0, @r1
    mov.w .L_wpool_0603A7E6, r2
    mov.w .L_wpool_0603A7E8, r3
    bsr vdp1_begin_commands
    nop
    mov.w .L_wpool_0603A7E4, r0
    mov.w r0, @(0, r4)
    mov r2, r0
    mov.w r0, @(2, r4)
    add #0x20, r4
    mov.w .L_wpool_0603A7E4, r0
    mov.w r0, @(0, r4)
    mov r3, r0
    mov.w r0, @(2, r4)
    bsr unused_vdp1_last_commands
    nop
    mov.l .L_pool_0603A7F4, r4
    mov.l .L_DAT_0603A808_0603A7FC, r5
    bsr unused_vdp1_view_commands
    nop
    mov.l .L_pool_0603A800, r4
    mov.l .L_DAT_0603A814_0603A804, r5
    bsr unused_vdp1_view_commands
    nop
    lds.l @r15+, pr
    rts
    nop
.L_wpool_0603A7E4:
    .2byte 0x6000
.L_wpool_0603A7E6:
    .2byte 0x01A0
.L_wpool_0603A7E8:
    .2byte 0x01C0
    .2byte 0x0000
    .balign 4
.L_VDP1_IS_SPLIT_0603A7EC:
    .4byte VDP1_IS_SPLIT
.L_pool_0603A7F0:
    .4byte COMMANDS
.L_pool_0603A7F4:
    .4byte COMMANDS_VIEW_1
.L_DAT_0603A798_0603A7F8:
    .4byte DAT_0603A798
.L_DAT_0603A808_0603A7FC:
    .4byte DAT_0603A808
.L_pool_0603A800:
    .4byte COMMANDS_VIEW_2
.L_DAT_0603A814_0603A804:
    .4byte DAT_0603A814
