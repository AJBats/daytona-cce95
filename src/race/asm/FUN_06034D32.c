/* FUN_06034D32  0x06034D32-0x06034D8F  (generated naked asm shim) */

/* Ultimate, camera (from DaytonaDecompV2 patches/camera.s):
 * Default chase camera DUSA's way (CCE 06030090 view 2 and 06035EE8; DUSA
 * 0600BB94, 0600BF70, 0602CF96, 060053AC). Assembled into patches/camera.patch
 * by tools/mkpatch.py.
 *
 * Both games build the view as offset + R(world - pivot) and project with
 * screen = k x X / Z. DUSA vs CCE (view 2):
 *   lens k         160 (0xA0)                  224 (0xE0)
 *   pivot          car + 1.0 along camera yaw  car
 *   offset         (0, 0, 5.5)                 (0, -1.6, 7.0)
 *   pitch          car pitch x 0.879 - 18.3 deg,  car pitch / 2 - 6.5 deg
 *                  smoothed 0.219 per 20 Hz tick
 *   roll           car roll x cos(camera yaw - heading), car roll
 *                  smoothed 1/2 per tick
 *   yaw            travel + (heading - travel) / 4 + lead, smoothed 1/2 per
 *                  tick in both; CCE's at 30 Hz, so it caught up 1.5x faster
 * 30 Hz: pitch keeps 0.78125^(2/3) = 0.848 of the gap per tick, roll and yaw
 * 0.5^(2/3) = 0.630.
 * The lens is set for the race in 06034CEC and again by the car's state
 * handler (pit lane); 0x80 in two-player split is kept. Replay cameras and
 * other modes set their own.
 *
 * One player only: two-player split (game mode byte 002FC233 = 2, the test
 * the race lens uses) keeps CCE's camera, DUSA has no split screen. The
 * view table keeps CCE's view 2; the 1P render setup writes DUSA's into it,
 * so view switches move to DUSA's offset, and the 2P setup writes CCE's
 * back. The chase pitch takes DUSA's view-2 pitch as a constant, since the
 * camera may copy the table before the setup runs.
 *
 * Scripted cameras (the rolling start, the pit lane and the others the
 * player at 060308C0 plays: keyframe tables 0604F0D8-0604F3A8) run with the
 * pivot on the car and keyframes (distance, pitch, yaw) that start or end at
 * CCE's chase framing (7.0, -6.5 deg; 21 of them). Their offset y comes
 * from literals (060304E8 at the rolling start, 06030788 in the reset after
 * a script; the pit lane eases it to 0 and back to 0603087C) or stays what
 * the camera had. The chase routine folds DUSA's pivot shift into its
 * offsets (below), so in 1P the setup writes that framing into the chase
 * keyframes (distance 4.550, -18.3 deg) and the y literals (-0.314). The
 * other keyframes are CCE's, made for CCE's y of -1.6: with -0.314 in them
 * the pit lane's side view sat 1.3 units lower, the road's near edge in
 * view. So the scripts keep CCE's y and the blend (script_blend) adds the
 * chase's 1.286 in the measure the chase keyframes have where the script
 * is: all of it at one, none between two of CCE's. The scripts then start
 * and end at the chase framing without a jump, the rolling start too, and
 * their sweeps are CCE's. A race's first script starts from the view's y:
 * the standing starts (Dinosaur Canyon, Seaside) keep the camera's, the view
 * table's, and the rolling start's literal is pointed at the reset's, which
 * the setup sets to it; the setup marks the chase as run, so the blend takes
 * the view's lead out where the keyframes are CCE's. Before, the standing
 * starts' sweeps ran at our chase y, 1.286 below CCE's, and looked up at the
 * car from under the road.
 *
 * CCE's attract demos keep CCE's camera whole: on CCE's own two courses in
 * our attract, and on all five with Options' ATTRACT : CCE. Their shots are
 * CCE's scripts and trackside cameras (none runs the chase routine), made
 * for CCE's framing, lens and projection centre, so the 1P setup writes
 * CCE's there, as the 2P setup does, and the yaw routine takes CCE's
 * halfway step for both (cce_camera).
 *
 * Caves: the yaw routine after patches/ground_pitch.s in the unreferenced
 * 0603C304 function; the chase routine in the unreferenced function at
 * 0603C796 and the setup at 0603C994 (no calls, branches or pointers into
 * them, never executed in 1P and 2P races with pit stops and every view).
 * The chase starts after 0603C796's literals at 0603C7E0-0603C7FB, which
 * 0603C5CC also reads. The blend in 0603CC64-0603CD33, a function only the
 * unreferenced one before it branches to. The replay selectors at 0603CAEC,
 * where patches/reflection.s's two-player routine was.
 *
 * Replays (CCE's, the race run again from its inputs) take CCE's camera
 * whole, as two-player races do: setup_select and chase_select at the end.
 * So does CCE's ending, the victory lane after a top-three finish:
 * ending_select, last.
 */

int FUN_06034D32(void) asm {
        mov.l r14, @-r15
        sts.l pr, @-r15
        mov.l .L_pool_06034D84, r14
        jsr @r14
        mov #0x0, r4
        mov.l .L_pool_06034D7C, r3
        mov.b @r3, r0
        cmp/eq #0x1, r0
        bf .L_06034D4C
        jsr @r14
        mov #0x1, r4
        bra .L_06034D60
        nop
    .L_06034D4C:
        mov.l .L_pool_06034D78, r1
        mov #0x2, r0
        mov.b @r1, r2
        cmp/ge r0, r2
        bf .L_06034D60
        jsr @r14
        mov #0x1, r4
        mov.l .L_pool_06034D88, r2
        jsr @r2
        nop
    .L_06034D60:
        lds.l @r15+, pr
        mov.l .L_pool_06034D8C, r3
        jmp @r3
        mov.l @r15+, r14
    .L_wpool_06034D68:
        .2byte 0x0080
    .L_wpool_06034D6A:
        /* == Ultimate: camera == */
        .2byte 0x00A0  /* race lens, was 0xE0 */
    .L_pool_06034D6C:
        .4byte 0x060527CC
    .L_pool_06034D70:
        .4byte 0x060527D0
    .L_pool_06034D74:
        .4byte 0x060527D4
    .L_pool_06034D78:
        .4byte 0x002FC233
    .L_pool_06034D7C:
        .4byte 0x060540B4
    .L_pool_06034D80:
        .4byte FUN_060456A8
    .L_pool_06034D84:
        .4byte FUN_06037E28
    .L_pool_06034D88:
        .4byte FUN_060394A8
    .L_pool_06034D8C:
        .4byte FUN_0603976C
}
