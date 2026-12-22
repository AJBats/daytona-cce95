/* FUN_06031DFA  0x06031DFA-0x06031F2B  (generated naked asm shim) */

/* Ultimate, title (from DaytonaDecompV2 patches/title.s):
 * DUSA's title in CCE's attract (docs/attract.md). Assembled into
 * patches/title.patch by tools/mkpatch.py.
 *
 * CCE: the attract demo (06031DFA, a tick every 2 frames) counts ticks in
 * 060520D6. At 0x906 it calls 0602F564, which crossfades its CIRCUIT
 * EDITION title in over the demo in hi-res; 0602F65C then makes it a still
 * title (and 06051619 = 1 stops the race drawing), and 0602F7C0 blinks its
 * Press Start Button every tick. Start returns 2 (a fade to black, then the
 * main menu), the timeout at 0xAC8 returns 1 (a fade, then the logos).
 *
 * DUSA, frames from its first slide frame (t = 0): four black frames, then
 * the white striped background with a pale ghost of the logo (NBG2) and the
 * black logo (NBG3) sliding in from the left 16 pixels a frame (X scroll
 * 336 at t = 0 to 0 at t = 21), the shake (-8, 8, -4, 4, -2, 2, -1, 1 at
 * t = 23-30, then -1 on odd frames to t = 61), PRESS START BUTTON (NBG3
 * rows 23-24) blinking 4 frames on, 4 off from t = 64, and a cut to black
 * at t = 600. Its demo runs 2760 frames from the cut-in to the first black
 * frame.
 *
 * Here the demo ends after DUSA's 46 s (the title at tick 1407, its first
 * black frame 2760 frames after patches/attract.s's cut), and CCE's three
 * title routines are replaced in place: title_start (0602F564) sets DUSA's
 * title up, the VBlank-IN interrupt runs it a frame at a time (its vector at
 * 06000100 points at title_vbl while the title is up; the attract runs at
 * 30 Hz), and title_tick (0602F7C0) ends it at t = 600 as CCE's timeout
 * (780 on Seaside Galaxy, whose demo DUSA runs 3 s shorter, so the song
 * still ends under the title).
 * Start, or the timeout, fades to black (CCE's colour offset fade, which
 * takes NBG2 and NBG3 too); title_leave then gives the vector back from the
 * race's teardown, before the next screen loads over RACE.BIN. The graphics come from
 * tools/title_convert.py through DEMOTTL.BIN: chars, background map and
 * logo map staged in VRAM at 0x40040 and palettes 48-63 in CRAM, where CCE
 * kept its title. title_start copies the chars to VRAM 0, the background
 * map to 0x5E000 and the logo map to 0x7C000, as DUSA's banks, and sets
 * VDP2 as DUSA's title but for NBG3's plane, 2 pages wide (0x7E000 blank) so
 * the logo comes in from the left without wrapping round.
 */

int FUN_06031DFA(void) asm {
        mov.l r14, @-r15
        mov.l r13, @-r15
        mov.l r12, @-r15
        mov.l r11, @-r15
        mov.l r10, @-r15
        sts.l pr, @-r15
        bsr FUN_06031F2C
        mov #0x0, r14
        mov.l .L_pool_06031ED4, r13
        mov.w @r13, r2
        add #0x1, r2
        mov.w r2, @r13
        mov.w @r13, r3
        mov.w .L_wpool_06031EB6, r2
        extu.w r3, r3
        cmp/eq r2, r3
        bf .L_06031E2A
        mov.l .L_pool_06031ED8, r1
        jsr @r1
        nop
        mov.l .L_pool_06031EDC, r3
        mov.l .L_pool_06031EE0, r2
        jsr @r2
        mov.l @r3, r4
    .L_06031E2A:
        mov.l .L_pool_06031EE4, r10
        mov.w .L_wpool_06031EB8, r11
        mov.l .L_pool_06031EE8, r12
        mov.w @r13, r3
        extu.w r3, r3
        mov.w .L_wpool_06031EB6, r2
        cmp/ge r2, r3
        bf .L_06031F08
        mov.l .L_pool_06031EEC, r4
        mov.b @r4, r0
        tst r0, r0
        bt/s .L_06031E94
        mov #0x2, r6
        mov.l .L_pool_06031EF0, r5
        mov.b @r5, r3
        add #0x1, r3
        mov.b r3, @r5
        mov.b @r5, r1
        extu.b r1, r1
        cmp/gt r6, r1
        bf .L_06031E7E
        mov #0x0, r1
        mov.b r1, @r5
        mov.b @r4, r3
        add #-0x1, r3
        mov.b r3, @r4
        mov.b @r4, r1
        mov.l .L_pool_06031EF4, r3
        extu.b r1, r1
        shll8 r1
        mov.w r1, @r3
        mov.b @r4, r0
        tst r0, r0
        bf .L_06031E7E
        jsr @r10
        nop
        mov.l .L_pool_06031EF8, r3
        jsr @r3
        nop
        mov.l .L_pool_06031EFC, r3
        mov #0x1, r2
        mov.b r2, @r3
    .L_06031E7E:
        mov.w @(2, r12), r0
        extu.w r0, r0
        tst r11, r0
        bt .L_06031F1C
        jsr @r10
        nop
        mov.l .L_pool_06031F00, r3
        jsr @r3
        nop
        bra .L_06031F1C
        mov #0x3, r14
    .L_06031E94:
        mov.w @r13, r3
        extu.w r3, r3
        mov.w .L_wpool_06031EBA, r1
        cmp/gt r1, r3
        bf/s .L_06031EA2
        mov.w @(2, r12), r0
        mov #0x1, r14
    .L_06031EA2:
        extu.w r0, r0
        tst r11, r0
        bt .L_06031EAA
        mov r6, r14
    .L_06031EAA:
        mov.l .L_pool_06031F04, r3
        jsr @r3
        nop
        bra .L_06031F1C
        nop
    .L_wpool_06031EB4:
        .2byte 0x0192
    .L_wpool_06031EB6:
        /* == Ultimate: title == */
        .2byte 0x057F  /* the title's tick, was 0x906 (77 s) */
    .L_wpool_06031EB8:
        .2byte 0x0800
    .L_wpool_06031EBA:
        /* == Ultimate: title == */
        .2byte 0x0960  /* CCE's timeout, was 0xAC8: past title_tick's end at any tick rate */
    .L_pool_06031EBC:
        .4byte 0x002E0B30
    .L_pool_06031EC0:
        .4byte 0x002E0BAC
    .L_pool_06031EC4:
        .4byte 0x002E0B84
    .L_pool_06031EC8:
        .4byte 0x06051F82
    .L_pool_06031ECC:
        .4byte 0x06052098
    .L_pool_06031ED0:
        .4byte 0x060520D4
    .L_pool_06031ED4:
        .4byte 0x060520D6
    .L_pool_06031ED8:
        .4byte FUN_0602F564
    .L_pool_06031EDC:
        .4byte 0x06052940
    .L_pool_06031EE0:
        .4byte 0x06013BB4
    .L_pool_06031EE4:
        .4byte 0x06013AF4
    .L_pool_06031EE8:
        .4byte 0x060072C4
    .L_pool_06031EEC:
        .4byte 0x060520D8
    .L_pool_06031EF0:
        .4byte 0x060520D9
    .L_pool_06031EF4:
        .4byte 0x25F80108
    .L_pool_06031EF8:
        .4byte FUN_0602F65C
    .L_pool_06031EFC:
        .4byte 0x06051619
    .L_pool_06031F00:
        .4byte 0x06007CCC
    .L_pool_06031F04:
        .4byte FUN_0602F7C0
    .L_06031F08:
        mov.w @(2, r12), r0
        extu.w r0, r0
        tst r11, r0
        bt .L_06031F1C
        jsr @r10
        nop
        mov.l .L_pool_06031FE8, r3
        jsr @r3
        nop
        mov #0x3, r14
    .L_06031F1C:
        lds.l @r15+, pr
        mov r14, r0
        mov.l @r15+, r10
        mov.l @r15+, r11
        mov.l @r15+, r12
        mov.l @r15+, r13
        rts
        mov.l @r15+, r14
}
