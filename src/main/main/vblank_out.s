/* vblank_out: CCE's 06005652-060056F7
 * The interrupt at the end of VBlank: counts the ticks, reads the pads, looks for a soft reset,
 * keeps the modem running. */
    .global vblank_out
vblank_out:
    mov.l r14, @-r15
    mov.l r7, @-r15
    stc sr, r14
    mov.l r6, @-r15
    mov.l r5, @-r15
    mov.l r4, @-r15
    mov.l r3, @-r15
    mov.l r2, @-r15
    mov.l r1, @-r15
    mov.l r0, @-r15
    sts.l pr, @-r15
    mov.w .L_wpool_0600570E, r3
    or r14, r3
    ldc r3, sr
    mov.l .L_vblank_out_mode_06005720, r2
    mov.b @r2, r0
    extu.b r0, r0
    cmp/eq #0x0, r0
    bt .L_06005698
    cmp/eq #0x1, r0
    bt .L_06005698
    cmp/eq #0x2, r0
    bt .L_06005684
    bra .L_06005698
    nop
.L_06005684:
    mov.l .L_frame_shown_06005724, r1
    mov.b @r1, r3
    tst r3, r3
    bt .L_06005698
    mov.l .L_set_vdp1_vblank_erase_06005710, r3
    jsr @r3
    mov #0x0, r4
    mov.l .L_change_vdp1_frame_06005728, r2
    jsr @r2
    nop
.L_06005698:
    mov.l .L_vblank_out_wait_0600572C, r3
    mov #0x0, r2
    mov.l .L_ticks_06005730, r4
    mov.b r2, @r3
    mov.w @r4, r2
    add #0x1, r2
    mov.w r2, @r4
    mov.l .L_pads_off_06005734, r1
    mov.b @r1, r0
    extu.b r0, r0
    tst #0x1, r0
    bt .L_060056C6
    mov.w @r4, r2
    mov.l .L_ticks_per_frame_06005738, r3
    mov.w @r3, r0
    cmp/hs r0, r2
    bf .L_060056C6
    mov.l .L_read_pads_0600573C, r3
    jsr @r3
    nop
    mov.l .L_check_soft_reset_06005740, r2
    jsr @r2
    nop
.L_060056C6:
    mov.l .L_pool_06005714, r2
    mov.w .L_wpool_0600570C, r4
    mov.l @r2, r3
    jsr @r3
    nop
    ldc r14, sr
    mov.l .L_link_mode_on_06005744, r3
    mov.b @r3, r0
    tst r0, r0
    bt .L_060056E0
    mov.l .L_xband_vblank_06005748, r2
    jsr @r2
    nop
.L_060056E0:
    lds.l @r15+, pr
    mov.l @r15+, r0
    mov.l @r15+, r1
    mov.l @r15+, r2
    mov.l @r15+, r3
    mov.l @r15+, r4
    mov.l @r15+, r5
    mov.l @r15+, r6
    mov.l @r15+, r7
    mov.l @r15+, r14
    rte
    nop
