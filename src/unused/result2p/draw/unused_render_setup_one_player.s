/* unused_render_setup_one_player: CCE's 0602A784-0602A7D3
 * One player's view: clears the depth buckets and sets up VDP1's list and both CPUs' render
 * contexts (06057800 master, 06057C00 slave). */
    .global unused_render_setup_one_player
unused_render_setup_one_player:
    sts.l pr, @-r15
    mov.l .L_unused_clear_buckets_0602A7B8, r0
    jsr @r0
    nop
    mov.l .L_unused_vdp1_setup_one_player_0602A7BC, r0
    jsr @r0
    nop
    lds.l @r15+, pr
FUN_0602A794:
    sts.l pr, @-r15
    mov.l .L_DAT_0602A8C8_0602A7C0, r4
    mov.l .L_DAT_06057C00_0602A7C4, r14
    bsr render_context_init
    nop
    mov.l .L_DAT_0602A808_0602A7C8, r4
    mov.l .L_DAT_06057800_0602A7CC, r14
    bsr render_context_init
    nop
    mov.l .L_unused_fill_grey_gouraud_0602A7D0, r0
    jsr @r0
    nop
    bsr unused_facing_test_mirror
    mov #0x0, r4
    lds.l @r15+, pr
    rts
    nop
    .2byte 0x0000
    .balign 4
.L_unused_clear_buckets_0602A7B8:
    .4byte unused_clear_buckets
.L_unused_vdp1_setup_one_player_0602A7BC:
    .4byte unused_vdp1_setup_one_player
.L_DAT_0602A8C8_0602A7C0:
    .4byte DAT_0602A8C8
.L_DAT_06057C00_0602A7C4:
    .4byte DAT_06057C00
.L_DAT_0602A808_0602A7C8:
    .4byte DAT_0602A808
.L_DAT_06057800_0602A7CC:
    .4byte DAT_06057800
.L_unused_fill_grey_gouraud_0602A7D0:
    .4byte unused_fill_grey_gouraud
