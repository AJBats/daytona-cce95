/* vdp1_late: ours, not in CCE
 * Test build only (make disc PROBE=1): the picture turns red while the frame on screen was cut
 * short because VDP1 hadn't finished drawing it. vblank_in calls it in set_vdp1_vblank_erase's
 * place, and it goes on there. patches/probe/vdp1_late.s is the same for CCE's own disc.
 *
 * In races (the kernel's frame mode 2) the VBlank-IN handler (06005568) takes
 * a ready list once a vertical blank has gone by: it turns VBlank erase on
 * (set_vdp1_vblank_erase with r4 = 1), and a VBlank task copies the list over VDP1's
 * command table (06047B90); the VBlank-OUT after that changes frames. A list
 * VDP1 is still drawing at the copy goes on with the new list's commands and
 * is stopped at the change: that frame goes out cut short (docs/performance.md).
 * So at the handler's call of set_vdp1_vblank_erase with r4 = 1, before the copy, this reads
 * EDSR's CEF: clear, VDP1 hasn't finished, and the frame it's drawing (the one
 * on screen from the change) gets +255 red in the colour offsets: B for the
 * sprite layer (VDP1's 3D, CLOFSL 0x40) and A for NBG1, both enabled in races
 * (CLOFEN 0x42) at 0 in a day race. The next list finished in time puts them
 * back to 0. Day races only: dusk and night keep their tint in those
 * registers. It counts them too, at count (vdp1_late_count), for the debugger.
 *
 * (The first version read BEF at the change, and missed most: after the copy
 * VDP1 often runs to the new list's end before the change and reports done.)
 */
    .global vdp1_late
vdp1_late:
    mov    r4,r0
    cmp/eq #1,r0
    bf     .L_go  /* the VBlank-OUT handler's call */
    mov.l  .L_edsr_at,r1
    mov.w  @r1,r0
    mov.l  .L_coar_at,r1
    mov.l  .L_flag_at,r2
    tst    #2,r0  /* T: VDP1 still drawing the last list at its copy */
    bf     .L_drawn
    mov.w  .L_red,r0
    mov.w  r0,@r1  /* COAR: NBG1 */
    mov.w  r0,@(6,r1)  /* COBR: the sprite layer */
    mov.l  @(4,r2),r0
    add    #1,r0
    mov.l  r0,@(4,r2)  /* count */
    mov    #1,r0
    bra    .L_go
    mov.b  r0,@r2
.L_drawn:
    mov.b  @r2,r0
    tst    r0,r0
    bt     .L_go
    mov    #0,r0
    mov.w  r0,@r1
    mov.w  r0,@(6,r1)
    mov.b  r0,@r2
.L_go:
    mov.l  .L_next_at,r0
    jmp    @r0
    nop
    .balign 4
.L_edsr_at:
    .4byte 0x25D00010
.L_coar_at:
    .4byte 0x25F80114
.L_flag_at:
    .4byte vdp1_late_flag
.L_next_at:
    .4byte set_vdp1_vblank_erase
.L_red:
    .2byte 0x00FF
    .balign 4
vdp1_late_flag:
    .4byte 0  /* byte: the colour offsets are red */
vdp1_late_count:
    .4byte 0  /* cut frames so far */
