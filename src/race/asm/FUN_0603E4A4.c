/* FUN_0603E4A4  0x0603E4A4-0x0603E60B  (generated naked asm shim) */

/* Ultimate, car_job (from DaytonaDecompV2 patches/car_job.s):
 * The slave CPU starts on its share of the other cars before the master
 * draws the player car. Assembled into patches/car_job.patch by
 * tools/mkpatch.py.
 *
 * CCE's view (06029A78) draws the player car (06040634, once more for the
 * second car in a two-player race), then the other cars (0603E488): it
 * starts the slave's job (0603E60C, through patches/attract.s's
 * slave_draw), draws its own (0603E4A4) and waits for the slave
 * (0600751C) before the course, which reads the cars' counts by detail
 * (06052A10, from the per-car draw 06040B8C on both CPUs). The master
 * draws the cars with +0xC1 clear, the slave the others, every other car
 * in the list. The slave sat idle through the player car, and the master
 * then waited for it: in the Three Seven attract's grandstand shot
 * (calibrated Mednafen) 1.7-2 ms a tick, the slave idle for the tick's
 * first 5 ms.
 *
 * Now the view starts the slave's job before the player car (car_start),
 * and after it draws the master's share and waits (car_share). Both CPUs
 * walk the list with one routine (0603E4A4; its context, 0605410C for the
 * master, 0605450C for the slave, comes from the caller, and so does r8,
 * the +0xC1 the CPU draws: 0 the master, 1 the slave), so each CPU keeps
 * CCE's cars. That matters: polygons in one depth bucket go the slave's
 * first, then the master's (06057800's and 06057C00's buckets interleave),
 * so the CPU that draws a car decides how it ties with the road and the
 * other cars. A share by first come (TAS claims) was 0.8 ms better in the
 * worst tick but moved cars between CPUs every few ticks, which could
 * flicker the ties; a fixed quarter for the master was 2 ms worse. The
 * player car's drawing shares nothing with the other cars' but the model
 * draw routines, which both CPUs already ran side by side, each with its
 * own context in GBR; the counts at 06052A10 are still read after the
 * wait. The wait is unconditional: with no cars (0605160A clear) the slave
 * is idle or finishing a job the course would wait for.
 *
 * The slave's copy of the routine (0603E60C-0603E773) becomes its entry
 * and a cave, but for the four literals at 0603E64C-0603E65B, which the
 * routine both CPUs run loads (0603E5D6, 0603E5D8, 0603E5E6, 0603E5FE):
 * this file has 0603E60C-0603E64B and 0603E65C-0603E663, patches/
 * reflection.s 0603E684-0603E6BF, patches/ai_split.s 0603E6C0-0603E6D7,
 * patches/bucket_scan.s 0603E6D8-0603E723; 0603E664-0603E683 and
 * 0603E724-0603E773 are free.
 */

int FUN_0603E4A4(void) asm {
        /* == Ultimate: car_job == */
    car_job_cars_body:
        sts.l pr, @-r15  /* unchanged */
        mov.l .L_pool_0603E500, r0
        add r0, r15
        mov r15, r13
        mov.l r0, @-r15
        /* == Ultimate: car_job == */
        nop  /* was mov.l 0605410C,r4: the caller's context */
        mov.l .L_pool_0603E508, r7
        mov.l .L_pool_0603E50C, r5
        mov.b @r7, r7
        mov.l @r5, r5
        tst r7, r7
        bt .L_0603E524
    .L_0603E4BC:
        mov.w .L_wpool_0603E4DE, r0
        mov #0x1, r6
        mov.b @(r0, r5), r1
        mov.w .L_wpool_0603E4E0, r0
        cmp/gt r6, r1
        bf .L_0603E514
        mov.b @(r0, r5), r1
        /* == Ultimate: car_job == */
        cmp/eq r8, r1  /* cmp/eq r8,r1: the car's +0xC1 this CPU's (was tst r1,r1) */
        /* bf next: the other CPU's */
        bf .L_0603E51C
        mov.l r7, @-r15
        mov.l r5, @-r15
        mov.l .L_pool_0603E510, r0
        jsr @r0
        nop
        mov.l @r15+, r5
        bra .L_0603E51C
        mov.l @r15+, r7
    .L_wpool_0603E4DE:
        .2byte 0x0098
    .L_wpool_0603E4E0:
        .2byte 0x00C1
    .L_wpool_0603E4E2:
        .2byte 0x0000
    .L_pool_0603E4E4:
        .4byte 0x0605224C
    .L_pool_0603E4E8:
        .4byte FUN_0603DDAE
    .L_pool_0603E4EC:
        .4byte FUN_0603DEBC
    .L_pool_0603E4F0:
        /* == Ultimate: attract == */
        /* The slave draws its share of the cars (0603E60C, a job the master starts */
        /* from 0603E488) from its own cache. Its AI update purges the cache car by */
        /* car, but the last car's lines stay cached, and src/attract.c then places */
        /* that car anew in the next tick: the slave drew it again from its stale */
        /* lines (the car where it was a tick before, as well as where the master drew */
        /* it). The slave now purges its cache before it draws, as its AI update does. */
        .4byte attract_slave_draw  /* the slave's draw job, was 0603E60C */
    .L_pool_0603E4F4:
        .4byte 0x06007500
    .L_pool_0603E4F8:
        .4byte FUN_0603E4A4
    .L_pool_0603E4FC:
        .4byte 0x0600751C
    .L_pool_0603E500:
        .4byte 0xFFFFFFD0
    .L_pool_0603E504:
        .4byte 0x0605410C
    .L_pool_0603E508:
        .4byte 0x060529AC
    .L_pool_0603E50C:
        .4byte 0x060529A8
    .L_pool_0603E510:
        .4byte FUN_06040B8C
    .L_0603E514:
        mov.l .L_pool_0603E530, r1
        mov.b @r1, r1
        tst r1, r1
        bf .L_0603E534
    .L_0603E51C:
        mov.w .L_wpool_0603E52E, r0
        dt r7
        bf/s .L_0603E4BC
        mov.l @(r0, r5), r5
    .L_0603E524:
        mov.l @r15+, r0
        sub r0, r15
        lds.l @r15+, pr
        rts
        nop
    .L_wpool_0603E52E:
        .2byte 0x0084
    .L_pool_0603E530:
        .4byte 0x06052A05
    .L_0603E534:
        stc.l gbr, @-r15
        mov r5, r14
        ldc r14, gbr
        mov.w @(128, gbr), r0
        mov.l .L_pool_0603E550, r1
        mov r0, r2
        mov.l @(136, gbr), r0
        mov.b @(r0, r2), r0
        mov.b @(r0, r1), r1
        tst r1, r1
        bf .L_0603E554
        ldc.l @r15+, gbr
        bra .L_0603E51C
        nop
    .L_pool_0603E550:
        .4byte 0x0605173C
    .L_0603E554:
        mov.l r4, @-r15
        mov.l r5, @-r15
        mov.l r7, @-r15
        mov #0xC, r1
        mov #0x0, r6
        mov.l r13, @-r15
    .L_0603E560:
        mov.l r6, @r13
        add #0x4, r13
        dt r1
        bf .L_0603E560
        mov.l @r15+, r13
        mov.l @(124, gbr), r0
        shll2 r2
        mov r2, r7
        shll r7
        shll2 r2
        add r7, r2
        add r2, r0
        mov.l @(12, r0), r4
        mov #0x0, r5
        mov r4, r6
        xtrct r5, r4
        exts.w r4, r4
        mov.l @(36, r0), r1
        mov r1, r3
        xtrct r5, r1
        exts.w r1, r1
        mov.l @(96, gbr), r0
        sub r4, r1
        mov r0, r7
        dmuls.l r1, r7
        sts mach, r5
        sts macl, r0
        xtrct r5, r0
        add r4, r0
        mov.w r0, @(12, r13)
        extu.w r6, r4
        exts.w r4, r4
        extu.w r3, r1
        exts.w r1, r1
        sub r4, r1
        dmuls.l r1, r7
        sts mach, r5
        sts macl, r0
        xtrct r5, r0
        add r4, r0
        mov.l @(0, r14), r1
        mov.w r0, @(16, r13)
        mov.w @(14, gbr), r0
        mov.l @(4, r14), r2
        mov.w r0, @(14, r13)
        mov.w @(18, gbr), r0
        mov.l @(8, r14), r3
        mov.w r0, @(18, r13)
        mov.l r1, @(0, r13)
        mov.l r2, @(4, r13)
        mov.l r3, @(8, r13)
        mov.w @(26, r14), r0
        mov.l @(28, r14), r1
        mov.l @(32, r14), r2
        mov.l @(40, r14), r3
        mov.w r0, @(26, r13)
        mov.l r1, @(28, r13)
        mov.l r2, @(32, r13)
        mov.l r3, @(40, r13)
        mov.l .L_pool_0603E64C, r1
        mov.l .L_pool_0603E650, r2
        mov.b @r1, r1
        mov.b @r2, r2
        tst r1, r1
        bf .L_0603E5EC
        tst r2, r2
        bf .L_0603E5EC
        mov.l .L_pool_0603E654, r0
        jsr @r0
        nop
    .L_0603E5EC:
        mov.w @(22, gbr), r0
        mov.w r0, @(22, r13)
        mov.w @(24, gbr), r0
        mov.w r0, @(24, r13)
        mov.l @r15+, r7
        mov.l @r15+, r5
        mov.l @r15+, r4
        mov.l r5, @-r15
        mov.l r7, @-r15
        mov.l .L_pool_0603E658, r0
        jsr @r0
        mov r13, r5
        mov.l @r15+, r7
        mov.l @r15+, r5
        bra .L_0603E51C
        ldc.l @r15+, gbr
}
