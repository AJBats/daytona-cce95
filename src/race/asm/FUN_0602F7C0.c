/* FUN_0602F7C0  0x0602F7C0-0x0602F813  (generated naked asm shim) */
int FUN_0602F7C0(void) asm {
        /* == Ultimate: title == */
    title_title_tick:
        mov.w .L_wpool_title_k_600b, r2
        mov.l .L_pool_title_course_at, r0
        mov.b @r0, r0
        cmp/eq #2, r0
        bf title_tick_limit
        mov.w .L_wpool_title_k_seaside, r0  /* Seaside Galaxy: the demo is 180 frames shorter */
        add r0, r2
    title_tick_limit:
        mov.l .L_pool_title_cut_at, r0  /* title_vbl cuts to black at the same t */
        mov.w r2, @r0
        mova .L_wpool_title_vars, r0
        mov.w @r0, r1
        cmp/ge r2, r1
        bf title_tick_ret
        tst r14, r14  /* r14: the attract's answer (2: Start) */
        bf title_tick_ret
        mov #1, r14  /* the title's time is up */
    title_tick_ret:
        rts
        nop
    .L_wpool_title_vars:
        .2byte 0x0000  /* t */
        .2byte 0x0000  /* PRESS START shown (high byte) */
        .4byte 0x00000000  /* CCE's VBlank-IN handler */
    .L_pool_title_course_at:
        .4byte 0x06054920
    .L_pool_title_cut_at:
        .4byte .L_wpool_title_k_600
    .L_wpool_title_k_600b:
        .2byte 0x0258
    .L_wpool_title_k_seaside:
        .2byte 0x00B4
        mov.b @r4, r3
        cmp/pl r3
        bt .L_0602F80E
        mov #0x1, r3
        mov.l .L_pool_0602F8C0, r4
        mov #0x4, r6
        mov.l .L_pool_0602F8CC, r2
        mov.b r3, @r5
        mov #0x1E, r5
        jmp @r2
        lds.l @r15+, pr
    .L_0602F80E:
        lds.l @r15+, pr
        rts
        nop
}
