/* FUN_0603740E  0x0603740E-0x06037441  (generated naked asm shim) */

/* Ultimate, trigger_pedals (from DaytonaDecompV2 patches/trigger_pedals.s):
 * The 3D pad's analog triggers while racing: the trigger sets a target and
 * the pedal moves toward it at DUSA's button rates (CCE 0603740E gas,
 * 06037442 brake; Stick Lab's NEW TRIG, stickviz/pedal.h). Assembled into
 * patches/trigger_pedals.patch by tools/mkpatch.py.
 *
 * CCE set the raw pedal straight from the trigger: gas trigger / 2 + 56,
 * brake trigger / 2 + 88 at any touch. Through DUSA's brake scaling
 * (patches/brake_pedal.s) the lightest touch was a third of the brake and
 * half a pull all of it, and letting go dropped both pedals at once. DUSA
 * has no analog pedals (the Arcade Racer's are buttons).
 *
 * Here the travel past a dead zone of 8 is spread over the pedal: gas raw
 * 56 + travel x 128 / 240 (full, 184, from trigger 248), brake raw 56 +
 * travel x 96 / 240 (full brake, 152, at trigger 247). Below the target the
 * pedal takes one tick of the button held, above it one tick of the button
 * let go, and either way stops at the target: the button's own functions
 * (patches/throttle.s, patches/brake_pedal.s) do the tick. So the gas
 * climbs +7 a tick and jumps from 160 to the target, and falls with DUSA's
 * slow then fast release; the brake climbs +27 a tick and keeps 5/8 a tick
 * falling. From trigger 248 the brake is the button itself, its overshoot
 * to 191 or more included. A full trigger is DUSA's button tick for tick;
 * a part trigger holds part of the pedal. The pressed flags (+0x84 gas,
 * +0x94 brake) are the trigger past the dead zone.
 *
 * Called from the stick's input routine (06036DFC, 06036E30) with r0 = car,
 * r1 = pad word, r13 = key config, GBR = car (the button brake's release
 * reads the car through it); r1 is kept for the button brake and the
 * steering that follow. The trigger bytes come through the key config's
 * +0xC (gas) and +0x10 (brake), as CCE's did.
 *
 * The entries are rewritten in their own space (0603740E-06037483, nothing
 * else calls them since patch 28); the shared part goes in the cave
 * 06036670-060366EB, the tail of CCE's analog core step (patches/wheel.s)
 * before the speed / rpm function at 060366EC.
 */

int FUN_0603740E(void) asm {
        /* == Ultimate: trigger_pedals == */
    trigger_pedals_trigger_gas:
        mov.l @(12, r13), r2
        mov.b @r2, r2
        extu.b r2, r2  /* the trigger */
        mov #56, r6  /* target: rest */
        mov #8, r3
        cmp/hi r3, r2
        bf/s trigger_pedals_g_go  /* within the dead zone */
        movt r5  /* pressed: past it */
        add #-8, r2  /* the travel past it */
        mov #-16, r3
        extu.b r3, r3  /* 240 */
        cmp/hs r3, r2
        bf trigger_pedals_g_part
        mov r3, r2  /* full travel */
    trigger_pedals_g_part:
        shll2 r2
        shll r2
        mov.w .L_wpool_trigger_pedals_k15, r3
        mulu.w r3, r2
        sts macl, r2
        shlr16 r2  /* travel x 8 / 15 = travel x 128 / 240 */
        add r2, r6
    trigger_pedals_g_go:
        bra trigger_pedals_gas_approach
        nop
    .L_wpool_trigger_pedals_k15:
        .2byte 0x1112  /* 65536 / 15, rounded up: exact for travel x 8 up to 1920 */
        rts
        nop
}
