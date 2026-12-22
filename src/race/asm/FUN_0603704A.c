/* FUN_0603704A  0x0603704A-0x0603709F  (generated naked asm shim) */

/* Ultimate, brake_pedal (from DaytonaDecompV2 patches/brake_pedal.s):
 * Brake pedal, DUSA's at 30 Hz (CCE brake input 0603704A and pedal scaling
 * in 0604D580; DUSA 0602FED0 / 0602FF0C and 0602EFF0).
 * Assembled into patches/brake_pedal.patch by tools/sh2asm.py.
 *
 * Raw brake value (CCE +0x98, DUSA +0x90) rests at 56.
 *   pressed:  DUSA +40 per 20 Hz tick while <= 184, no clamp (overshoots to
 *             216); CCE +32 per 30 Hz tick, clamped at 184.
 *   released: both halve per tick, floor 56.
 *   pedal:    DUSA (raw - 56) x 255 / 96, raw clamped to 152;
 *             CCE  (raw - 56) x 255 / 128, raw clamped to 184.
 * DUSA's pedal: 0 -> 106 -> 212 -> 255 on press, 255 -> 138 -> 0 on release.
 * 30 Hz: +40 x 2/3 = +27 per tick, DUSA's overshoot, DUSA's scaling (levels,
 * unchanged), and on release keep (1/2)^(2/3) = 0.63 per tick (here 5/8).
 * The release block is rewritten in place (same length) using GBR = car.
 */

int FUN_0603704A(void) asm {
        mov.l .L_pool_06037078, r2
        add r13, r2
        mov.w @r2, r2
        tst r1, r2
        bt .L_06037080
        mov.w .L_wpool_06037070, r3
        mov #0x1, r5
        mov.l r5, @(r0, r3)
        mov.w .L_wpool_06037072, r3
        mov.l @(r0, r3), r4
        mov.l .L_pool_0603707C, r8
        cmp/gt r8, r4
        bt .L_0603706C
        /* == Ultimate: brake_pedal == */
        add #27, r4  /* was +32 */
        cmp/gt r4, r8
        bt .L_0603706C
        /* == Ultimate: brake_pedal == */
        nop  /* was mov r8,r4: DUSA doesn't clamp at 184 */
    .L_0603706C:
        bra .L_0603709C
        mov.l r4, @(r0, r3)
    .L_wpool_06037070:
        .2byte 0x0094
    .L_wpool_06037072:
        .2byte 0x0098
    .L_pool_06037074:
        .4byte 0x00000084
    .L_pool_06037078:
        .4byte 0x0000001A
    .L_pool_0603707C:
        .4byte 0x000000B8
    .L_06037080:
        /* == Ultimate: brake_pedal == */
        mov.l @(152, gbr), r0  /* raw (+0x98) */
        mov r0, r2
        shlr2 r2
        sub r2, r0  /* - 1/4 */
        shlr r2
        sub r2, r0  /* - 1/8: keep 5/8 */
        mov #56, r3
        cmp/ge r3, r0
        bt brake_pedal_floor_ok
        mov r3, r0
    brake_pedal_floor_ok:
        mov.l r0, @(152, gbr)
        mov #0, r0
        mov.l r0, @(148, gbr)  /* +0x94 = 0 (released), as before */
        stc gbr, r0  /* callers expect r0 = car */
    .L_0603709C:
        rts
        nop
}
