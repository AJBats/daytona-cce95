/* vblank_in: CCE's 06005568-06005651
 * The interrupt at the start of VBlank: shows a finished frame, runs the VBlank routines, watches
 * the CD drive. */
    .global vblank_in
vblank_in:
    mov.l r14, @-r15
    stc sr, r14
    mov.l r7, @-r15
    mov.l r6, @-r15
    mov.l r5, @-r15
    mov.l r4, @-r15
    mov.l r3, @-r15
    mov.l r2, @-r15
    mov.l r1, @-r15
    mov.l r0, @-r15
    sts.l pr, @-r15
    mov.w .L_wpool_060055C4, r3
    or r14, r3
    ldc r3, sr
    mov.l .L_vblank_in_mode_060055F4, r2
    mov.b @r2, r0
    extu.b r0, r0
    cmp/eq #0x0, r0
    bt .L_06005624
    cmp/eq #0x1, r0
    bt .L_0600559A
    cmp/eq #0x2, r0
    bt .L_060055A8
    bra .L_06005624
    nop
.L_0600559A:
    mov.l .L_set_vdp1_vblank_erase_06005604, r2
    jsr @r2
    mov #0x1, r4
    bsr run_vblank_routines
    nop
    bra .L_06005624
    nop
.L_060055A8:
    mov.l .L_frame_shown_06005608, r4
    mov #0x1, r5
    mov.l .L_ticks_06005600, r1
    mov.w @r1, r3
    extu.w r3, r3
    cmp/ge r5, r3
    bf .L_06005610
    mov.l .L_frame_ready_0600560C, r3
    mov.b @r3, r0
    tst r0, r0
    bt .L_06005610
    bra .L_06005614
    mov.b r5, @r4
.L_wpool_060055C2:
    .2byte 0xFF7C
.L_wpool_060055C4:
    .2byte 0x00F0
    .2byte 0xFFFF
    .balign 4
.L_pads_off_060055C8:
    .4byte pads_off
.L_vblank_in_wait_060055CC:
    .4byte vblank_in_wait
.L_vblank_out_wait_060055D0:
    .4byte vblank_out_wait
.L_vblank_routines_on_060055D4:
    .4byte vblank_routines_on
.L_pool_060055D8:
    .4byte SYS_SETSCUIM
.L_pool_060055DC:
    .4byte SYS_SETSINT
.L_vblank_in_060055E0:
    .4byte vblank_in
.L_vblank_out_060055E4:
    .4byte vblank_out
.L_init_vdp1_list_060055E8:
    .4byte init_vdp1_list
.L_vblank_routines_060055EC:
    .4byte vblank_routines
.L_vblank_out_mode_060055F0:
    .4byte vblank_out_mode
.L_vblank_in_mode_060055F4:
    .4byte vblank_in_mode
.L_ticks_per_frame_060055F8:
    .4byte ticks_per_frame
.L_set_vdp1_mode_060055FC:
    .4byte set_vdp1_mode
.L_ticks_06005600:
    .4byte ticks
.L_set_vdp1_vblank_erase_06005604:
    .4byte set_vdp1_vblank_erase
.L_frame_shown_06005608:
    .4byte frame_shown
.L_frame_ready_0600560C:
    .4byte frame_ready
.L_06005610:
    mov #0x0, r3
    mov.b r3, @r4
.L_06005614:
    mov.b @r4, r0
    tst r0, r0
    bt .L_06005624
    mov.l .L_set_vdp1_vblank_erase_06005710, r3
    jsr @r3
    mov #0x1, r4
    bsr run_vblank_routines
    nop
.L_06005624:
    mov.l .L_pool_06005714, r3
    mov.l @r3, r2
    mov.w .L_wpool_0600570C, r4
    jsr @r2
    nop
    ldc r14, sr
    mov.l .L_vblank_in_wait_06005718, r3
    mov #0x0, r2
    mov.l .L_watch_cd_drive_0600571C, r1
    jsr @r1
    mov.b r2, @r3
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
