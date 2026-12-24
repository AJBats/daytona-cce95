/* clear_vblank_routines: CCE's 06005876-060058B3
 * Empties vblank_routines. */
    .global clear_vblank_routines
clear_vblank_routines:
    mov.l .L_vblank_routines_060058A8, r5
    mov r5, r4
    mov r5, r6
    add #0x10, r6
    cmp/hs r6, r4
    bt/s .L_06005890
    mov #0x0, r5
.L_06005884:
    mov.l r5, @r4
    add #0x4, r4
    mov.l r5, @r4
    add #0x4, r4
    cmp/hs r6, r4
    bf .L_06005884
.L_06005890:
    rts
    nop
    .balign 4
.L_vblank_out_wait_06005894:
    .4byte vblank_out_wait
.L_vblank_in_wait_06005898:
    .4byte vblank_in_wait
.L_ticks_per_frame_0600589C:
    .4byte ticks_per_frame
.L_ticks_060058A0:
    .4byte ticks
.L_vblank_routines_on_060058A4:
    .4byte vblank_routines_on
.L_vblank_routines_060058A8:
    .4byte vblank_routines
.L_call_r5_060058AC:
    .4byte call_r5
.L_frame_ready_060058B0:
    .4byte frame_ready
