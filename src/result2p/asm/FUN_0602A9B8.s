/* FUN_0602A9B8: CCE's 0602A9B8-0602A9EB
 * Nothing in the program leads here. */
    .global FUN_0602A9B8
FUN_0602A9B8:
    sts.l pr, @-r15
    mov.l .L_unused_clear_buckets_0602AA10, r0
    jsr @r0
    nop
    mov.l .L_unused_vdp1_setup_two_player_0602AA14, r0
    jsr @r0
    nop
    bsr FUN_0602A794
    nop
    mov.l .L_DAT_0605781A_0602AA18, r1
    mov.w .L_wpool_0602AA0A, r0
    mov.w r0, @r1
    mov.l .L_DAT_06057C1A_0602AA1C, r1
    mov.w r0, @r1
    mov.l .L_unused_render_setup_two_player_slave_0602AA20, r4
    mov.l .L_pool_0602AA24, r0
    jsr @r0
    nop
    mov.l .L_DAT_06057800_0602AA28, r14
    ldc r14, gbr
    mov.w .L_wpool_0602AA0C, r0
    bsr unused_set_lens_ratio
    mov.w r0, @(140, gbr)
    lds.l @r15+, pr
    rts
    nop
