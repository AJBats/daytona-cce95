/* render_setup_one_player: CCE's 06033460-060334AF
 * One player's view: clears the depth buckets and sets up VDP1's list and both CPUs' render
 * contexts (06057800 master, 06057C00 slave). */
    .global render_setup_one_player
render_setup_one_player:
    sts.l pr, @-r15
    mov.l .L_clear_buckets_06033494, r0
    jsr @r0
    nop
    mov.l .L_vdp1_setup_one_player_06033498, r0
    jsr @r0
    nop
    lds.l @r15+, pr
FUN_06033470:
    sts.l pr, @-r15
    mov.l .L_DAT_060335A4_0603349C, r4
    mov.l .L_pool_060334A0, r14
    bsr render_context_init
    nop
    mov.l .L_DAT_060334E4_060334A4, r4
    mov.l .L_pool_060334A8, r14
    bsr render_context_init
    nop
    mov.l .L_fill_grey_gouraud_060334AC, r0
    jsr @r0
    nop
    bsr facing_test_mirror
    mov #0x0, r4
    lds.l @r15+, pr
    rts
    nop
    .2byte 0x0000
    .balign 4
.L_clear_buckets_06033494:
    .4byte clear_buckets
.L_vdp1_setup_one_player_06033498:
    .4byte vdp1_setup_one_player
.L_DAT_060335A4_0603349C:
    .4byte DAT_060335A4
.L_pool_060334A0:
    .4byte RENDER_SLAVE
.L_DAT_060334E4_060334A4:
    .4byte DAT_060334E4
.L_pool_060334A8:
    .4byte RENDER_MASTER
.L_fill_grey_gouraud_060334AC:
    .4byte fill_grey_gouraud
