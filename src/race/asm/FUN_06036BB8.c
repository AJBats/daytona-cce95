/* FUN_06036BB8  0x06036BB8-0x06036CEB  (generated naked asm shim) */

/* Ultimate, road_direction (from DaytonaDecompV2 patches/road_direction.s):
 * Road direction DUSA's way: from the ground polygon under the car's front
 * corner. Assembled into patches/road_direction.patch by tools/mkpatch.py.
 *
 * The straightening pull (06035C98, patch 12) turns the car toward the road
 * direction (+0x48) once its heading has stayed within 6 deg of it for 3
 * ticks. Its only reader is 06035E56.
 *   DUSA: +0x25C is the road direction kept in the ground polygon (+0x30
 *         high word) under the front corner (0.92 right, 1.8 ahead; 06027CA4
 *         with r5 = 0), unchanged where no polygon is found. Constant along
 *         each section: exact on a straight.
 *   CCE:  each of the four corner contacts (06036BB8) copied +0x194, a
 *         direction from CCE's course line that jitters by up to 1 deg every
 *         few units on a straight (Seaside: 9660-9898). With DUSA's pull the
 *         heading followed it, and the car wobbled on the straights.
 * Patched: the copy at the first corner contact of the tick goes through the
 * cave, which keeps CCE's value and then looks up DUSA's under the front
 * corner, carried in the polygon's flags (bit 1 set, bits 2-15 the
 * direction; tools/col_convert.py). The other three no longer copy. Courses
 * without DUSA's directions (the CCE-only ones) keep CCE's.
 *
 * Cave: the gaps left in the unreferenced 0603C304-0603C5CB (code at
 * 0603C424, after patch 22's; literals at 0603C59C, after the reflection's).
 */

/* Ultimate, surfaces (from DaytonaDecompV2 patches/surfaces.s):
 * Surfaces DUSA's way: the corner surface flags carry DUSA's surface kinds
 * (tools/col_convert.py writes them as their own types), the tyre step's
 * surface grip takes DUSA's values, and the off-road drag is DUSA's.
 * Assembled into patches/surfaces.patch by tools/mkpatch.py.
 *
 * Each corner contact (06036C52) maps its polygon's type through the table at
 * 0604E1C4 into the car's flags +0x4C..+0x58. DUSA keeps its polygon's own
 * flag byte per wheel (+0x120..+0x12C).
 *
 * Types and flags (DUSA kind -> type -> flags; under a roof -> type -> flags):
 *   01 road           1 -> 0x01     2 -> 0x11
 *   09, 41 road       12 -> 0x09    19 -> 0x19   DUSA's 08 and 40 bits add the
 *                                                "other" term
 *   02 apron          4 -> 0x02     16 -> 0x12   CCE's 0x03 counted the apron
 *                                                as road too
 *   04 grass          3 -> 0x04     17 -> 0x14
 *   0C grass          13 -> 0x0C    20 -> 0x1C
 *   10 road           14 -> 0x100   21 -> 0x110  Dinosaur Canyon's last hairpin
 *   20 road           15 -> 0x200   22 -> 0x210  parts of Dinosaur Canyon and
 *                                                Seaside
 *   80 ground         8 -> 0x08     18 -> 0x18   outside the track edge where
 *                                                no wall lies
 * 0x10 is CCE's roof bit. CCE's ground under its roofs was all road (type 2,
 * 0x11), and so were the roofed pieces tools/col_convert.py cut from DUSA's
 * polygons, whatever DUSA's kind; now they keep it. The tunnel echo
 * (06030D3A, a front corner) and the engine's tunnel sound (06040664, two
 * corners or more) compared flags with 17 exactly; they now test the roof
 * bit. DUSA's 10 and 20 can't keep their bits: 0x10 is the roof, CCE's own
 * courses use 0x21 and 0x41 (types 9 and 10, compared exactly at 060314A8
 * and 060315FA), and 0x80 is the wall strip (06037680, 06036C76). The flag
 * readers (a read watch on +0x4C..+0x58) are those, the off-road drag and
 * the tyre step. The table outgrew CCE's 16 entries (0604E1C4); it moves to
 * the end of the old surface-grip code.
 *
 * Surface grip (CCE 06035624, DUSA 0602C7FC), per axle from the OR of its two
 * corners' flags: the mean of one term per surface present, x 0x101.
 *   DUSA: 01 0xEE, 04 0xB4, 02 0xD2, 10 0xF6, 20 0xFA, any other bit 0x96.
 *   CCE: 01 0xEE, 04 0x80, 03 0xD2, 11/21/41 0xEE, other 0x96. Grass gripped
 *   0.50 where DUSA's grips 0.71, and the kinds DUSA tells apart were road.
 * Now DUSA's terms, with CCE's own marker bits 0x10/0x20/0x40 dropped first
 * so roofs and CCE's two special types grip as the road they are.
 *
 * Off-road drag (CCE 0604DC40, DUSA 0602F71C), added to the speed-table drag:
 *   DUSA: wheels on grass (04) among all four; none if any wheel is on its 10
 *   ground (the hairpin) or by car number (4-5, 10 and up); cars 8-9 heavy
 *   table x2; else 1-2 wheels heavy / 4, 3-4 wheels heavy / 2.
 *   CCE: the two front corners only, none if either is on road (01), per-car
 *   byte +0x1C6 (0 light table / 2, 1 heavy x2, 2 none), the light table
 *   (002DCE20) 1.5x DUSA's (DUSA's light is exactly heavy / 2).
 * Now DUSA's, with CCE's per-car byte in place of DUSA's car numbers (1 is
 * DUSA's cars 8-9, 2 its cars 4-5), and CCE's mode byte 002FC21D kept. CCE's
 * heavy table (002DC620) is DUSA's (0604679C) word for word.
 */

int FUN_06036BB8(void) asm {
        sts.l pr, @-r15
        mov.l r8, @-r15
        mov.l r9, @-r15
        mov.l r10, @-r15
        mov.l r11, @-r15
        mov.l r12, @-r15
        mov.l r13, @-r15
        mov.l r14, @-r15
        mov.l r4, @-r15
        mov.l r5, @-r15
        mov.l r6, @-r15
        mov.l r7, @-r15
        mov r4, r7
        mov.l r4, @-r15
        mov r5, r0
        mov.l @(0, r7), r4
        mov.l @(8, r7), r5
        mov.w .L_wpool_06036C86, r7
        mov.l @(r0, r7), r7
        bsr FUN_06036A70
        nop
        mov.l @r15+, r4
        mov.l @(0, r7), r0
        shlr8 r0
        mov.l r1, @-r15
        mov.l r2, @-r15
        mov.l .L_pool_06036C90, r1
        mov.l .L_pool_06036C94, r2
        tst r1, r0
        bt .L_06036BF6
        or r2, r0
    .L_06036BF6:
        mov.l @r15+, r2
        mov.l @r15+, r1
        mov.l r0, @(0, r7)
        mov.l @(4, r7), r0
        shlr8 r0
        mov.l r1, @-r15
        mov.l r2, @-r15
        mov.l .L_pool_06036C90, r1
        mov.l .L_pool_06036C94, r2
        tst r1, r0
        bt .L_06036C0E
        or r2, r0
    .L_06036C0E:
        mov.l @r15+, r2
        mov.l @r15+, r1
        mov.l r0, @(4, r7)
        mov.l @(8, r7), r0
        shlr8 r0
        mov.l r1, @-r15
        mov.l r2, @-r15
        mov.l .L_pool_06036C90, r1
        mov.l .L_pool_06036C94, r2
        tst r1, r0
        bt .L_06036C26
        or r2, r0
    .L_06036C26:
        mov.l @r15+, r2
        mov.l @r15+, r1
        mov.l r0, @(8, r7)
        mov.w @(16, r7), r0
        exts.w r0, r0
        cmp/eq #0x0, r0
        bt .L_06036C4E
        mov.l @(12, r7), r0
        shlr2 r0
        shlr2 r0
        mov.l r1, @-r15
        mov.l r2, @-r15
        mov.l .L_pool_06036C98, r1
        mov.l .L_pool_06036C9C, r2
        tst r1, r0
        bt .L_06036C48
        or r2, r0
    .L_06036C48:
        mov.l @r15+, r2
        mov.l @r15+, r1
        mov.l r0, @(12, r7)
    .L_06036C4E:
        mov.w @(16, r7), r0
        shll r0
        mov.l .L_pool_06036CA0, r2
        add r0, r2
        mov.w @r2, r2
        mov.l @r15+, r7
        mov.l @r15+, r6
        mov.l @r15+, r5
        mov.l @r15+, r4
        /* == Ultimate: road_direction == */
        mov.l .L_pool_road_direction_road_at, r0
        jsr @r0
        nop
        nop
        nop
        mov.w .L_wpool_06036C8A, r0
        mov.w r2, @(r0, r4)
        mov r2, r0
        and #0xFF, r0
        mov.w .L_wpool_06036C8C, r1
        exts.w r1, r1
        cmp/eq r1, r0
        bt .L_06036CA8
        mov.l @(12, r6), r1
        mov.l @(4, r4), r0
        add r1, r0
        mov.l r0, @(4, r4)
        bra .L_06036CCA
        nop
    .L_wpool_06036C86:
        .2byte 0x012C
    .L_wpool_06036C88:
        .2byte 0x0048
    .L_wpool_06036C8A:
        .2byte 0x0010
    .L_wpool_06036C8C:
        .2byte 0x0080
    .L_wpool_06036C8E:
        .2byte 0x0000
    .L_pool_06036C90:
        .4byte 0x00800000
    .L_pool_06036C94:
        .4byte 0xFF800000
    .L_pool_06036C98:
        .4byte 0x08000000
    .L_pool_06036C9C:
        .4byte 0xF8000000
    .L_pool_06036CA0:
        /* == Ultimate: surfaces == */
        .4byte .L_wpool_surfaces_surf_flags  /* was CCE's table at 0604E1C4 */
        /* == Ultimate: road_direction == */
    .L_pool_road_direction_road_at:
        .4byte road_direction_road  /* was 0x194, read only by the copy above */
    .L_06036CA8:
        mov.l r2, @-r15
        mov.l r4, @-r15
        mov.l r5, @-r15
        mov.l r6, @-r15
        mov.l r7, @-r15
        mov.l @(0, r6), r4
        mov.l @(8, r6), r5
        mov.l .L_pool_06036CE8, r13
        jsr @r13
        nop
        mov.l @r15+, r7
        mov.l @r15+, r6
        mov.l @r15+, r5
        mov.l @r15+, r4
        mov.l @r15+, r2
        exts.w r0, r0
        mov.l r0, @(12, r4)
    .L_06036CCA:
        add r7, r5
        mov.w .L_wpool_06036CE4, r0
        mov.l r2, @(r0, r5)
        mov.l @r15+, r14
        mov.l @r15+, r13
        mov.l @r15+, r12
        mov.l @r15+, r11
        mov.l @r15+, r10
        mov.l @r15+, r9
        mov.l @r15+, r8
        lds.l @r15+, pr
        rts
        nop
    .L_wpool_06036CE4:
        .2byte 0x004C
    .L_wpool_06036CE6:
        .2byte 0x0000
    .L_pool_06036CE8:
        .4byte FUN_06047E0C
}
