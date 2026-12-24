/* wait_frame: CCE's 06005760-0600578F
 * Waits for a whole VBlank, then until the frame has had its ticks (ticks_per_frame). */
    .global wait_frame
wait_frame:
    mov.l .L_vblank_in_wait_06005898, r4
    mov #0x0, r3
    mov #0x1, r5
    mov.b r5, @r4
    ldc r3, sr
.L_0600576A:
    mov.b @r4, r0
    tst r0, r0
    bf .L_0600576A
    mov.l .L_vblank_out_wait_06005894, r4
    mov #0x0, r3
    mov.b r5, @r4
    ldc r3, sr
.L_06005778:
    mov.b @r4, r0
    tst r0, r0
    bf .L_06005778
    mov.l .L_ticks_per_frame_0600589C, r5
    mov.l .L_ticks_060058A0, r4
.L_06005782:
    mov.w @r4, r2
    mov.w @r5, r3
    cmp/hs r3, r2
    bf .L_06005782
    mov #0x0, r3
    rts
    mov.w r3, @r4
