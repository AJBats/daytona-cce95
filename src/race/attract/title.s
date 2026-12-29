/* title: ours, not in CCE
 * DUSA's title screen after the attract. */

    .balign 4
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
    mov.l @r2, r3  /* the demo's frame counter (attract): */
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
title_vbl_slide:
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
    .balign 4
.L_pool_title_tvmd_at:
    .4byte VDP2_TVMD
.L_pool_title_stage_at:
    .4byte HOOD_LINES + 0x840
.L_pool_title_chars_to:
    .4byte VDP2_VRAM
.L_pool_title_bg_to:
    .4byte TITLE_CHARS_2
.L_pool_title_logo_to:
    .4byte TITLE_SCREEN_1
.L_pool_title_page1_to:
    .4byte TITLE_SCREEN_2
.L_pool_title_xfade_at:
    .4byte TITLE_FADE
.L_pool_title_still_at:
    .4byte RACE_DRAW_OFF
.L_pool_title_vec_at:
    .4byte VBLANK_IN_VECTOR
.L_pool_title_vbl_at:
    .4byte title_title_vbl
.L_pool_title_demo_vbl_at:
    .4byte attract_demo_vbl  /* attract's demo_vbl; its saved handler at +24 */
.L_pool_title_scxn2_at:
    .4byte VDP2_SCXN2
.L_pool_title_ps_cells:
    .4byte TITLE_SCREEN_1 + 0xB96  /* NBG3 row 23, column 11 */
.L_pool_title_clofen_at:
    .4byte VDP2_CLOFEN
.L_pool_title_fade_cur:
    .4byte FADE_OFFSETS
.L_pool_title_vdp1_mode:
    .4byte main_set_frame_rate
.L_pool_title_teardown_at:
    .4byte unused_clear_screens_call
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
    /* == Ultimate: title == */
title_title_tick:
    mov.w .L_wpool_title_k_600b, r2
    mov.l .L_pool_title_course_at, r0
    mov.b @r0, r0
    cmp/eq #2, r0
    bf title_tick_limit
    mov.l .L_pool_title_choice_at, r0
    mov.b @r0, r0
    tst r0, r0
    bf title_tick_limit
    mov.w .L_wpool_title_k_seaside, r0  /* Seaside Galaxy: DUSA's demo is 180 frames shorter, CCE's isn't */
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
    .balign 4
.L_wpool_title_vars:
    .2byte 0x0000  /* t */
    .2byte 0x0000  /* PRESS START shown (high byte) */
    .4byte 0x00000000  /* CCE's VBlank-IN handler */
    .balign 4
.L_pool_title_course_at:
    .4byte COURSE
.L_pool_title_choice_at:
    .4byte SHARED_ATTRACT
.L_pool_title_cut_at:
    .4byte .L_wpool_title_k_600
.L_wpool_title_k_600b:
    .2byte 0x0258
.L_wpool_title_k_seaside:
    .2byte 0x00B4
    .balign 4
