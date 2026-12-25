/* wait_vblank_in: CCE's 060056F8-0600574B
 * Waits for the next VBlank to start. */
    .global wait_vblank_in
wait_vblank_in:
    mov.l .L_vblank_in_wait_06005718, r4
    mov #0x1, r3
    mov.b r3, @r4
    mov #0x0, r2
    ldc r2, sr
.L_06005702:
    mov.b @r4, r0
    tst r0, r0
    bf .L_06005702
    rts
    nop
.L_wpool_0600570C:
    .2byte 0xFF7C
.L_wpool_0600570E:
    .2byte 0x00F0
    .balign 4
.L_set_vdp1_vblank_erase_06005710:
    .ifdef VDP1_LATE
    .4byte vdp1_late  /* make disc PROBE=1 */
    .else
    .4byte set_vdp1_vblank_erase
    .endif
.L_pool_06005714:
    .4byte SYS_SETSCUIM
.L_vblank_in_wait_06005718:
    .4byte vblank_in_wait
.L_watch_cd_drive_0600571C:
    .4byte watch_cd_drive
.L_vblank_out_mode_06005720:
    .4byte vblank_out_mode
.L_frame_shown_06005724:
    .4byte frame_shown
.L_change_vdp1_frame_06005728:
    .4byte change_vdp1_frame
.L_vblank_out_wait_0600572C:
    .4byte vblank_out_wait
.L_ticks_06005730:
    .4byte ticks
.L_pads_off_06005734:
    .4byte pads_off
.L_ticks_per_frame_06005738:
    .4byte ticks_per_frame
    /* vblank_out's address of read_pads. The self-playing test and the bot put theirs here. */
    .global vblank_read_pads
vblank_read_pads:
    .4byte read_pads
.L_check_soft_reset_06005740:
    .4byte check_soft_reset
.L_link_mode_on_06005744:
    .4byte link_mode_on
.L_xband_vblank_06005748:
    .4byte xband_vblank
