/* car_job: ours, not in CCE
 * Splits the drawing of the computer's cars between the two CPUs. */

    .balign 4
    /* == Ultimate: car_job == */
    /* The slave's job, from slave_draw. */
car_job_slave_cars:
    mov.l .L_pool_car_job_ctx_slave, r4
    bra car_job_cars_body
    mov #1, r8  /* the slave's cars: +0xC1 set */
    /* From the view, before the player car: start the slave's job. */
car_job_car_start:
    mov.l .L_pool_car_job_cars_on_at, r0
    mov.b @r0, r0
    tst r0, r0
    bt car_job_start_out
    mov.l .L_pool_car_job_slave_job_at, r4
    mov.l .L_pool_car_job_job_start_at, r0
    jmp @r0  /* 06007500 returns to the view */
    nop
car_job_start_out:
    rts
    nop
    /* From the view, after the player car: the master's share and the wait. */
car_job_car_share:
    sts.l pr, @-r15
    mov.l .L_pool_car_job_cars_on_at, r0
    mov.b @r0, r0
    tst r0, r0
    bt car_job_share_wait
    mov.l .L_pool_car_job_ctx_master, r4
    bsr car_job_cars_body
    mov #0, r8  /* the master's: +0xC1 clear */
car_job_share_wait:
    mov.l .L_pool_car_job_slave_wait_at, r0
    jmp @r0  /* returns to the view */
    lds.l @r15+, pr
    .balign 4
.L_pool_car_job_ctx_slave:
    .4byte SLAVE_MATRICES
.L_pool_car_job_ctx_master:
    .4byte MASTER_MATRICES
.L_pool_car_job_cars_on_at:
    .4byte RIVALS_ON
.L_pool_car_job_slave_job_at:
    .4byte attract_slave_draw  /* attract's slave_draw, which purges the cache, then slave_cars */
.L_pool_0603E65C:
    /* == Ultimate: car_job == */
.L_pool_car_job_job_start_at:
    .4byte main_run_on_slave
.L_pool_car_job_slave_wait_at:
    .4byte main_wait_slave
    .balign 4
