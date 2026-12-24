/* FUN_0602D8FC: CCE's 0602D8FC-0602D92F
 * Nothing in the program leads here. */
    .global FUN_0602D8FC
FUN_0602D8FC:
    sts.l pr, @-r15
    mov.l .L_unused_clear_buckets_0602D954, r0
    jsr @r0
    nop
    mov.l .L_unused_vdp1_setup_two_player_0602D958, r0
    jsr @r0
    nop
    bsr FUN_0602D6D8
    nop
    mov.l .L_pool_0602D95C, r1
    mov.w .L_wpool_0602D94E, r0
    mov.w r0, @r1
    mov.l .L_pool_0602D960, r1
    mov.w r0, @r1
    mov.l .L_unused_render_setup_two_player_slave_0602D964, r4
    mov.l .L_pool_0602D968, r0
    jsr @r0
    nop
    mov.l .L_pool_0602D96C, r14
    ldc r14, gbr
    mov.w .L_wpool_0602D950, r0
    bsr unused_set_lens_ratio
    mov.w r0, @(140, gbr)
    lds.l @r15+, pr
    rts
    nop
