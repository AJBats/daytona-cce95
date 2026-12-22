/* FUN_06035C98  0x06035C98-0x06035EE7  (generated naked asm shim) */

/* Ultimate, lateral_force_filter (from DaytonaDecompV2 patches/lateral_force_filter.patch):
 * Lateral tyre-force smoothing (CCE 06035C98, DUSA 0602CDF6). Code: all cars.
 * DUSA, 20 Hz: lat += (target - lat) / 4   -> time constant 0.17 s.
 * CCE, 30 Hz:  lat += (target - lat) / 16  -> 0.52 s, three times laggier.
 * 30 Hz equivalent: step 0.175. Replaced the four shift pairs with a 3/16
 * multiply (step 0.1875, time constant 0.16 s):
 *   mov.l @(lit),r7 ; dmuls.l r7,r5 ; sts mach,r5 ; dmuls.l r7,r6 ; sts mach,r6 ; nop x3
 * The literal is CCE's old 0x3200000 stiffness constant, whose only load
 * (06035E0A into r3) is dead: r3 is overwritten before use.
 */

/* Ultimate, straightening (from DaytonaDecompV2 patches/straightening.patch):
 * Self-straightening (end of CCE 06035C98, DUSA 0602CDF6). Code: all cars.
 * When the car's heading stays within a window of the road direction for N
 * ticks, heading is pulled toward it by up to M per tick.
 *   DUSA, 20 Hz: window 0x444 (6.0 deg), N >= 2 ticks (0.10 s), M = 60
 *   CCE:         window 0x38E (5.0 deg), N >= 4 ticks (0.13 s), M = 16
 * 30 Hz conversion of DUSA: window unchanged (an angle), N >= 3, M = 40.
 * Forced test after the turn-3 slide: DUSA heading +40 per 30 Hz tick from
 * this pull, CCE 0.
 */

int FUN_06035C98(void) asm {
        sts.l pr, @-r15
        mov.w .L_wpool_06035CE6, r7
        mov #0x0, r6
        mov.w .L_wpool_06035CE8, r1
        mov.w .L_wpool_06035CEA, r2
        mov.w @(r0, r1), r3
        mov.l @(r0, r2), r4
        mov.w .L_wpool_06035CEC, r1
        mov.l @(r0, r1), r5
        add r3, r4
        cmp/gt r5, r4
        bt .L_06035CB4
        neg r7, r7
        mov #0x1, r6
    .L_06035CB4:
        mov.l @(r0, r2), r4
        add r7, r3
        add r3, r4
        mov r4, r8
        add r7, r5
        mov r5, r9
        sub r5, r4
        mov.l r7, @-r15
        mov.l r9, @-r15
        mov.l r8, @-r15
        mov.l .L_pool_06035CF0, r13
        jsr @r13
        mov.l r6, @-r15
        mov r0, r5
        jsr @r13
        mov r9, r4
        mov.l .L_pool_06035CF4, r7
        dmuls.l r7, r0
        tst r5, r5
        sts mach, r0
        sts macl, r4
        xtrct r0, r4
        bf .L_06035CF8
        bra .L_06035DA8
        mov.l @r15+, r5
    .L_wpool_06035CE6:
        .2byte 0x4000
    .L_wpool_06035CE8:
        .2byte 0x0014
    .L_wpool_06035CEA:
        .2byte 0x0064
    .L_wpool_06035CEC:
        .2byte 0x0068
    .L_wpool_06035CEE:
        .2byte 0x0000
    .L_pool_06035CF0:
        .4byte FUN_06047D20
    .L_pool_06035CF4:
        .4byte 0x0002C000
    .L_06035CF8:
        mov.l .L_pool_06035D44, r0
        jsr @r0
        nop
        cmp/pz r0
        bt .L_06035D04
        neg r0, r0
    .L_06035D04:
        mov r0, r10
        jsr @r13
        mov r8, r4
        dmuls.l r10, r0
        mov r8, r4
        sts mach, r0
        sts macl, r3
        xtrct r0, r3
        mov r3, r11
        mov.l .L_pool_06035D48, r0
        jsr @r0
        nop
        dmuls.l r10, r0
        shlr r7
        sts mach, r0
        sts macl, r4
        xtrct r0, r4
        add r7, r4
        mov.l .L_pool_06035D4C, r0
        jsr @r0
        mov r3, r5
        mov r0, r4
        mov r0, r7
        jsr @r13
        nop
        mov r0, r5
        mov r11, r4
        tst r5, r5
        bf .L_06035D50
        bra .L_06035DA8
        mov.l @r15+, r5
    .L_wpool_06035D42:
        .2byte 0x0000
    .L_pool_06035D44:
        .4byte FUN_0604818C
    .L_pool_06035D48:
        .4byte FUN_06047D3C
    .L_pool_06035D4C:
        .4byte FUN_06047E0C
    .L_06035D50:
        mov.l .L_pool_06035D74, r0
        jsr @r0
        nop
        cmp/pz r0
        bt .L_06035D5C
        neg r0, r0
    .L_06035D5C:
        mov.l @r15+, r9
        tst r9, r9
        bt .L_06035D64
        neg r0, r0
    .L_06035D64:
        mov r0, r5
        mov r14, r0
        mov.l @(36, r0), r4
        tst r5, r5
        bf .L_06035D78
        bra .L_06035DA8
        nop
    .L_wpool_06035D72:
        .2byte 0x0000
    .L_pool_06035D74:
        .4byte FUN_0604818C
    .L_06035D78:
        mov.l .L_pool_06035DA0, r0
        jsr @r0
        nop
        mov.l .L_pool_06035DA4, r5
        mov #0x0, r2
        cmp/pz r0
        bt .L_06035D8A
        mov #0x1, r2
        neg r0, r0
    .L_06035D8A:
        dmuls.l r0, r5
        nop
        sts mach, r0
        sts macl, r5
        xtrct r0, r5
        tst r2, r2
        bt/s .L_06035D9C
        shlr16 r5
        neg r5, r5
    .L_06035D9C:
        bra .L_06035DAC
        nop
    .L_pool_06035DA0:
        .4byte FUN_0604818C
    .L_pool_06035DA4:
        .4byte 0x28C3AB35
    .L_06035DA8:
        mov #0x0, r5
        mov r8, r7
    .L_06035DAC:
        mov r14, r0
        mov.l @(60, r0), r2
        add r5, r2
        exts.w r2, r2
        mov.l .L_pool_06035DDC, r3
        mov.l r2, @(60, r0)
        mov.l r5, @(r0, r3)
        mov.l @r15+, r8
        mov.l @r15+, r9
        cmp/eq r8, r9
        bf/s .L_06035DC6
        mov.l @r15+, r6
        mov r8, r7
    .L_06035DC6:
        sub r6, r7
        mov.w .L_wpool_06035DD8, r1
        mov.w @(r0, r1), r2
        mov #0x1, r4
        cmp/eq r4, r2
        bt .L_06035DE4
        mov.l .L_pool_06035DE0, r3
        bra .L_06035DE8
        mov.l r7, @(r0, r3)
    .L_wpool_06035DD8:
        .2byte 0x0172
    .L_wpool_06035DDA:
        .2byte 0x0000
    .L_pool_06035DDC:
        .4byte 0x00000044
    .L_pool_06035DE0:
        .4byte 0x00000040
    .L_06035DE4:
        mov.l .L_pool_06035E78, r3
        mov.l @(r0, r3), r7
    .L_06035DE8:
        mov.l @(60, r0), r2
        add r7, r2
        exts.w r2, r2
        mov.l @(56, r0), r4
        mov.l r2, @(56, r0)
        sub r4, r2
        mov r2, r4
        mov.l @(36, r0), r2
        mov.l .L_pool_06035E7C, r0
        jsr @r0
        nop
        dmuls.l r2, r0
        mov.l .L_pool_06035E80, r3
        sts mach, r0
        sts macl, r5
        xtrct r0, r5
        dmuls.l r3, r5
        mov.l .L_pool_06035E84, r3
        sts mach, r2
        sts macl, r5
        xtrct r2, r5
        mov r5, r6
        mov.l @(332, gbr), r0
        dmuls.l r0, r5
        sts mach, r3
        sts macl, r5
        xtrct r3, r5
        mov.l @(336, gbr), r0
        dmuls.l r0, r6
        sts mach, r3
        sts macl, r6
        xtrct r3, r6
        mov r14, r0
        mov.w .L_wpool_06035E6C, r1
        mov.w .L_wpool_06035E6E, r2
        mov.l @(r0, r1), r3
        mov.l @(r0, r2), r4
        sub r3, r5
        sub r4, r6
        /* == Ultimate: lateral_force_filter == */
        mov.l .L_pool_06035E84, r7
        dmuls.l r7, r5
        sts mach, r5
        dmuls.l r7, r6
        sts mach, r6
        nop
        nop
        nop
        add r3, r5
        add r4, r6
        mov.l r5, @(r0, r1)
        mov.l r6, @(r0, r2)
        mov.w .L_wpool_06035E70, r2
        mov.l @(60, r0), r4
        mov.l @(r0, r2), r5
        sub r5, r4
        mov.w .L_wpool_06035E72, r6
        mov.w .L_wpool_06035E74, r8
        cmp/gt r8, r4
        bt .L_06035E88
        neg r8, r8
        cmp/ge r4, r8
        bt .L_06035E88
        mov.l @(r0, r6), r3
        add #0x1, r3
        bra .L_06035EB4
        mov.l r3, @(r0, r6)
    .L_wpool_06035E6C:
        .2byte 0x00E8
    .L_wpool_06035E6E:
        .2byte 0x00EC
    .L_wpool_06035E70:
        .2byte 0x0048
    .L_wpool_06035E72:
        .2byte 0x0060
    .L_wpool_06035E74:
        /* == Ultimate: straightening == */
        .2byte 0x0444
    .L_wpool_06035E76:
        .2byte 0x0000
    .L_pool_06035E78:
        .4byte 0x00000040
    .L_pool_06035E7C:
        .4byte FUN_06047D20
    .L_pool_06035E80:
        .4byte 0x005BD633
    .L_pool_06035E84:
        /* == Ultimate: lateral_force_filter == */
        .4byte 0x30000000
    .L_06035E88:
        mov.w .L_wpool_06035EAA, r7
        cmp/pz r5
        bt .L_06035E90
        neg r7, r7
    .L_06035E90:
        add r7, r5
        mov.l @(60, r0), r4
        sub r5, r4
        mov.w .L_wpool_06035EAC, r8
        cmp/gt r8, r4
        bt .L_06035EAE
        neg r8, r8
        cmp/ge r4, r8
        bt .L_06035EAE
        mov.l @(r0, r6), r3
        add #0x1, r3
        bra .L_06035EB4
        mov.l r3, @(r0, r6)
    .L_wpool_06035EAA:
        .2byte 0x8000
    .L_wpool_06035EAC:
        /* == Ultimate: straightening == */
        .2byte 0x0444
    .L_06035EAE:
        mov #0x0, r3
        bra .L_06035EE0
        mov.l r3, @(r0, r6)
    .L_06035EB4:
        mov.w .L_wpool_06035ED0, r4
        cmp/gt r3, r4
        bt .L_06035EE0
        mov.w .L_wpool_06035ED2, r6
        mov.l @(r0, r6), r3
        sub r3, r5
        mov.w .L_wpool_06035ED4, r6
        mov.l @(60, r0), r4
        neg r6, r7
        cmp/gt r7, r5
        bt .L_06035ED6
        mov r7, r5
        bra .L_06035EDC
        nop
    .L_wpool_06035ED0:
        /* == Ultimate: straightening == */
        .2byte 0x0003
    .L_wpool_06035ED2:
        .2byte 0x0038
    .L_wpool_06035ED4:
        /* == Ultimate: straightening == */
        .2byte 0x0028
    .L_06035ED6:
        cmp/ge r5, r6
        bt .L_06035EDC
        mov r6, r5
    .L_06035EDC:
        add r5, r4
        mov.l r4, @(60, r0)
    .L_06035EE0:
        lds.l @r15+, pr
        rts
        nop
        nop
}
