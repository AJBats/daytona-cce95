/* ai_cars_master: CCE's 0603E340-0603E393
 * The computer's cars, the master CPU's share: runs each car's routine for its detail level. */

/* Ultimate, ai_split:
 * The slave CPU updates three of every four AI cars, and the next tick
 * waits for it before it starts.
 *
 * After the race program the master starts the slave on its half of CCE's
 * AI cars (0603E394) and updates its own (0603E340), every other car in
 * the list by its +0xC1, then marks the list ready without waiting for the
 * slave. In the Three Seven attract (calibrated Mednafen) that was the
 * master's last 3.8 ms of the tick, against a deadline it missed by a
 * fraction of that, while the slave sat idle for the last 6 ms. Now each
 * loop takes its cars by their place from the list's end (r13): the master
 * every fourth (r13 a multiple of 4), the slave the rest. +0xC1 still
 * splits the cars' drawing (car_job).
 *
 * The slave's longer share may run on past the list going out, as its
 * half did when it had the dearer cars, but it must be done before the
 * next tick moves or places any car (src/attract.c's placing, then the
 * AI's own reads): the race program's first call, the timer zeroed
 * (0600730A from 06028170), now first waits for the slave (0600751C),
 * which is idle by then unless it is still on the AI.
 */

    .global ai_cars_master
ai_cars_master:
    mov.l .L_pool_0603E448, r4
    mov.l .L_AI_CAR_COUNT_0603E44C, r5
    mov.l @r4, r14
    mov.b @r5, r13
    tst r13, r13
    bf .L_0603E350
    rts
    nop
.L_0603E350:
    sts.l pr, @-r15
    mov.l .L_pool_0603E450, r1  /* as in ai_cars_slave */
    mov #0x11, r0
    mov.b r0, @r1
.L_0603E352:
    ldc r14, gbr
    mov.l .L_arcade_ai_slave, r1
    mov.b @r1, r1
    tst r1, r1
    bf .L_ai_master_keep_cache
    mov.l .L_pool_0603E450, r1
    mov #0x11, r0
    mov.b r0, @r1
.L_ai_master_keep_cache:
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
.L_base_0603E388:  /* the table below counts from here */
.L_0603E378:
    mov.l @(132, gbr), r0
    mov.l @r15+, r13
.L_0603E37C:
    mov r0, r14
    dt r13
    bf .L_0603E352
    mov.l .L_pool_0603E450, r1  /* no lines of cars the slave is moving stay in the cache */
    mov #0x11, r0
    lds.l @r15+, pr
    rts
    mov.b r0, @r1
    .balign 4
.L_pool_0603E388:
    /* == Ultimate: attract == */
    /* CCE's AI update for its cars (a routine per detail level, +0x98, through */
    /* the tables at 0603E388 on the master and 0603E3DC on the slave) runs after */
    /* src/attract.c has placed them, and moved them on by CCE's own state: a step */
    /* along CCE's path, and the pitch and roll of the road where CCE had the car. */
    /* The routine also prepares the car for drawing, so it still runs, but every */
    /* level now goes through ai_gate: while attract.c holds the cars (ai_hold, in */
    /* the attract only) it puts the car's position and angles back as they were */
    /* placed once the routine is done; otherwise it goes straight on to CCE's */
    /* routine. */
    .2byte attract_ai_gate - .L_base_0603E388  /* ai_gate - 0603E378 (the master's bsrf), levels 0-5 */
    .2byte attract_ai_gate - .L_base_0603E388
    .2byte attract_ai_gate - .L_base_0603E388
    .2byte attract_ai_gate - .L_base_0603E388
    .2byte attract_ai_gate - .L_base_0603E388
    .2byte attract_ai_gate - .L_base_0603E388
