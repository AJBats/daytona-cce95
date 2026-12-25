/* unused_vdp1_setup_two_player: CCE's 0602CE24-0602CE87
 * Writes the VDP1 commands that begin and end every frame of a split-screen race. */
    .global unused_vdp1_setup_two_player
unused_vdp1_setup_two_player:
    sts.l pr, @-r15
    mov.l .L_pool_0602CE6C, r1
    mov #0x1, r0
    mov.l .L_pool_0602CE70, r4
    bsr unused_vdp1_first_commands
    mov.b r0, @r1
    mov.w .L_wpool_0602CE66, r2
    mov.w .L_wpool_0602CE68, r3
    bsr unused_vdp1_split_commands
    nop
    mov.w .L_wpool_0602CE64, r0
    mov.w r0, @(0, r4)
    mov r2, r0
    mov.w r0, @(2, r4)
    add #0x20, r4
    mov.w .L_wpool_0602CE64, r0
    mov.w r0, @(0, r4)
    mov r3, r0
    mov.w r0, @(2, r4)
    bsr unused_vdp1_last_commands
    nop
    mov.l .L_pool_0602CE74, r4
    mov.l .L_DAT_0602CE88_0602CE7C, r5
    bsr unused_vdp1_view_commands
    nop
    mov.l .L_pool_0602CE80, r4
    mov.l .L_DAT_0602CE94_0602CE84, r5
    bsr unused_vdp1_view_commands
    nop
    lds.l @r15+, pr
    rts
    nop
.L_wpool_0602CE64:
    .2byte 0x6000
.L_wpool_0602CE66:
    .2byte 0x01A0
.L_wpool_0602CE68:
    .2byte 0x01C0
    .2byte 0x0000
    .balign 4
.L_pool_0602CE6C:
    .4byte LIB_TWO_VIEWS
.L_pool_0602CE70:
    .4byte COMMANDS
.L_pool_0602CE74:
    .4byte COMMANDS_VIEW_1
.L_DAT_0602CE18_0602CE78:
    .4byte DAT_0602CE18
.L_DAT_0602CE88_0602CE7C:
    .4byte DAT_0602CE88
.L_pool_0602CE80:
    .4byte COMMANDS_VIEW_2
.L_DAT_0602CE94_0602CE84:
    .4byte DAT_0602CE94
