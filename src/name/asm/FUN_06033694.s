/* FUN_06033694: CCE's 06033694-060336C7
 * Nothing in the program leads here. */
    .global FUN_06033694
FUN_06033694:
    sts.l pr, @-r15
    mov.l .L_clear_buckets_060336EC, r0
    jsr @r0
    nop
    mov.l .L_vdp1_setup_two_player_060336F0, r0
    jsr @r0
    nop
    bsr FUN_06033470
    nop
    mov.l .L_pool_060336F4, r1
    mov.w .L_wpool_060336E6, r0
    mov.w r0, @r1
    mov.l .L_pool_060336F8, r1
    mov.w r0, @r1
    mov.l .L_render_setup_two_player_slave_060336FC, r4
    mov.l .L_pool_06033700, r0
    jsr @r0
    nop
    mov.l .L_pool_06033704, r14
    ldc r14, gbr
    mov.w .L_wpool_060336E8, r0
    bsr set_lens_ratio
    mov.w r0, @(140, gbr)
    lds.l @r15+, pr
    rts
    nop
