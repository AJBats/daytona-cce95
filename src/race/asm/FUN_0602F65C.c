/* FUN_0602F65C  0x0602F65C-0x0602F7BF  (generated naked asm shim) */
int FUN_0602F65C(void) asm {
        sub r2, r0  /* the slide: 336 - 16 t */
    title_vbl_shake:
        mov #63, r2
        cmp/ge r2, r1
        bt/s title_vbl_x
        mov #0, r0  /* settled */
        mov #31, r2
        cmp/ge r2, r1
        bf title_vbl_kick
        mov r1, r0
        and #1, r0
        bra title_vbl_x
        neg r0, r0  /* t = 31-61: -1 on odd frames */
    title_vbl_kick:
        mova .L_wpool_title_shake, r0
        mov r1, r2
        add #-22, r2
        mov.b @(r0, r2), r0
    title_vbl_x:
        mov.l .L_pool_title_scxn2_at, r3
        mov.w r0, @(4, r3)  /* NBG3 X */
        mov #0, r0
        mov.w r0, @r3  /* NBG2 X, Y and NBG3 Y stay 0 */
        mov.w r0, @(2, r3)
        mov.w r0, @(6, r3)
        mov #64, r0
        cmp/ge r0, r1
        bf title_vbl_end
        mov r1, r0
        add #-63, r0
        tst #4, r0
        movt r2  /* 1: PRESS START shown */
        mov.b @(2, r4), r0
        cmp/eq r2, r0
        bt title_vbl_end
        mov r2, r0
        mov.b r0, @(2, r4)
        mov.l .L_pool_title_ps_cells, r3
        mov.w .L_wpool_title_ps_first, r0
        tst r2, r2
        bf title_vbl_ps
        mov #0, r0  /* hidden: blank cells */
    title_vbl_ps:
        mov #22, r4
    title_vbl_row23:
        mov.w r0, @r3
        add r2, r0
        dt r4
        bf/s title_vbl_row23
        add #2, r3
        add #84, r3  /* row 24, column 11 */
        mov #22, r4
    title_vbl_row24:
        mov.w r0, @r3
        add r2, r0
        dt r4
        bf/s title_vbl_row24
        add #2, r3
    title_vbl_end:
        mov.w .L_wpool_title_k_600, r0
        cmp/eq r0, r1
        bf title_vbl_done
        mov.l .L_pool_title_clofen_at, r3  /* the cut to black: colour offset -255 on */
        mov #127, r0  /* everything, as the fade engine's current */
        mov.w r0, @r3  /* offset, so CCE's fade out after the timeout */
        mov #0, r0  /* stays black */
        mov.w r0, @(2, r3)
        mov.w .L_wpool_title_k_m255, r0
        mov.w r0, @(4, r3)
        mov.w r0, @(6, r3)
        mov.w r0, @(8, r3)
        mov.l .L_pool_title_fade_cur, r3
        mov.w r0, @r3
        mov.w r0, @(2, r3)
        mov.w r0, @(4, r3)
    title_vbl_done:
        mov.l @r15+, r4
        mov.l @r15+, r3
        mov.l @r15+, r2
        mov.l @r15+, r1
        mova .L_wpool_title_vars, r0
        mov.l @(4, r0), r0
        jmp @r0
        mov.l @r15+, r0
    .L_pool_title_tvmd_at:
        .4byte 0x25F80000
    .L_pool_title_stage_at:
        .4byte 0x25E40040
    .L_pool_title_chars_to:
        .4byte 0x25E00000
    .L_pool_title_bg_to:
        .4byte 0x25E5E000
    .L_pool_title_logo_to:
        .4byte 0x25E7C000
    .L_pool_title_page1_to:
        .4byte 0x25E7E000
    .L_pool_title_xfade_at:
        .4byte 0x060520D8
    .L_pool_title_still_at:
        .4byte 0x06051619
    .L_pool_title_vec_at:
        .4byte 0x06000100
    .L_pool_title_vbl_at:
        .4byte title_title_vbl
    .L_pool_title_demo_vbl_at:
        .4byte attract_demo_vbl  /* patches/attract.s's demo_vbl; its saved handler at +24 */
    .L_pool_title_scxn2_at:
        .4byte 0x25F80090
    .L_pool_title_ps_cells:
        .4byte 0x25E7CB96  /* NBG3 row 23, column 11 */
    .L_pool_title_clofen_at:
        .4byte 0x25F80110
    .L_pool_title_fade_cur:
        .4byte 0x06051F58
    .L_pool_title_vdp1_mode:
        .4byte 0x06005530
    .L_pool_title_teardown_at:
        .4byte FUN_0602E732
    .L_wpool_title_k_8000:
        .2byte 0x8000
    .L_wpool_title_k_336:
        .2byte 0x0150
    .L_wpool_title_ps_first:
        .2byte 0x522C  /* palette 5, char 556 */
    .L_wpool_title_k_600:
        .2byte 0x0258
    .L_wpool_title_k_m255:
        .2byte 0xFF01
        nop  /* align */
        /* VDP2 as DUSA's title: NBG2 and NBG3 only, 16-colour 8x8 cells, chars in */
        /* bank A0, maps in B0 (NBG2) and B1 (NBG3), DUSA's VRAM cycle patterns, */
        /* palettes 48-63, no sprites, colour offset on (0) for CCE's fade out. The */
        /* registers left out are already as DUSA's title has them in CCE's race. */
    .L_wpool_title_regs:
        .2byte 0x0010  /* CYCA0L-CYCB1U */
        .2byte 0x67FF
        .2byte 0x0012
        .2byte 0xFFFF
        .2byte 0x0014
        .2byte 0xFFFF
        .2byte 0x0016
        .2byte 0xFF45
        .2byte 0x0018
        .2byte 0xD012
        .2byte 0x001A
        .2byte 0xFFFF
        .2byte 0x001C
        .2byte 0xFFF3
        .2byte 0x001E
        .2byte 0xFFFF
        .2byte 0x0020  /* BGON: NBG2, NBG3 */
        .2byte 0x000C
        .2byte 0x0034  /* PNCN2: 1-word names, 12-bit chars, palette + 48 */
        .2byte 0xC060
        .2byte 0x0036  /* PNCN3 */
        .2byte 0xC060
        .2byte 0x003A  /* PLSZ: NBG3 2 x 1 pages */
        .2byte 0x0040
        .2byte 0x0048  /* MPABN2, MPCDN2: 0x5E000 */
        .2byte 0x2F2F
        .2byte 0x004A
        .2byte 0x2F2F
        .2byte 0x004C  /* MPABN3, MPCDN3: 0x7C000 */
        .2byte 0x3E3E
        .2byte 0x004E
        .2byte 0x3E3E
        .2byte 0x0094  /* SCXN3 */
        .2byte 0x0150
        .2byte 0x00F0  /* PRISA: sprites hidden */
        .2byte 0x0000
        .2byte 0x00F8  /* PRINA: NBG0, NBG1 hidden */
        .2byte 0x0000
        .2byte 0x00FA  /* PRINB: NBG2 6, NBG3 7 */
        .2byte 0x0706
        .2byte 0x0110  /* CLOFEN */
        .2byte 0x007F
        .2byte 0xFFFF
        nop  /* align */
    .L_wpool_title_race_regs:
        .2byte 0x003A  /* PLSZ */
        .2byte 0x0000
        .2byte 0x0034  /* PNCN2 */
        .2byte 0xC044
        .2byte 0x0048  /* MPABN2, MPCDN2 */
        .2byte 0x3535
        .2byte 0x004A
        .2byte 0x3535
        .2byte 0x00F0  /* PRISA */
        .2byte 0x0604
        .2byte 0xFFFF
        nop  /* align */
    .L_wpool_title_shake:  /* NBG3 X at t = 22-30 */
        .2byte 0x00F8
        .2byte 0x08FC
        .2byte 0x04FE
        .2byte 0x02FF
        .2byte 0x0100
        .2byte 0x5530
}
