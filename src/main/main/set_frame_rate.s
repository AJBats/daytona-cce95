/* set_frame_rate: CCE's 06005530-06005567
 * r4 = 0: a frame each VBlank; 1: a frame each two. Resets the count of VBlanks. */
    .global set_frame_rate
set_frame_rate:
    mov.l r14, @-r15
    extu.b r4, r14
    sts.l pr, @-r15
    mov r14, r0
    mov.l .L_vblank_out_mode_060055F0, r7
    cmp/eq #0x0, r0
    mov.l .L_vblank_in_mode_060055F4, r6
    mov.l .L_ticks_per_frame_060055F8, r5
    bt .L_0600554A
    cmp/eq #0x1, r0
    bt .L_0600554E
    bra .L_06005556
    nop
.L_0600554A:
    bra .L_06005550
    mov #0x1, r4
.L_0600554E:
    mov #0x2, r4
.L_06005550:
    mov.b r4, @r6
    mov.b r4, @r7
    mov.w r4, @r5
.L_06005556:
    mov.l .L_set_vdp1_mode_060055FC, r3
    jsr @r3
    mov r14, r4
    mov.l .L_ticks_06005600, r3
    mov #0x0, r2
    mov.w r2, @r3
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
