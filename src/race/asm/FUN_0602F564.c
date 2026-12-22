/* FUN_0602F564  0x0602F564-0x0602F5B1  (generated naked asm shim) */
int FUN_0602F564(void) asm {
        /* == Ultimate: title == */
    title_title_start:
        sts.l pr, @-r15
        mov.l .L_pool_title_tvmd_at, r1
    title_wait_vblank:
        mov.w @(4, r1), r0  /* TVSTAT */
        tst #8, r0
        bt title_wait_vblank  /* the demo's last frame whole */
        mov.w @r1, r0
        mov.w .L_wpool_title_k_7fff, r2
        and r2, r0
        mov.w r0, @r1  /* display off */
        mov.l .L_pool_title_stage_at, r4
        mov.l .L_pool_title_chars_to, r5
        mov.w .L_wpool_title_n_chars, r6
        bsr title_copy
        nop
        mov.l .L_pool_title_bg_to, r5
        mov.w .L_wpool_title_n_map, r6
        bsr title_copy
        nop
        mov.l .L_pool_title_logo_to, r5
        mov.w .L_wpool_title_n_map, r6
        bsr title_copy
        nop
        mov.l .L_pool_title_page1_to, r5  /* NBG3's second page blank */
        mov.w .L_wpool_title_n_map, r6
        mov #0, r0
    title_blank:
        dt r6
        mov.l r0, @r5
        bf/s title_blank
        add #4, r5
        mova .L_wpool_title_regs, r0
        bsr title_set_regs
        mov r0, r4
        mov.l .L_pool_title_xfade_at, r1
        mov #0, r0
        mov.b r0, @r1  /* no crossfade: the attract goes straight to its still title */
        mov.l .L_pool_title_still_at, r1
        mov #1, r0
        mov.b r0, @r1  /* the race stops drawing, as for CCE's still title, */
        mov.l .L_pool_title_vdp1_mode, r1  /* so VDP1 changes frames by itself, as there too */
}
