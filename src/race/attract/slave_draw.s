/* slave_draw: ours, not in CCE
 * The slave's draw job, with its cache purged first. */

    .balign 4
    /* == Ultimate: attract == */
attract_slave_draw:
    mov.l .L_pool_attract_ccr_at, r1
    mov #17, r0  /* cache on, purge */
    mov.b r0, @r1
    mov.l .L_pool_attract_draw_at, r0
    jmp @r0
    nop
    .balign 4
.L_pool_attract_ccr_at:
    .4byte 0xFFFFFE92
.L_pool_attract_draw_at:
    .4byte car_job_slave_cars
    .balign 4
