/* vdp1_setup_two_player: CCE's 06035AFC-06035B5F
 * Writes the VDP1 commands that begin and end every frame of a split-screen race. */
    .global vdp1_setup_two_player
vdp1_setup_two_player:
    sts.l pr, @-r15
    mov.l .L_VDP1_IS_SPLIT_06035B44, r1
    mov #0x1, r0
    mov.l .L_pool_06035B48, r4
    bsr vdp1_whole_screen_command
    mov.b r0, @r1
    mov.w .L_wpool_06035B3E, r2
    mov.w .L_wpool_06035B40, r3
    bsr vdp1_begin_commands
    nop
    mov.w .L_wpool_06035B3C, r0
    mov.w r0, @(0, r4)
    mov r2, r0
    mov.w r0, @(2, r4)
    add #0x20, r4
    mov.w .L_wpool_06035B3C, r0
    mov.w r0, @(0, r4)
    mov r3, r0
    mov.w r0, @(2, r4)
    bsr vdp1_last_commands
    nop
    mov.l .L_pool_06035B4C, r4
    mov.l .L_DAT_06035B60_06035B54, r5
    bsr vdp1_view_commands
    nop
    mov.l .L_pool_06035B58, r4
    mov.l .L_DAT_06035B6C_06035B5C, r5
    bsr vdp1_view_commands
    nop
    lds.l @r15+, pr
    rts
    nop
.L_wpool_06035B3C:
    .2byte 0x6000
.L_wpool_06035B3E:
    .2byte 0x01A0
.L_wpool_06035B40:
    .2byte 0x01C0
    .2byte 0x0000
    .balign 4
.L_VDP1_IS_SPLIT_06035B44:
    .4byte VDP1_IS_SPLIT
.L_pool_06035B48:
    .4byte COMMANDS
.L_pool_06035B4C:
    .4byte COMMANDS_VIEW_1
.L_DAT_06035AF0_06035B50:
    .4byte DAT_06035AF0
.L_DAT_06035B60_06035B54:
    .4byte DAT_06035B60
.L_pool_06035B58:
    .4byte COMMANDS_VIEW_2
.L_DAT_06035B6C_06035B5C:
    .4byte DAT_06035B6C
