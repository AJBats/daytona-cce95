/* FUN_0603E340  0x0603E340-0x0603E393  (generated naked asm shim) */

/* Ultimate, ai_split (from DaytonaDecompV2 patches/ai_split.s):
 * The slave CPU updates three of every four AI cars, and the next tick
 * waits for it before it starts. Assembled into patches/ai_split.patch by
 * tools/mkpatch.py.
 *
 * After the race program the master starts the slave on its half of CCE's
 * AI cars (0603E394) and updates its own (0603E340), every other car in
 * the list by its +0xC1, then marks the list ready without waiting for the
 * slave. In the Three Seven attract (calibrated Mednafen) that was the
 * master's last 3.8 ms of the tick, against a deadline it missed by a
 * fraction of that, while the slave sat idle for the last 6 ms. Now each
 * loop takes its cars by their place from the list's end (r13): the master
 * every fourth (r13 a multiple of 4), the slave the rest. +0xC1 still
 * splits the cars' drawing (patches/car_job.s).
 *
 * The slave's longer share may run on past the list going out, as its
 * half did when it had the dearer cars, but it must be done before the
 * next tick moves or places any car (src/attract.c's placing, then the
 * AI's own reads): the race program's first call, the timer zeroed
 * (0600730A from 06028170), now first waits for the slave (0600751C),
 * which is idle by then unless it is still on the AI.
 */

int FUN_0603E340(void) asm {
        mov.l .L_pool_0603E448, r4
        mov.l .L_pool_0603E44C, r5
        mov.l @r4, r14
        mov.b @r5, r13
        tst r13, r13
        bf .L_0603E350
        rts
        nop
    .L_0603E350:
        sts.l pr, @-r15
    .L_0603E352:
        ldc r14, gbr
        mov.l .L_pool_0603E450, r1
        mov #0x11, r0
        mov.b r0, @r1
        /* == Ultimate: ai_split == */
        mov r13, r0  /* was mov.b @(193,gbr),r0 */
        tst #3, r0  /* tst #3,r0 (was tst r0,r0): every fourth car the master's */
        mov.l @(132, gbr), r0
        bf .L_0603E37C
        clrmac
        mov.b @(152, gbr), r0
        mov.l @(0, r14), r5
        mov r0, r7
        mov.l @(8, r14), r6
        mova .L_pool_0603E388, r0
        shll r7
        mov.w @(r0, r7), r0
        mov #0x0, r8
        bsrf r0
        mov.l r13, @-r15
    .L_0603E378:
        mov.l @(132, gbr), r0
        mov.l @r15+, r13
    .L_0603E37C:
        mov r0, r14
        dt r13
        bf .L_0603E352
        lds.l @r15+, pr
        rts
        nop
    .dispatch_table .L_pool_0603E388
        /* == Ultimate: attract == */
        /* CCE's AI update for its cars (a routine per detail level, +0x98, through */
        /* the tables at 0603E388 on the master and 0603E3DC on the slave) runs after */
        /* src/attract.c has placed them, and moved them on by CCE's own state: a step */
        /* along CCE's path, and the pitch and roll of the road where CCE had the car. */
        /* The routine also prepares the car for drawing, so it still runs, but every */
        /* level now goes through ai_gate: while attract.c holds the cars (ai_hold, in */
        /* the attract only) it puts the car's position and angles back as they were */
        /* placed once the routine is done; otherwise it goes straight on to CCE's */
        /* routine. Cave: 0603CD34-0603CDD7, a function nothing branches to or points */
        /* at, dead in DaytonaCCEReverse's sweeps and never run (master CPU code log) */
        /* in the attract, a 1P race or a 2P race. */
    .case attract_ai_gate  /* ai_gate - 0603E378 (the master's bsrf), levels 0-5 */
    .case attract_ai_gate
    .case attract_ai_gate
    .case attract_ai_gate
    .case attract_ai_gate
    .case attract_ai_gate
    .end_dispatch
}
