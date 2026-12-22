/* FUN_0602F5B2  0x0602F5B2-0x0602F65B  (generated naked asm shim) */
int FUN_0602F5B2(void) asm {
        jsr @r1
        mov #0, r4
        mova .L_wpool_title_vars, r0
        mov r0, r2
        mov #-4, r0
        mov.w r0, @r2  /* t */
        mov #0, r0
        mov.b r0, @(2, r2)  /* PRESS START hidden */
        mov.l .L_pool_title_vec_at, r1
        mov.l @r1, r0
        mov.l .L_pool_title_vbl_at, r3
        cmp/eq r3, r0
        bt title_hooked
        mov.l r0, @(4, r2)  /* CCE's VBlank-IN handler, chained to */
        mov.l r3, @r1
    title_hooked:
        lds.l @r15+, pr
        rts
        nop
    title_copy:
        mov.l @r4+, r0
        dt r6
        mov.l r0, @r5
        bf/s title_copy
        add #4, r5
        rts
        nop
    title_set_regs:  /* r4: VDP2 (register offset, value) words, -1 ends */
        mov.l .L_pool_title_tvmd_at, r5
    title_set_reg:
        mov.w @r4+, r1
        cmp/pz r1
        bf title_set_done
        mov.w @r4+, r2
        mov r1, r0
        bra title_set_reg
        mov.w r2, @(r0, r5)
    title_set_done:
        rts
        nop
        /* The race's teardown (its call to 0602E732, made once the fade to black is */
        /* over): the race's values in the registers CCE's own title leaves alone, */
        /* as the screens after it take them as the race left them (the attract's */
        /* opening hides sprites too, src/attract.c); and with the title up, CCE's */
        /* VBlank-IN handler back */
    title_title_leave:
        sts.l pr, @-r15
        mova .L_wpool_title_race_regs, r0
        bsr title_set_regs
        mov r0, r4
        mov.l .L_pool_title_vec_at, r2
        mov.l @r2, r3
        mov.l .L_pool_title_vbl_at, r0
        cmp/eq r0, r3
        bf title_leave_done
        mova .L_wpool_title_vars, r0
        mov.l @(4, r0), r1
        mov.l r1, @r2
    title_leave_done:
        mov.l @r2, r3  /* the demo's frame counter (patches/attract.s): */
        mov.l .L_pool_title_demo_vbl_at, r0  /* the handler it replaced back */
        cmp/eq r0, r3
        bf title_leave_out
        mov.l @(24, r0), r1
        mov.l r1, @r2
    title_leave_out:
        lds.l @r15+, pr
        mov.l .L_pool_title_teardown_at, r0
        jmp @r0
        nop
    .L_wpool_title_k_7fff:
        .2byte 0x7FFF
    .L_wpool_title_n_chars:
        .2byte 0x12C0  /* 600 chars, in longs */
    .L_wpool_title_n_map:
        .2byte 0x0380  /* 28 rows of 64 cells, in longs */
        /* VBlank-IN: one frame of the title, then CCE's handler */
    title_title_vbl:
        mov.l r0, @-r15
        mov.l r1, @-r15
        mov.l r2, @-r15
        mov.l r3, @-r15
        mov.l r4, @-r15
        mova .L_wpool_title_vars, r0
        mov r0, r4
        mov.w @r4, r1
        add #1, r1
        mov.w r1, @r4  /* t */
        cmp/pz r1
        bf title_vbl_done  /* black */
        mov.l .L_pool_title_tvmd_at, r3
        mov.w @r3, r0
        mov.w .L_wpool_title_k_8000, r2
        or r2, r0
        mov.w r0, @r3  /* display on */
        mov #22, r0
        cmp/ge r0, r1
        bt title_vbl_shake
        mov r1, r2
        shll2 r2
        shll2 r2
        mov.w .L_wpool_title_k_336, r0
        bra title_vbl_x
}
