/* FUN_0603E60C  0x0603E60C-0x0603E773  (generated naked asm shim) */
int FUN_0603E60C(void) asm {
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
    .L_0603E624:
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
    .L_pool_car_job_ctx_slave:
        .4byte 0x0605450C
    .L_pool_car_job_ctx_master:
        .4byte 0x0605410C
    .L_pool_car_job_cars_on_at:
        .4byte 0x0605160A
    .L_pool_car_job_slave_job_at:
        .4byte attract_slave_draw  /* patches/attract.s's slave_draw, which purges the cache, then slave_cars */
    .L_pool_0603E64C:
        .4byte 0x06051608
    .L_pool_0603E650:
        .4byte 0x0605161B
    .L_pool_0603E654:
        .4byte FUN_0603EE48
    .L_pool_0603E658:
        .4byte FUN_06040B8C
    .L_pool_0603E65C:
        /* == Ultimate: car_job == */
    .L_pool_car_job_job_start_at:
        .4byte 0x06007500
    .L_pool_car_job_slave_wait_at:
        .4byte 0x0600751C
    .L_pool_0603E664:
        .4byte 0x060529AC
    .L_pool_0603E668:
        .4byte 0x060529A8
    .L_0603E66C:
        mov.l .L_pool_0603E688, r1
        mov.b @r1, r1
        tst r1, r1
        bf .L_0603E68C
    .L_0603E674:
        mov.w .L_wpool_0603E686, r0
        dt r7
        bf/s .L_0603E624
        mov.l @(r0, r5), r5
    .L_0603E67C:
        mov.l @r15+, r0
        sub r0, r15
        lds.l @r15+, pr
        rts
        /* == Ultimate: reflection == */
        /* The window copied by the slave (the attract before the first race): the */
        /* master leaves the source, the window and the count in the job's words */
        /* (06005104-0600510C, which the slave's job loop purges before it reads) and */
        /* starts slave_copy (06007500 returns to reflect_tick's caller). The slave */
        /* purges its cache first, as its car job does: it may hold whatever was */
        /* there before PLCAR09.MDL was loaded. */
    reflection_win_copy:
        mov.l .L_pool_reflection_job_args_at, r1
    .L_wpool_0603E686:
        mov.l r3, @(4, r1)
    .L_pool_0603E688:
        mov.l r4, @(8, r1)
        mov.l r6, @(12, r1)
    .L_0603E68C:
        mov.l .L_pool_reflection_slave_copy_at, r4
        mov.l .L_pool_reflection_job_start2_at, r0
        jmp @r0
        nop
    reflection_slave_copy:
        mov.l .L_pool_reflection_job_args_at, r1
        mov.l @(4, r1), r3
        mov.l @(8, r1), r4
        mov.l @(12, r1), r6
        mov.l .L_pool_reflection_ccr_at2, r1
        mov #17, r0
        mov.b r0, @r1  /* cache on, purged */
    reflection_slave_copy_byte:
        mov.b @r3+, r1
        mov.b r1, @r4
        dt r6
        bf/s reflection_slave_copy_byte
        add #1, r4
        rts
        nop
    .L_pool_reflection_job_args_at:
        .4byte 0x06005100
    .L_pool_reflection_slave_copy_at:
        .4byte reflection_slave_copy
    .L_pool_reflection_job_start2_at:
        .4byte 0x06007500
    .L_pool_reflection_ccr_at2:
        .4byte 0xFFFFFE92
        /* == Ultimate: ai_split == */
    ai_split_tick_start:
        sts.l pr, @-r15
        mov.l .L_pool_ai_split_wait_at, r0
        jsr @r0
        nop
        lds.l @r15+, pr
        mov.l .L_pool_ai_split_frc_at, r0
        jmp @r0
        nop
    .L_pool_ai_split_wait_at:
        .4byte 0x0600751C
    .L_pool_ai_split_frc_at:
        .4byte 0x0600730A
        /* == Ultimate: bucket_scan == */
    bucket_scan_scan:
        sts.l pr, @-r15
        mov.l .L_pool_bucket_scan_cmds_at, r7  /* the command table */
        mov #0, r2
        shlr r6  /* pairs */
        add #-4, r5  /* r5: the lower of the pair */
    bucket_scan_scan_pair:
        mov.w @(4, r5), r0
        tst r0, r0
        bf bucket_scan_scan_hi
    bucket_scan_scan_lo:
        mov.w @r5, r0
        tst r0, r0
        bf bucket_scan_scan_lo_hit
    bucket_scan_scan_next:
        dt r6
        bf/s bucket_scan_scan_pair
        add #-8, r5
        lds.l @r15+, pr
        rts
        mov r4, r8
    bucket_scan_scan_hi:
        mov r5, r3
        bsr bucket_scan_scan_link
        add #4, r3
        bra bucket_scan_scan_lo
        nop
    bucket_scan_scan_lo_hit:
        bsr bucket_scan_scan_link
        mov r5, r3
        bra bucket_scan_scan_next
        nop
    bucket_scan_scan_link:  /* r0 the bucket's head, r3 the bucket: CCE's linking */
        mov r4, r1
        shll2 r1
        shll r1
        add r7, r1
        mov.w r0, @(2, r1)  /* the last command links on to the head */
        mov.w r2, @r3  /* the bucket emptied */
        mov.w @(2, r3), r0
        rts
        mov r0, r4  /* its tail the last command */
        nop  /* align */
    .L_pool_bucket_scan_cmds_at:
        .4byte 0x0601B000
        mov.l @(40, r14), r3
        mov.w r0, @(26, r13)
        mov.l r1, @(28, r13)
        mov.l r2, @(32, r13)
        mov.l r3, @(40, r13)
        mov.l .L_pool_0603E764, r1
        mov.l .L_pool_0603E768, r2
        mov.b @r1, r1
        mov.b @r2, r2
        tst r1, r1
        bf .L_0603E744
        tst r2, r2
        bf .L_0603E744
        mov.l .L_pool_0603E76C, r0
        jsr @r0
        nop
    .L_0603E744:
        mov.w @(22, gbr), r0
        mov.w r0, @(22, r13)
        mov.w @(24, gbr), r0
        mov.w r0, @(24, r13)
        mov.l @r15+, r7
        mov.l @r15+, r5
        mov.l @r15+, r4
        mov.l r5, @-r15
        mov.l r7, @-r15
        mov.l .L_pool_0603E770, r0
        jsr @r0
        mov r13, r5
        mov.l @r15+, r7
        mov.l @r15+, r5
        bra .L_0603E674
        ldc.l @r15+, gbr
    .L_pool_0603E764:
        .4byte 0x06051608
    .L_pool_0603E768:
        .4byte 0x0605161B
    .L_pool_0603E76C:
        .4byte FUN_0603EE48
    .L_pool_0603E770:
        .4byte FUN_06040B8C
}
