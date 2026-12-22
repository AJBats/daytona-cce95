/* FUN_06036FDE  0x06036FDE-0x06037049  (generated naked asm shim) */

/* Ultimate, grip_filter (from DaytonaDecompV2 patches/grip_filter.s):
 * Tyre grip-limit filter (end of CCE 060354A0, DUSA 0602C690), Hornet path.
 * Assembled into patches/grip_filter.patch by tools/mkpatch.py.
 *
 * DUSA, 20 Hz: limit += (target - limit) / 4 for both axles (+0x140/+0x144).
 * CCE (+0xF4/+0xF8) keeps / 4 at 30 Hz for cars with +0x1CB == 2 (the
 * Hornet) and / 16 for the rest. 30 Hz equivalent of DUSA's: keep
 * (3/4)^(2/3) of the gap per tick, i.e. step 0.1747. The other cars' / 16 is
 * read as if written into DUSA's 20 Hz code (patches/car_traits.s): keep
 * (15/16)^(2/3) of the gap, step 0.0421.
 * Evidence (straight braking, throttle released, patches 16-17 in): with
 * CCE's 1/4 the rear limit fell faster than DUSA's (75.1 vs 86.5 at frame
 * 18) and the rear locked 2 frames early; converted, it tracks DUSA's within
 * 2% (88.4, 78.0, 68.8 vs 86.5, 76.8, 68.0) and locks on the same frame.
 * Called from 060355F2 with r0 = car, r1 = 0xF4, r10/r11 = targets;
 * returns r1 = 0xF4, r3 = 0xF8, r2/r4 = new limits for the caller to store.
 *
 * Space: CCE's original throttle function (06036FDE), unused since patch 17
 * (its only caller goes through the patched literal 06036DEC). The word at
 * 06037014 stays: the function before it loads that literal.
 */

/* Ultimate, vdp1x (from DaytonaDecompV2 patches/vdp1x.s):
 * The race frame's list through src/vdp1x.c's block before it goes to VDP1
 * (docs/performance.md, "Race-time quads"). Assembled into
 * patches/vdp1x.patch by tools/mkpatch.py.
 *
 * The race frame's last call (from 06028D9E, through the literal at 06028EA0
 * that patches/attract.s points here) comes when the frame's list is whole,
 * before the main loop marks it ready. Here it checks for the block's magic
 * word ('VX') at 06015140: the block is a block of SCREEN.BIN
 * (tools/vdp1x.py), which CCE's block loader copies there at every race
 * start, not in the attract. With it, the call goes through the block's
 * entry (06015142), which runs its pass over the list and goes on to
 * attract.s's attract_fade (0603C8F8); without it, straight there. Either
 * way with PR the race frame's, so attract_fade returns to it.
 *
 * Cave: the tail of CCE's original throttle function after
 * patches/grip_filter.s (0603702C-06037049; no code loads from it).
 *
 * The course's dear quads are cut as CCE builds them, in its polygon
 * routines' common tail (below), and the late frames are counted at the
 * list copy (further below).
 */

int FUN_06036FDE(void) asm {
        /* == Ultimate: grip_filter == */
    grip_filter_grip_filter:
        mov r1, r3
        add #4, r3  /* 0xF8 */
        mov.l @(r0, r1), r2
        mov.l @(r0, r3), r4
        sub r2, r10
        sub r4, r11
    xref_06036FEA:
        mov.w .L_wpool_grip_filter_slide_path, r5
        mov.b @(r0, r5), r6
        mov #2, r5
        cmp/eq r6, r5
        mov.l .L_pool_grip_filter_k, r5
        bt grip_filter_scale
        mov.l .L_pool_grip_filter_k_other, r5
    grip_filter_scale:
        dmuls.l r5, r10
        sts mach, r6
        sts macl, r10
        xtrct r6, r10  /* (target - limit) x step */
        dmuls.l r5, r11
        bra grip_filter_finish
        sts mach, r6
    .L_06037006:
        .2byte 0xA01E  /* dead: was bra .L_06037046, whose target Ultimate wrote over */
        mov.l r4, @(r0, r2)
    .L_wpool_0603700A:
        .2byte 0x017C
    .L_wpool_0603700C:
        .2byte 0x0084
    .L_wpool_0603700E:
        .2byte 0x0088
    .L_wpool_06037010:
        .2byte 0x00B8
    .L_wpool_06037012:
        .2byte 0x0000
    .L_pool_06037014:
        /* == Ultimate: grip_filter == */
        .4byte 0x0000001C  /* kept: loaded by 06036FCC */
    grip_filter_finish:
        sts macl, r11
        xtrct r6, r11
        add r10, r2
        rts
        add r11, r4
    .L_wpool_grip_filter_slide_path:
        .2byte 0x01CB
    .L_pool_grip_filter_k:
        .4byte 0x00002CB9  /* 1 - (3/4)^(2/3) = 0.17470, x 65536 */
    .L_pool_grip_filter_k_other:
        .4byte 0x00000AC8  /* 1 - (15/16)^(2/3) = 0.04211, x 65536 */
        /* == Ultimate: vdp1x == */
    DAT_0603702C:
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
    .L_pool_vdp1x_block_at:
        .4byte 0x06015140
    .L_pool_vdp1x_fade_at:
        .4byte attract_attract_fade  /* patches/attract.s's attract_fade */
    .L_wpool_vdp1x_magic:
        .2byte 0x5658
}
