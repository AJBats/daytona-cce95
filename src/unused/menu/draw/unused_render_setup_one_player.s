/* unused_render_setup_one_player: CCE's 06038108-06038157
 * One player's view: clears the depth buckets and sets up VDP1's list and both CPUs' render
 * contexts (06057800 master, 06057C00 slave). */
    .global unused_render_setup_one_player
unused_render_setup_one_player:
    sts.l pr, @-r15
    mov.l .L_unused_clear_buckets_0603813C, r0
    jsr @r0
    nop
    mov.l .L_unused_vdp1_setup_one_player_06038140, r0
    jsr @r0
    nop
    lds.l @r15+, pr
FUN_06038118:
    sts.l pr, @-r15
    mov.l .L_DAT_0603824C_06038144, r4
    mov.l .L_FUN_06057C00_06038148, r14
    bsr render_context_init
    nop
    mov.l .L_DAT_0603818C_0603814C, r4
    mov.l .L_DAT_06057800_06038150, r14
    bsr render_context_init
    nop
    mov.l .L_unused_fill_grey_gouraud_06038154, r0
    jsr @r0
    nop
    bsr unused_facing_test_mirror
    mov #0x0, r4
    lds.l @r15+, pr
    rts
    nop
    .2byte 0x0000
    .balign 4
.L_unused_clear_buckets_0603813C:
    .4byte unused_clear_buckets
.L_unused_vdp1_setup_one_player_06038140:
    .4byte unused_vdp1_setup_one_player
.L_DAT_0603824C_06038144:
    .4byte DAT_0603824C
.L_FUN_06057C00_06038148:
    .4byte FUN_06057C00
.L_DAT_0603818C_0603814C:
    .4byte DAT_0603818C
.L_DAT_06057800_06038150:
    .4byte DAT_06057800
.L_unused_fill_grey_gouraud_06038154:
    .4byte unused_fill_grey_gouraud
