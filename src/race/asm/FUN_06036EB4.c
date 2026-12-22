/* FUN_06036EB4  0x06036EB4-0x06036F3F  (generated naked asm shim) */

/* Ultimate, grid_pedals (from DaytonaDecompV2 patches/grid_pedals.s):
 * Throttle and brake on the grid, DUSA's at 30 Hz (CCE 06037592 /
 * 060375F6, analog 0603740E / 06037442; DUSA 06030380). Patch 28.
 * Assembled into patches/grid_pedals.patch by tools/mkpatch.py.
 *
 * While the cars wait on the grid (car mode 9) both games step the pedals
 * with their own grid code, and rev the engine from the throttle pedal:
 * rpm = 32 x pedal (CCE 06039952, DUSA 0600C302). The pedals at the last
 * grid tick decide the start, with the same thresholds in both games and
 * CCE's timers converted (27 ticks, DUSA's 18):
 *   pedal 230 or more (7360 rpm): the start bogs for 0.9 s
 *   (CCE +0x18A, DUSA +0x172);
 *   brake 140 or more with the pedal over 155: the fast start for 0.9 s
 *   (CCE +0x18C, DUSA +0x174).
 * Raw values rest at 56; throttle pedal = (raw - 56) x 255 / 128.
 *   throttle pressed: DUSA +4 per 20 Hz tick while <= 184 (to 188);
 *                     CCE +8 per 30 Hz tick, clamped at 184.
 *   released:         DUSA -2, CCE -4, both down to 56.
 *   brake pressed:    DUSA +5 while <= 184 (to 186); CCE +10, clamped.
 *   released:         -5 in both.
 * So CCE's revs and brake moved 3x as fast. Its fast start needed the gas
 * pressed 0.33-0.48 s before GO; DUSA's takes it 1.0-1.43 s before, and
 * gas held longer bogs both.
 * DUSA has no analog pedals (the Arcade Racer's are buttons). CCE's
 * analog triggers set the raw value at once (throttle trigger / 2 + 56,
 * brake trigger / 2 + 88 when pressed) and, for pad type 2, chase rpm at
 * +-400 a tick: 2.3x DUSA's revs.
 *
 * Here every pedal moves toward a target at DUSA's rates at 30 Hz: up
 * +3, +3, +2 (throttle) or +3, +3, +4 (brake), down -1, -1, -2 or -3, -3,
 * -4, each pedal with its own three-tick phase. Buttons aim at DUSA's
 * highest values (188, 186) or 56; a trigger aims at CCE's value for it,
 * so a full trigger revs exactly as DUSA's button does and a part trigger
 * holds part revs. CCE's pedal stays 255 above raw 184.
 *
 * The grid functions are rewritten in their own space, 06037592-06037653;
 * the callers' literals (06036EFC, 06036F30 brake, 06036F2C, 06036F68
 * analog) follow them. The gear keys' step just before (060374F2) loaded
 * its GEAR 1 offset, 0x1C, from their pool (060375D0, at 06037580): it now
 * takes it as an immediate. Racing keeps its own pedal functions. Register use
 * as the originals: r0 = car, r1 = pad word (grid_throttle leaves it for
 * grid_brake), r13 = key config; r8-r11 are saved by the input step
 * 06037484, which also restores the r9 the original throttle left.
 */

int FUN_06036EB4(void) asm {
        sts.l pr, @-r15
        mov.l .L_pool_06036EF0, r12
        jsr @r12
        nop
        mov.l .L_pool_06036EF4, r3
        add r13, r3
        mov.l @r3, r1
        mov.w @r1, r1
        extu.w r1, r1
        mov.l r0, @-r15
        mov.w .L_wpool_06036EE6, r2
        add r14, r2
        mov.l @r2, r0
        mov.w .L_wpool_06036EE8, r2
        mov.w @(r0, r2), r3
        mov.l @r15+, r0
        mov.w .L_wpool_06036EEA, r2
        and r2, r3
        tst r3, r3
        bf .L_06036F00
        mov.l .L_pool_06036EF8, r12
        jsr @r12
        nop
        bra .L_06036F06
        nop
    .L_wpool_06036EE6:
        .2byte 0x015C
    .L_wpool_06036EE8:
        .2byte 0x0018
    .L_wpool_06036EEA:
        .2byte 0x0088
    .L_pool_06036EEC:
        /* == Ultimate: steering_choice == */
        .4byte steering_choice_steer_dispatch  /* the stick's, was 06037364 */
    .L_pool_06036EF0:
        .4byte FUN_060374F2
    .L_pool_06036EF4:
        .4byte 0x00000004
    .L_pool_06036EF8:
        .4byte FUN_06037592
    .L_pool_06036EFC:
        /* == Ultimate: grid_pedals == */
        .4byte grid_pedals_grid_brake  /* was 060375F6 */
    .L_06036F00:
        mov.l .L_pool_06036F2C, r12
        jsr @r12
        nop
    .L_06036F06:
        mov.l r0, @-r15
        mov.w .L_wpool_06036F26, r2
        add r14, r2
        mov.l @r2, r0
        mov.w .L_wpool_06036F28, r2
        mov.w @(r0, r2), r3
        mov.l @r15+, r0
        mov.w .L_wpool_06036F2A, r2
        and r2, r3
        tst r3, r3
        bf .L_06036F34
        mov.l .L_pool_06036F30, r12
        jsr @r12
        nop
        bra .L_06036F3A
        nop
    .L_wpool_06036F26:
        .2byte 0x015C
    .L_wpool_06036F28:
        .2byte 0x001A
    .L_wpool_06036F2A:
        .2byte 0x0088
    .L_pool_06036F2C:
        /* == Ultimate: grid_pedals == */
        .4byte grid_pedals_grid_athrottle  /* was 0603740E */
    .L_pool_06036F30:
        /* == Ultimate: grid_pedals == */
        .4byte grid_pedals_grid_brake  /* was 060375F6 */
    .L_06036F34:
        mov.l .L_pool_06036F68, r12
        jsr @r12
        nop
    .L_06036F3A:
        lds.l @r15+, pr
        rts
        nop
}
