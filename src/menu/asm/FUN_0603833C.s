/* FUN_0603833C: CCE's 0603833C-0603836F
 * Nothing in the program leads here. */
    .global FUN_0603833C
FUN_0603833C:
    sts.l pr, @-r15
    mov.l .L_unused_clear_buckets_06038394, r0
    jsr @r0
    nop
    mov.l .L_unused_vdp1_setup_two_player_06038398, r0
    jsr @r0
    nop
    bsr FUN_06038118
    nop
    mov.l .L_DAT_0605781A_0603839C, r1
    mov.w .L_wpool_0603838E, r0
    mov.w r0, @r1
    mov.l .L_FUN_06057C1A_060383A0, r1
    mov.w r0, @r1
    mov.l .L_unused_render_setup_two_player_slave_060383A4, r4
    mov.l .L_pool_060383A8, r0
    jsr @r0
    nop
    mov.l .L_DAT_06057800_060383AC, r14
    ldc r14, gbr
    mov.w .L_wpool_06038390, r0
    bsr set_lens_ratio
    mov.w r0, @(140, gbr)
    lds.l @r15+, pr
    rts
    nop
