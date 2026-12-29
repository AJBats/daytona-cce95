/* ai_early: ours, not in CCE
 * In one-player races the master CPU steps its computer's cars while the slave is still drawing the course.
 *
 * Both CPUs draw the course, and the slave is often the last to finish, by up to 2.5 ms. The master waited for it
 * at the end of draw_course, and only stepped the computer's cars after the frame's commands were linked. On a full
 * tick that made it miss the frame, or the slave, which gets its cars after the master's preparation, ran on into
 * the next tick, and the master waited there.
 *
 * Now the master goes on without that wait: the HUD first, as before, then the computer's cars, for as long as
 * the slave still draws: the preparation (ai_cars_step up to where it starts the slave), then its own cars, one by
 * one. When the slave is done they link the commands, and the task of the computer's cars (ai_cars_task) starts the
 * slave on its cars and does what the master has left. Everything a car's step reads is as it was, so they drive the same:
 * nothing between the HUD and the task touches a car, and no car's step looks at another computer's car.
 *
 * Only when the task is sure to run them in this tick and is the first of the tasks. Two players, link and XBAND
 * races, the attract and the ending are as they were. With AUTOPILOT_ON the preparation reads SECTORS_DRAWN, which
 * the slave is still writing.
 */

    .balign 4
ai_early_may:  /* T: whether the task is about to step the cars of a one-player race */
    mov.l .L_ai_early_paused, r1
    mov.b @r1, r2
    mov.l .L_ai_early_debug_camera, r1
    mov.b @r1, r0
    or r0, r2
    mov.l .L_ai_early_restart, r1
    mov.b @r1, r0
    or r0, r2
    mov.l .L_ai_early_autopilot, r1
    mov.b @r1, r0
    or r0, r2
    mov.l .L_ai_early_attract, r1
    mov.b @r1, r0
    or r0, r2
    mov.l .L_ai_early_result, r1
    mov.b @r1, r0
    or r0, r2
    mov.l .L_ai_early_mode, r1
    mov.b @r1, r0
    shlr r0  /* 0 and 1 are one player's */
    or r0, r2
    tst r2, r2
    bf ai_early_not
    mov.l .L_ai_early_tasks, r1
    mov.l @r1, r1
    tst r1, r1
    bt ai_early_not
    mov.l @(12, r1), r0  /* what the first task calls */
    mov.l .L_ai_early_task, r2
    cmp/eq r2, r0
    bf ai_early_not
    add #0x10, r1
    mov.b @(2, r1), r0  /* its state: 4 steps the cars */
    rts
    cmp/eq #0x4, r0
ai_early_not:
    rts
    clrt

ai_early_course_wait:  /* draw_course's waits for the slave: the master goes on from the one at the end if it can */
    mov.l .L_ai_early_slave, r1
    mov.l @r1, r0
    mov.l .L_ai_early_last_job, r1  /* the slave's last job of the course */
    cmp/eq r1, r0
    bf ai_early_wait
    sts.l pr, @-r15
    bsr ai_early_may
    nop
    lds.l @r15+, pr
    bf ai_early_wait
    rts
    nop
ai_early_wait:
    mov.l .L_ai_early_wait_slave, r0
    jmp @r0
    nop

ai_early_frame_end:  /* before the commands are linked: the cars while the slave draws, then waits for it */
    sts.l pr, @-r15
    bsr ai_early_may
    nop
    bf ai_early_frame_wait
    mov.l .L_ai_early_slave, r1
    mov.l @r1, r0
    tst r0, r0
    bt ai_early_frame_wait
    stc.l gbr, @-r15
    mov.l r8, @-r15
    mov.l r9, @-r15
    mov.l r10, @-r15
    mov.l r11, @-r15
    mov.l r12, @-r15
    mov.l r13, @-r15
    mov.l r14, @-r15
    mova .L_ai_early_begun, r0
    mov #1, r1
    mov.l r1, @r0
    mov.l .L_ai_early_step, r0
    jsr @r0
    nop
    mov.l .L_ai_early_first, r0
    mov.l @r0, r14
    mov.l .L_ai_early_count, r0
    mov.b @r0, r13
    bsr ai_early_cars
    mov #1, r10
    mova .L_ai_early_begun, r0
    mov.l r14, @(4, r0)
    mov.l r13, @(8, r0)
    mov.l @r15+, r14
    mov.l @r15+, r13
    mov.l @r15+, r12
    mov.l @r15+, r11
    mov.l @r15+, r10
    mov.l @r15+, r9
    mov.l @r15+, r8
    ldc.l @r15+, gbr
ai_early_frame_wait:
    bra ai_early_wait
    lds.l @r15+, pr

ai_early_start_slave:  /* ai_cars_step's call of run_on_slave, after the preparation */
    mova .L_ai_early_begun, r0
    mov.l @r0, r0
    tst r0, r0
    bf ai_early_prepared
    mov.l .L_ai_early_run_on_slave, r0
    jmp @r0
    nop
ai_early_prepared:  /* the slave still draws: returns from ai_cars_step, as its end does */
    mov.l @r15+, r0
    sub r0, r15
    lds.l @r15+, pr
    rts
    nop

ai_early_task_step:  /* the task's ai_cars_step: the whole, or what is left */
    mova .L_ai_early_begun, r0
    mov.l @r0, r1
    tst r1, r1
    bf ai_early_rest
    mov.l .L_ai_early_step, r0
    jmp @r0
    nop
ai_early_rest:
    sts.l pr, @-r15
    mov #0, r1
    mov.l r1, @r0
    mov.l @(4, r0), r14
    mov.l @(8, r0), r13
    mov.l .L_ai_early_cars_slave, r4
    mov.l .L_ai_early_run_on_slave, r0
    jsr @r0
    nop
    bsr ai_early_cars
    mov #0, r10
    mov.l .L_ai_early_ccr, r1  /* no lines of cars the slave is moving stay in the cache */
    mov #0x11, r0
    lds.l @r15+, pr
    rts
    mov.b r0, @r1

/* The master's cars from r14 on, r13 of them left with the slave's, as ai_cars_master runs them. With r10 not 0
 * only while the slave is at work: r14 and r13 say where it stopped. */
ai_early_cars:
    sts.l pr, @-r15
    mov.l .L_ai_early_ccr, r1  /* as in ai_cars_slave */
    mov #0x11, r0
    mov.b r0, @r1
ai_early_next:
    tst r13, r13
    bt ai_early_cars_done
    ldc r14, gbr
    mov r13, r0
    tst #3, r0
    bf ai_early_skip
    tst r10, r10
    bt ai_early_run
    mov.l .L_ai_early_slave, r1
    mov.l @r1, r0
    tst r0, r0
    bt ai_early_cars_done
ai_early_run:
    mov.l .L_ai_early_arcade, r1
    mov.b @r1, r1
    tst r1, r1
    bf ai_early_keep_cache
    mov.l .L_ai_early_ccr, r1
    mov #0x11, r0
    mov.b r0, @r1
ai_early_keep_cache:
    clrmac
    mov.b @(152, gbr), r0
    mov.l @(0, r14), r5
    mov r0, r7
    mov.l @(8, r14), r6
    shll r7
    mov.l r10, @-r15
    mov.l r13, @-r15
    mov.l .L_ai_early_gate, r0
    jsr @r0
    mov #0x0, r8
    mov.l @r15+, r13
    mov.l @r15+, r10
ai_early_skip:
    mov.l @(132, gbr), r0
    mov r0, r14
    bra ai_early_next
    dt r13
ai_early_cars_done:
    lds.l @r15+, pr
    rts
    nop
    .balign 4
.L_ai_early_begun:
    .4byte 0  /* 1: the preparation of this tick's step is done */
.L_ai_early_car:
    .4byte 0  /* the car the master goes on with, and how many are left from it on */
.L_ai_early_left:
    .4byte 0
.L_ai_early_paused:
    .4byte PAUSED
.L_ai_early_debug_camera:
    .4byte DEBUG_CAMERA_ON
.L_ai_early_restart:
    .4byte RESTART_ASKED
.L_ai_early_autopilot:
    .4byte AUTOPILOT_ON
.L_ai_early_attract:
    .4byte IS_ATTRACT
.L_ai_early_result:
    .4byte RACE_RESULT
.L_ai_early_mode:
    .4byte SHARED_MODE
.L_ai_early_tasks:
    .4byte main_TASK_LIST
.L_ai_early_task:
    .4byte ai_cars_task
.L_ai_early_wait_slave:
    .4byte main_wait_slave
.L_ai_early_run_on_slave:
    .4byte main_run_on_slave
.L_ai_early_slave:
    .4byte THROUGH + SLAVE_ROUTINE  /* the slave's routine, 0 once it is done */
.L_ai_early_last_job:
    .4byte draw_sector_list_slave
.L_ai_early_step:
    .4byte tween_ai_cars_step
.L_ai_early_first:
    .4byte AI_CARS_FIRST
.L_ai_early_count:
    .4byte AI_CAR_COUNT
.L_ai_early_cars_slave:
    .4byte ai_cars_slave
.L_ai_early_gate:
    .4byte attract_ai_gate
.L_ai_early_arcade:
    .4byte ARCADE_AI + 14  /* 1 in a race with the arcade's */
.L_ai_early_ccr:
    .4byte SH2_CCR
