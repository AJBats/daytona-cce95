/* FUN_06030AFA  0x06030AFA-0x06030B7B  (generated naked asm shim) */

/* Ultimate, tyre_sound (from DaytonaDecompV2 patches/tyre_sound.s):
 * DUSA's tyre sounds on CCE95, car tick side (docs/tyre_sound.md).
 * Assembled into patches/tyre_sound.patch by tools/mkpatch.py.
 *
 * DUSA's car-tick sound routine (0602F7EA) drives two channels and a
 * one-shot from the player's car, which CCE has no sound for: CCE plays a
 * slide loop whenever either axle's grip is under 1.0 and retriggers a
 * screech on its peel-out timer instead. Here CCE's car tick (06030AFA)
 * runs DUSA's rules on CCE's fields, at 30 Hz, before it sends the engine
 * values (06007940), and writes the results after the engine values in the
 * player's mailbox (r4 = player: 6F10 player 1, 6F30 player 2 in 2P) for
 * the driver (patches/tyre_sound_drv.s, patches/tyre_sound_bank0.s,
 * patches/sound_2p_bank0.s):
 *   6F10 |slip angle +0x68| >> 10 (DUSA +0x5C; the driver caps v at 7)
 *   6F11 brake hold: 15 while moving (+0x24) with the pedal (+0x90) over
 *        200, counting down after, off the tick it reaches 0 (DUSA: 10
 *        ticks at 20 Hz). Never on the grid (car mode +0x5C = 9): there
 *        CCE's +0x24 follows the revs with the car standing, DUSA's +0x0C
 *        stays 0, so braking through the fast start makes no squeal.
 *   6F07 the car mode +0x5C (06030AFA's second long, in place of CCE's
 *        throttle level): the driver keys DUSA's start woosh 51 frames
 *        after the grid's mode 9 ends (patches/tyre_sound_bank0.s)
 *   6F12 count, 6F13 kind: the peel-out, when CCE's peel-out timer +0x176
 *        (DUSA +0x166: onset 10, end 3) turns 15 (onset, kind 1) or 4 (the
 *        end, kind 2); 6F14 the timer last tick. DUSA also waits for its
 *        +0x1BC to be 0, which it always is in a race.
 * CCE's slide loop (song 17) and screech (song 19) no longer start: their
 * part of 06039014 is the cave, split around the literals at 06039064-
 * 0603906D, which the function before it reads.
 */

int FUN_06030AFA(void) asm {
        sts.l pr, @-r15
        mov.l .L_pool_06030BEC, r2
        add #-0x10, r15
        mov.b @r2, r3
        tst r3, r3
        bt .L_06030B74
        mov.l .L_pool_06030BF0, r0
        mov.l @r0, r1
        mov.w .L_wpool_06030BDA, r0
        mov.w @(r0, r1), r3
        mov #0x9, r1
        extu.w r3, r3
        cmp/ge r1, r3
        bt .L_06030B74
        mov.l .L_pool_06030BF0, r5
        mov.w .L_wpool_06030BDC, r0
        mov.l @r5, r2
        mov.l .L_pool_06030BF4, r1
        mov.l @(r0, r2), r3
        /* == Ultimate: tyre_sound == */
        bsr tyre_sound_rpm_floor  /* was mov.l r3,@r15 */
        /* mov #44,r0 runs in the delay slot, as the next instruction did */
        mov #0x2C, r0
        mov.l @r1, r2
        mov.b @(r0, r2), r3
        extu.b r3, r3
        mov #0x1, r2
        cmp/gt r2, r3
        bt/s .L_06030B36
        mov.l @r5, r0
        bra .L_06030B38
        mov #0x0, r6
    .L_06030B36:
        mov #0x8, r6
    .L_06030B38:
        mov #0x5C, r1
        mov.l @(r0, r1), r0
        /* == Ultimate: tyre_sound == */
        mov.l r0, @(4, r15)  /* the second long, CCE's throttle level (which */
        bra .L_06030B5C  /* the engine tables no longer use, their throttle */
        nop  /* offsets all 0xFF): the car mode, for the woosh */
    tyre_sound_rpm_floor:  /* in CCE's throttle-level code the bra skips */
        tst r3, r3
        bf tyre_sound_rpm_store
        mov #1, r3
    tyre_sound_rpm_store:
        rts
        mov.l r3, @r15
        mov.l @r5, r2
        mov.w .L_wpool_06030BDE, r0
        mov.l @(r0, r2), r3
        shlr2 r3
        shlr2 r3
        shlr r3
        add r6, r3
        mov.l r3, @(4, r15)
    .L_06030B5C:
        mov.l @r5, r2
        mov.l @(52, r2), r3
        mov.w .L_wpool_06030BE0, r0
        mov.l r3, @(8, r15)
        mov.l @r5, r2
        mov r15, r5
        mov.w @(r0, r2), r3
        extu.w r3, r3
        mov.l r3, @(12, r15)
        mov.l .L_pool_06030BF8, r3
        jsr @r3
        nop
    .L_06030B74:
        add #0x10, r15
        lds.l @r15+, pr
        rts
        nop
}
