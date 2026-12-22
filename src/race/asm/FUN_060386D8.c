/* FUN_060386D8  0x060386D8-0x06038A81  (generated naked asm shim) */

/* Ultimate, ground_pitch (from DaytonaDecompV2 patches/ground_pitch.s):
 * Ground contact: pitch, roll and ride height DUSA's way (CCE 060386D8,
 * DUSA 06005ECC). Assembled into patches/ground_pitch.patch by tools/mkpatch.py.
 *
 * Both games sample the same terrain (teleport test, docs/conformance.md), but
 * derive the car's attitude from different points:
 *   DUSA: ground under the wheels, (+-0.55, +-1.4) in car space, and under a
 *         point 12 ahead. Height = mean of the wheels. Pitch = atan((ahead -
 *         rear wheels) / 13.4) when the ahead point is on ground and not level
 *         with the car, else atan((front - rear wheels) / 2.8). Roll =
 *         atan(side difference / 1.1).
 *   CCE:  probes at (+-1.84, +3.6) and (+-1.64, -3.6), mean of those and the 4
 *         body-corner contacts for height, atan(front - rear / 7.2) for pitch,
 *         side difference / 3.28 for roll. On turn 3's bank this gave up to
 *         2.4x DUSA's pitch (the slope force term).
 * Patched: probe radius and angles moved to DUSA's wheels; height = mean of
 * the 4 probes; baselines 2.8 and 1.1; the pitch call goes through a cave
 * routine that adds the ahead probe. Pitch has no per-tick filter in either
 * game, so nothing to convert to 30 Hz.
 * Not transplanted: DUSA keeps the wheel form on course 1 from progress 220
 * (0607EAD8 == 1, car +0x1EC >= 0xDC); the CCE course and progress fields
 * for that place are not mapped yet.
 *
 * The ahead point is looked up in the car's collision grid (+0x12C), as the
 * wheels are. The two grids differ only where Seaside Street Galaxy (and
 * Desert City) cross themselves, and the car's grid holds the road it is on;
 * 06036B60, which picks the grid by z, put the upper road 12 units ahead of
 * a car under the bridge (pitch +37 deg).
 *
 * Cave: the unreferenced function at 0603C304 (no calls, branches or
 * pointers into 0603C2F8-0603C5CB; never executed in the race CDL).
 */

int FUN_060386D8(void) asm {
        mov.l r14, @-r15
        mov r4, r14
        mov.l r13, @-r15
        mov.l r12, @-r15
        mov.l r11, @-r15
        mov.l r10, @-r15
        mov.l r9, @-r15
        mov.l r8, @-r15
        sts.l pr, @-r15
        add #-0xC, r15
        mov.l .L_pool_06038868, r9
        mov.w @(14, r14), r0
        mov.l .L_pool_0603886C, r11
        mov.w r0, @r15
        mov.w .L_wpool_0603885A, r0
        mov r11, r6
        mov.l .L_pool_06038870, r12
        mov.l @(r0, r14), r13
        mov #0x12, r0
        mov.b @(r0, r14), r3
        mov r3, r2
        shll2 r3
        add r2, r3
        shll2 r3
        exts.b r3, r3
        add r3, r6
        mov.l r6, @-r15
        mov.w @(4, r15), r0
        mov.w .L_wpool_0603885C, r3
        mov r0, r4
        mov.l r4, @(8, r15)
        add r3, r4
        mov.l .L_pool_06038874, r2
        mov.l r4, @(12, r15)
        jsr @r2
        nop
        mov r0, r5
        jsr @r12
        mov r9, r4
        mov.l @(8, r14), r5
        mov.l .L_pool_06038878, r3
        add r0, r5
        mov.l r5, @-r15
        mov.l @(16, r15), r4
        jsr @r3
        nop
        mov r0, r5
        jsr @r12
        mov r9, r4
        mov.l @r14, r4
        mov.l @r15+, r5
        add r0, r4
        mov.l .L_pool_0603887C, r3
        mov.l @r15+, r6
        mov.w .L_wpool_0603885E, r0
        jsr @r3
        mov.l @(r0, r14), r7
        mov #0x12, r0
        mov.l .L_pool_06038880, r10
        mov.b @(r0, r14), r3
        mov r3, r2
        shll2 r3
        add r2, r3
        shll2 r3
        mov.l .L_pool_06038874, r2
        mov r10, r6
        exts.b r3, r3
        add r3, r6
        mov.l r6, @-r15
        mov.l .L_pool_06038884, r3
        mov.l @(8, r15), r4
        add r3, r4
        mov.l r4, @(4, r15)
        jsr @r2
        nop
        mov r0, r5
        jsr @r12
        mov r9, r4
        mov.l @(8, r14), r5
        add r0, r5
        mov.l r5, @-r15
        mov.l @(8, r15), r4
        mov.l .L_pool_06038878, r3
        jsr @r3
        nop
        mov r0, r5
        jsr @r12
        mov r9, r4
        mov.l @r14, r4
        add r0, r4
        mov.l @r15+, r5
        mov.l @r15+, r6
        mov.w .L_wpool_0603885E, r0
        mov.l .L_pool_0603887C, r3
        jsr @r3
        mov.l @(r0, r14), r7
        mov.l .L_pool_06038888, r9
        mov #0x12, r0
        mov.b @(r0, r14), r3
        mov r9, r6
        mov r3, r2
        shll2 r3
        add r2, r3
        shll2 r3
        mov.l .L_pool_06038874, r2
        exts.b r3, r3
        add r3, r6
        mov.l r6, @-r15
        mov.w .L_wpool_06038860, r3
        mov.l @(8, r15), r4
        add r3, r4
        mov.l r4, @(4, r15)
        jsr @r2
        nop
        mov.l .L_pool_0603888C, r4
        jsr @r12
        mov r0, r5
        mov.l @(8, r14), r5
        mov.l .L_pool_06038878, r3
        add r0, r5
        mov.l r5, @-r15
        mov.l @(8, r15), r4
        jsr @r3
        nop
        mov.l .L_pool_0603888C, r4
        jsr @r12
        mov r0, r5
        mov.l @r14, r4
        mov.l @r15+, r5
        add r0, r4
        mov.l .L_pool_0603887C, r3
        mov.l @r15+, r6
        mov.w .L_wpool_0603885E, r0
        jsr @r3
        mov.l @(r0, r14), r7
        mov #0x12, r0
        mov.l .L_pool_06038890, r8
        mov.b @(r0, r14), r3
        mov r3, r2
        shll2 r3
        add r2, r3
        shll2 r3
        mov.l .L_pool_06038874, r2
        mov r8, r6
        exts.b r3, r3
        add r3, r6
        mov.l r6, @-r15
        mov.w .L_wpool_06038862, r3
        mov.l @(8, r15), r4
        add r3, r4
        mov.l r4, @(4, r15)
        jsr @r2
        nop
        mov.l .L_pool_0603888C, r4
        jsr @r12
        mov r0, r5
        mov.l @(8, r14), r5
        add r0, r5
        mov.l r5, @-r15
        mov.l @(8, r15), r4
        mov.l .L_pool_06038878, r3
        jsr @r3
        nop
        mov.l .L_pool_0603888C, r4
        jsr @r12
        mov r0, r5
        mov.l @r14, r4
        add r0, r4
        mov.l @r15+, r5
        mov.l @r15+, r6
        mov.w .L_wpool_0603885E, r0
        mov.l .L_pool_0603887C, r3
        jsr @r3
        mov.l @(r0, r14), r7
        mov.w .L_wpool_06038864, r4
        mov.l @r13, r2
        mov.w @(16, r2), r0
        cmp/eq r4, r0
        bf .L_06038846
        mov.l @r13, r2
        mov.l @(12, r13), r3
        mov.l @(4, r3), r1
        mov.l r1, @(4, r2)
    .L_06038846:
        mov.l @(4, r13), r3
        mov.w @(16, r3), r0
        cmp/eq r4, r0
        bf .L_06038856
        mov.l @(4, r13), r2
        mov.l @(8, r13), r3
        mov.l @(4, r3), r1
        mov.l r1, @(4, r2)
    .L_06038856:
        bra .L_06038894
        nop
    .L_wpool_0603885A:
        .2byte 0x0160
    .L_wpool_0603885C:
        /* == Ultimate: ground_pitch == */
        .2byte 0x30C0  /* front, was 0x2CBF */
    .L_wpool_0603885E:
        .2byte 0x012C
    .L_wpool_06038860:
        /* == Ultimate: ground_pitch == */
        .2byte 0xCF40  /* rear, was 0xD16B */
    .L_wpool_06038862:
        .2byte 0xB0C0  /* rear, was 0xAE95 */
    .L_wpool_06038864:
        .2byte 0x0080
    .L_wpool_06038866:
        .2byte 0xFFFF
    .L_pool_06038868:
        /* == Ultimate: ground_pitch == */
        .4byte 0x00018110  /* front radius, was 0x40B02 (4.04) */
    .L_pool_0603886C:
        .4byte 0x060528D8
    .L_pool_06038870:
        .4byte FUN_06048180
    .L_pool_06038874:
        .4byte FUN_06047D20
    .L_pool_06038878:
        .4byte FUN_06047D3C
    .L_pool_0603887C:
        .4byte FUN_06036AA8
    .L_pool_06038880:
        .4byte 0x06052888
    .L_pool_06038884:
        /* == Ultimate: ground_pitch == */
        .4byte 0x00004F40  /* front, was 0xFFFF5341 */
    .L_pool_06038888:
        .4byte 0x06052900
    .L_pool_0603888C:
        /* == Ultimate: ground_pitch == */
        .4byte 0x00018110  /* rear radius, was 0x3F4BC (3.96) */
    .L_pool_06038890:
        .4byte 0x060528B0
    .L_06038894:
        mov.l @(8, r13), r3
        mov.w @(16, r3), r0
        cmp/eq r4, r0
        bf .L_060388A4
        mov.l @(8, r13), r2
        mov.l @(4, r13), r3
        mov.l @(4, r3), r1
        mov.l r1, @(4, r2)
    .L_060388A4:
        mov.l @(12, r13), r3
        mov.w @(16, r3), r0
        cmp/eq r4, r0
        bf/s .L_060388B6
        mov #0x12, r0
        mov.l @(12, r13), r2
        mov.l @r13, r3
        mov.l @(4, r3), r1
        mov.l r1, @(4, r2)
    .L_060388B6:
        mov.b @(r0, r14), r3
        mov r3, r2
        shll2 r3
        add r2, r3
        shll2 r3
        exts.b r3, r3
        add r10, r3
        mov.w @(16, r3), r0
        tst r0, r0
        bf .L_060388E0
        mov #0x12, r0
        mov.b @(r0, r14), r3
        mov r3, r2
        shll2 r3
        add r2, r3
        mov.l @r13, r2
        shll2 r3
        mov.l @(4, r2), r1
        exts.b r3, r3
        add r10, r3
        mov.l r1, @(12, r3)
    .L_060388E0:
        mov #0x12, r0
        mov.b @(r0, r14), r3
        mov r3, r2
        shll2 r3
        add r2, r3
        shll2 r3
        exts.b r3, r3
        add r11, r3
        mov.w @(16, r3), r0
        tst r0, r0
        bf .L_0603890C
        mov #0x12, r0
        mov.b @(r0, r14), r3
        mov r3, r2
        shll2 r3
        add r2, r3
        mov.l @(4, r13), r2
        shll2 r3
        mov.l @(4, r2), r1
        exts.b r3, r3
        add r11, r3
        mov.l r1, @(12, r3)
    .L_0603890C:
        mov #0x12, r0
        mov.b @(r0, r14), r3
        mov r3, r2
        shll2 r3
        add r2, r3
        shll2 r3
        exts.b r3, r3
        add r8, r3
        mov.w @(16, r3), r0
        tst r0, r0
        bf .L_06038938
        mov #0x12, r0
        mov.b @(r0, r14), r3
        mov r3, r2
        shll2 r3
        add r2, r3
        mov.l @(8, r13), r2
        shll2 r3
        mov.l @(4, r2), r1
        exts.b r3, r3
        add r8, r3
        mov.l r1, @(12, r3)
    .L_06038938:
        mov #0x12, r0
        mov.b @(r0, r14), r3
        mov r3, r2
        shll2 r3
        add r2, r3
        shll2 r3
        exts.b r3, r3
        add r9, r3
        mov.w @(16, r3), r0
        tst r0, r0
        bf .L_06038964
        mov #0x12, r0
        mov.b @(r0, r14), r3
        mov r3, r2
        shll2 r3
        add r2, r3
        mov.l @(12, r13), r2
        shll2 r3
        mov.l @(4, r2), r1
        exts.b r3, r3
        add r9, r3
        mov.l r1, @(12, r3)
    .L_06038964:
        mov.l @r13, r5
        mov #0x12, r0
        mov.l @(4, r13), r3
        mov.l @(4, r3), r3
        /* == Ultimate: ground_pitch == */
        /* ride height: mean of the 4 probes (the corner contacts left out) */
        mov #0, r5
        nop
        mov.l @(8, r13), r2
        mov.l @(4, r2), r3
        mov.l @(12, r13), r2
        /* == Ultimate: ground_pitch == */
        nop
        mov.b @(r0, r14), r4
        mov.l @(4, r2), r3
        /* == Ultimate: ground_pitch == */
        nop
        mov r4, r3
        shll2 r4
        add r3, r4
        shll2 r4
        exts.b r4, r4
        mov r10, r3
        add r4, r3
        mov.l @(12, r3), r2
        mov r4, r3
        add r2, r5
        add r11, r3
        mov.l @(12, r3), r2
        mov r4, r3
        add r2, r5
        add r8, r3
        mov.l @(12, r3), r2
        mov r4, r3
        add r2, r5
        add r9, r3
        mov.w .L_wpool_06038A1A, r4
        mov.l @(12, r3), r2
        jsr @r12
        add r2, r5
        mov.l r0, @(4, r14)
        mov r0, r4
        mov.l .L_pool_06038A1C, r13
        mov #0x12, r0
        mov.b @(r0, r14), r5
        mov r5, r3
        shll2 r5
        add r3, r5
        shll2 r5
        exts.b r5, r5
        mov.l r5, @r15
        add r8, r5
        mov.l @r15, r3
        add r9, r3
        mov.l @(12, r3), r3
        mov.l @(12, r5), r5
        add r3, r5
        jsr @r12
        mov r13, r4
        mov.l r0, @-r15
        mov #0x12, r0
        mov.b @(r0, r14), r5
        mov r5, r3
        shll2 r5
        add r3, r5
        shll2 r5
        exts.b r5, r5
        mov.l r5, @(8, r15)
        mov.l @(8, r15), r3
        add r10, r5
        mov.l @(12, r5), r5
        add r11, r3
        mov.l @(12, r3), r3
        add r3, r5
        jsr @r12
        mov r13, r4
        mov.l @r15+, r2
        sub r0, r2
        mov.l r2, @(4, r15)
        mov #0x12, r0
        mov.b @(r0, r14), r5
        mov r5, r3
        shll2 r5
        add r3, r5
        shll2 r5
        exts.b r5, r5
        mov.l r5, @r15
        add r10, r5
        mov.l @r15, r3
        add r3, r8
        mov.l @(12, r8), r3
        mov.l @(12, r5), r5
        add r3, r5
        bra .L_06038A20
        mov r13, r4
    .L_wpool_06038A1A:
        /* == Ultimate: ground_pitch == */
        .2byte 0x4000  /* x 1/4, was 0x2000 (x 1/8) */
    .L_pool_06038A1C:
        .4byte 0x00008000
    .L_06038A20:
        jsr @r12
        nop
        mov.l r0, @-r15
        mov #0x12, r0
        mov.b @(r0, r14), r5
        mov r5, r3
        shll2 r5
        add r3, r5
        shll2 r5
        exts.b r5, r5
        mov.l r5, @(12, r15)
        add r11, r5
        mov.l @(12, r15), r3
        add r3, r9
        mov.l @(12, r9), r3
        mov.l @(12, r5), r5
        add r3, r5
        jsr @r12
        mov r13, r4
        mov.l @r15+, r2
        /* == Ultimate: ground_pitch == */
        /* pitch: r4 = rear - front as before, baseline and ahead form in the cave */
        sub r0, r2
        mov.l r2, @r15  /* roll: side difference */
        mov.l @(4, r15), r4  /* rear - front */
        mov.l .L_pool_ground_pitch_pitch_at, r3
        jsr @r3
        nop
        nop
        mov.w .L_wpool_06038B56, r2
        mov.l .L_pool_06038B6C, r5
        add r2, r0
        mov.l .L_pool_06038B68, r3
        mov.w r0, @(12, r14)
        mov.l @r15, r4
        jsr @r3
        nop
        neg r0, r0
        mov.w .L_wpool_06038B58, r2
        add r2, r0
        mov.w r0, @(16, r14)
        add #0xC, r15
        lds.l @r15+, pr
        mov.l @r15+, r8
        mov.l @r15+, r9
        mov.l @r15+, r10
        mov.l @r15+, r11
        mov.l @r15+, r12
        mov.l @r15+, r13
        rts
        mov.l @r15+, r14
}
