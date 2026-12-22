/* FUN_06035624  0x06035624-0x0603574F  (generated naked asm shim) */
int FUN_06035624(void) asm {
        mov.l @(52, r0), r3
        mov #0xA, r2
        mov.l r10, @-r15
        cmp/ge r3, r2
        bt/s .L_0603563C
        mov #0x0, r9
        mov #0x0, r8
        bra .L_06035640
        nop
    .L_wpool_06035636:
        .2byte 0x00F4
    .L_wpool_06035638:
        /* == Ultimate: grip_filter == */
    .L_pool_grip_filter_grip_filter_at:
        .4byte grip_filter_grip_filter
    .L_0603563C:
        bra .L_06035748
        nop
    .L_06035640:
        /* == Ultimate: surfaces == */
        /* Surface grip: r4 = the axle's flags, r8 = sum, r9 = count (both 0 here); */
        /* 060356DA turns them into the mean. */
        mov #0x70, r6
        not r6, r6
        and r6, r4  /* CCE's roof and special-type bits: road */
        mov.w .L_wpool_surfaces_m_road, r6
        tst r6, r4
        not r6, r7
        bt/s surfaces_s_grass
        and r7, r4
        mov.w .L_wpool_surfaces_g_road, r6
        add r6, r8
        add #1, r9
    surfaces_s_grass:
        mov.w .L_wpool_surfaces_m_grass, r6
        tst r6, r4
        not r6, r7
        bt/s surfaces_s_apron
        and r7, r4
        mov.w .L_wpool_surfaces_g_grass, r6
        add r6, r8
        add #1, r9
    surfaces_s_apron:
        mov.w .L_wpool_surfaces_m_apron, r6
        tst r6, r4
        not r6, r7
        bt/s surfaces_s_dusa10
        and r7, r4
        mov.w .L_wpool_surfaces_g_apron, r6
        add r6, r8
        add #1, r9
    surfaces_s_dusa10:
        mov.w .L_wpool_surfaces_m_dusa10, r6
        tst r6, r4
        not r6, r7
        bt/s surfaces_s_dusa20
        and r7, r4
        mov.w .L_wpool_surfaces_g_dusa10, r6
        add r6, r8
        add #1, r9
    surfaces_s_dusa20:
        mov.w .L_wpool_surfaces_m_dusa20, r6
        tst r6, r4
        not r6, r7
        bt/s surfaces_s_other
        and r7, r4
        mov.w .L_wpool_surfaces_g_dusa20, r6
        add r6, r8
        add #1, r9
    surfaces_s_other:
        tst r4, r4
        bt surfaces_s_done
        mov.w .L_wpool_surfaces_g_other, r6
        add r6, r8
        add #1, r9
    surfaces_s_done:
        bra .L_060356DA
        nop
    .L_wpool_surfaces_surf_flags:
        .2byte 0x0080  /* 0 wall strip */
        .2byte 0x0001  /* 1 road */
        .2byte 0x0011  /* 2 road under a roof */
        .2byte 0x0004  /* 3 grass */
        .2byte 0x0002  /* 4 apron (CCE 0x0003) */
        .2byte 0x0001  /* 5 */
        .2byte 0x0001  /* 6 */
        .2byte 0x0001  /* 7 road (CCE's own courses) */
        .2byte 0x0008  /* 8 DUSA's 80 ground (CCE 0) */
        .2byte 0x0021  /* 9 CCE's own courses */
        .2byte 0x0041  /* 10 CCE's own courses */
        .2byte 0xFFFF  /* 11 */
        .2byte 0x0009  /* 12 DUSA's 09 and 41 road */
        .2byte 0x000C  /* 13 DUSA's 0C grass */
        .2byte 0x0100  /* 14 DUSA's 10 road */
        .2byte 0x0200  /* 15 DUSA's 20 road */
        .2byte 0x0012  /* 16 apron under a roof */
        .2byte 0x0014  /* 17 grass under a roof */
        .2byte 0x0018  /* 18 DUSA's 80 ground under a roof */
        .2byte 0x0019  /* 19 DUSA's 09 and 41 road under a roof */
        .2byte 0x001C  /* 20 DUSA's 0C grass under a roof */
        .2byte 0x0110  /* 21 DUSA's 10 road under a roof */
        .2byte 0x0210  /* 22 DUSA's 20 road under a roof */
        bt .L_060356DA
        mov.w .L_wpool_06035722, r6
        add r6, r8
        add #0x1, r9
    .L_060356DA:
        tst r9, r9
        bt/s .L_06035708
        mov #0x0, r4
        mov.l .L_pool_06035724, r2
        mov #0x1, r4
        cmp/eq r4, r9
        bt .L_0603572C
        shll r4
        cmp/eq r4, r9
        bt .L_06035734
        shll r4
        cmp/eq r4, r9
        bt .L_0603573E
        mov.l r0, @-r15
        mov r8, r1
        sts.l pr, @-r15
        mov.l .L_pool_06035728, r12
        jsr @r12
        mov r9, r0
        lds.l @r15+, pr
        mov.l @r15+, r0
        dmulu.l r1, r2
        sts macl, r4
    .L_06035708:
        rts
        mov.l @r15+, r10
    .L_wpool_0603570C:
        /* == Ultimate: surfaces == */
    .L_wpool_surfaces_m_road:
        .2byte 0x0001
    .L_wpool_surfaces_g_road:
        .2byte 0x00EE
    .L_wpool_surfaces_m_grass:
        .2byte 0x0004
    .L_wpool_surfaces_g_grass:
        .2byte 0x00B4  /* CCE 0x80 */
    .L_wpool_surfaces_m_apron:
        .2byte 0x0002
    .L_wpool_surfaces_g_apron:
        .2byte 0x00D2
    .L_wpool_surfaces_m_dusa10:
        .2byte 0x0100
    .L_wpool_surfaces_g_dusa10:
        .2byte 0x00F6
    .L_wpool_surfaces_m_dusa20:
        .2byte 0x0200
    .L_wpool_surfaces_g_dusa20:
        .2byte 0x00FA
        .2byte 0x0000
    .L_wpool_06035722:
    .L_wpool_surfaces_g_other:
        .2byte 0x0096
    .L_pool_06035724:
        .4byte 0x00000101
    .L_pool_06035728:
        .4byte FUN_06048160
    .L_0603572C:
        dmulu.l r8, r2
        sts macl, r4
        rts
        mov.l @r15+, r10
    .L_06035734:
        shlr r8
        dmulu.l r8, r2
        sts macl, r4
        rts
        mov.l @r15+, r10
    .L_0603573E:
        shlr2 r8
        dmulu.l r8, r2
        sts macl, r4
        rts
        mov.l @r15+, r10
    .L_06035748:
        mov #0x1, r4
        mov.l @r15+, r10
        rts
        shll16 r4
}
