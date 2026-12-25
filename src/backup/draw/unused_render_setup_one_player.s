/* unused_render_setup_one_player: CCE's 0602D6C8-0602D717
 * One player's view: clears the depth buckets and sets up VDP1's list and both CPUs' render
 * contexts (06057800 master, 06057C00 slave). */
    .global unused_render_setup_one_player
unused_render_setup_one_player:
    sts.l pr, @-r15
    mov.l .L_unused_clear_buckets_0602D6FC, r0
    jsr @r0
    nop
    mov.l .L_unused_vdp1_setup_one_player_0602D700, r0
    jsr @r0
    nop
    lds.l @r15+, pr
FUN_0602D6D8:
    sts.l pr, @-r15
    mov.l .L_DAT_0602D80C_0602D704, r4
    mov.l .L_pool_0602D708, r14
    bsr FUN_0602D72C
    nop
    mov.l .L_DAT_0602D74C_0602D70C, r4
    mov.l .L_pool_0602D710, r14
    bsr FUN_0602D72C
    nop
    mov.l .L_unused_fill_grey_gouraud_0602D714, r0
    jsr @r0
    nop
    bsr unused_facing_test_mirror
    mov #0x0, r4
    lds.l @r15+, pr
    rts
    nop
    .2byte 0x0000
    .balign 4
.L_unused_clear_buckets_0602D6FC:
    .4byte unused_clear_buckets
.L_unused_vdp1_setup_one_player_0602D700:
    .4byte unused_vdp1_setup_one_player
.L_DAT_0602D80C_0602D704:
    .4byte DAT_0602D80C
.L_pool_0602D708:
    .4byte RENDER_SLAVE
.L_DAT_0602D74C_0602D70C:
    .4byte DAT_0602D74C
.L_pool_0602D710:
    .4byte RENDER_MASTER
.L_unused_fill_grey_gouraud_0602D714:
    .4byte unused_fill_grey_gouraud
