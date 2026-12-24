/* vdp1x_block: ours, not in CCE
 * Calls src/vdp1x.c's block at the end of the frame, when it's loaded, then the fade. */

/* Ultimate, vdp1x:
 * The race frame's list through src/vdp1x.c's block before it goes to VDP1
 * (docs/performance.md, "Race-time quads").
 *
 * The race frame's last call (from 06028D9E, through the literal at 06028EA0
 * that attract points here) comes when the frame's list is whole,
 * before the main loop marks it ready. Here it checks for the block's magic
 * word ('VX') at 06015140: the block is a block of SCREEN.BIN
 * (tools/vdp1x.py), which CCE's block loader copies there at every race
 * start, not in the attract. With it, the call goes through the block's
 * entry (06015142), which runs its pass over the list and goes on to
 * attract's attract_fade; without it, straight there. Either
 * way with PR the race frame's, so attract_fade returns to it.
 *
 * The course's dear quads are cut as CCE builds them, in its polygon
 * routines' common tail (polygon_quad.s), and the late frames are counted at the
 * list copy (list_copy.s).
 */

    .balign 4
    /* == Ultimate: vdp1x == */
vdp1x_block:
    mov.l .L_pool_vdp1x_block_at, r1
    mov.w @r1+, r0  /* the magic word; r1 the entry after it */
    mov.w .L_wpool_vdp1x_magic, r2
    cmp/eq r2, r0
    bf vdp1x_plain
    jmp @r1
    nop
vdp1x_plain:
    mov.l .L_pool_vdp1x_fade_at, r1
    jmp @r1
    nop
    .balign 4
.L_pool_vdp1x_block_at:
    .4byte main_vdp1x_block
.L_pool_vdp1x_fade_at:
    .4byte attract_attract_fade  /* attract's attract_fade */
.L_wpool_vdp1x_magic:
    .2byte 0x5658
    .balign 4
