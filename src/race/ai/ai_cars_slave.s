/* ai_cars_slave: CCE's 0603E394-0603E3E7
 * The computer's cars, the slave CPU's share. */
    .global ai_cars_slave
ai_cars_slave:
    mov.l .L_pool_0603E448, r4
    mov.l .L_AI_CAR_COUNT_0603E44C, r5
    mov.l @r4, r14
    mov.b @r5, r13
    tst r13, r13
    bf .L_0603E3A4
    rts
    nop
.L_0603E3A4:
    sts.l pr, @-r15
    /* With the arcade's AI the cache is emptied once, not before each car, which had every car load the code anew. It
     * is enough: no car's step reads another computer's car, and the other CPU changes nothing else it reads. */
    mov.l .L_pool_0603E450, r1
    mov #0x11, r0
    mov.b r0, @r1
.L_0603E3A6:
    ldc r14, gbr
    mov.l .L_arcade_ai_slave, r1
    mov.b @r1, r1
    tst r1, r1
    bf .L_ai_slave_keep_cache
    mov.l .L_pool_0603E450, r1
    mov #0x11, r0
    mov.b r0, @r1
.L_ai_slave_keep_cache:
    /* == Ultimate: ai_split == */
    mov r13, r0  /* the slave's loop: the others (its bt skips the master's) */
    tst #3, r0  /* tst #3,r0 */
    mov.l @(132, gbr), r0
    bt .L_0603E3D0
    clrmac
    mov.b @(152, gbr), r0
    mov.l @(0, r14), r5
    mov r0, r7
    mov.l @(8, r14), r6
    mova .L_pool_0603E3DC, r0
    shll r7
    mov.w @(r0, r7), r0
    mov #0x0, r8
    bsrf r0
    mov.l r13, @-r15
.L_base_0603E3DC:  /* the table below counts from here */
.L_0603E3CC:
    mov.l @(132, gbr), r0
    mov.l @r15+, r13
.L_0603E3D0:
    mov r0, r14
    dt r13
    bf .L_0603E3A6
    lds.l @r15+, pr
    rts
    nop
    .balign 4
.L_pool_0603E3DC:
    /* == Ultimate: attract == */
    .2byte attract_ai_gate - .L_base_0603E3DC  /* ai_gate - 0603E3CC (the slave's bsrf), levels 0-5 */
    .2byte attract_ai_gate - .L_base_0603E3DC
    .2byte attract_ai_gate - .L_base_0603E3DC
    .2byte attract_ai_gate - .L_base_0603E3DC
    .2byte attract_ai_gate - .L_base_0603E3DC
    .2byte attract_ai_gate - .L_base_0603E3DC
    .balign 4
.L_pool_0603E448:
    .4byte AI_CARS_FIRST
.L_AI_CAR_COUNT_0603E44C:
    .4byte AI_CAR_COUNT
.L_arcade_ai_slave:
    .4byte ARCADE_AI + 14  /* 1 in a race with the arcade's */
.L_pool_0603E450:
    .4byte SH2_CCR
