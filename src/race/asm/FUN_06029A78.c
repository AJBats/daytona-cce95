/* FUN_06029A78  0x06029A78-0x06029C9F  (generated naked asm shim) */

/* Ultimate, course_list (from DaytonaDecompV2 patches/course_list.s):
 * DUSA's attract draws the course blocks its recording lists. Assembled into
 * patches/course_list.patch by tools/mkpatch.py.
 *
 * CCE draws the course by the sector under the camera's eye: the view build
 * (06029D8C) draws a run of blocks from the sector's own, as many as the
 * sector's record gives for the way the camera looks, then the blocks the
 * record lists (0602A118). That suits a camera driving down the road. DUSA's
 * attract cameras hang beside it and look every way, and on Seaside
 * Galaxy's opening crane, over the sea beside the bridge, the sector nearest
 * the eye changes between the two roads as the crane moves: the far side's
 * blocks came and went (the user's report, 2026-10-26).
 *
 * src/attract.c now keeps, while DUSA's demo plays, a list of blocks for
 * that frame (CCE's own choice there, and the blocks on screen that CCE
 * draws elsewhere in the shot: tools/attract_vis.py, tools/build_attract.py)
 * and points list_at at it (a count, then block numbers, 16-bit).
 * course_draw stands in for 06029D8C: with a list, it does what 06029D8C
 * does but draws only the list, through 0602A118, which takes it from
 * list_of (master and slave share it as they share a record's list);
 * outside the attract it clears list_at and goes to 06029D8C.
 *
 * Caves: 06043C20-06043CCB and 0603E3E8-0603E459, functions nothing
 * branches to or points at, dead in DaytonaCCEReverse's sweeps and never run
 * in the attract, a 1P race or a 2P race; but the second's literals at
 * 0603E448-0603E453 are loaded by the live AI code at 0603E340 and 0603E394
 * (patches/vdp1x.s leaves them). 0602A118's literals for 0x60 and
 * 0x6E become immediates, and one slot holds list_of.
 */

int FUN_06029A78(void) asm {
        mov.l r14, @-r15
        mov.l r13, @-r15
        mov.l r12, @-r15
        mov.l r11, @-r15
        mov.l r10, @-r15
        mov.l r9, @-r15
        mov.l r8, @-r15
        mov.l r7, @-r15
        mov.l r6, @-r15
        mov.l r5, @-r15
        mov.l r4, @-r15
        mov.l r3, @-r15
        mov.l r2, @-r15
        mov.l r1, @-r15
        mov.l r0, @-r15
        sts.l pr, @-r15
        mov.l .L_pool_06029C1C, r0
        jsr @r0
        nop
        mov.l .L_pool_06029C20, r0
        jsr @r0
        nop
        mov.l .L_pool_06029C24, r0
        mov.b @r0, r0
        tst r0, r0
        bt/s .L_06029ABA
        nop
        mov #0x1, r6
        shll16 r6
        neg r6, r5
        mov.l .L_pool_06029C28, r0
        jsr @r0
        mov r6, r7
    .L_06029ABA:
        mov.l .L_pool_06029C2C, r0
        mov.l @r0, r0
        add #0x14, r0
        mov r0, r5
        mov.l .L_pool_06029C30, r0
        jsr @r0
        nop
        mov.l .L_pool_06029C2C, r8
        mov.l @r8, r8
        mov.w @(16, r8), r0
        mov.l .L_pool_06029C34, r1
        jsr @r1
        neg r0, r0
        mov.w @(12, r8), r0
        mov.l .L_pool_06029C38, r1
        jsr @r1
        neg r0, r0
        mov.w @(14, r8), r0
        mov.l .L_pool_06029C3C, r1
        jsr @r1
        neg r0, r0
        mov.l @(0, r8), r5
        mov.l @(4, r8), r6
        mov.l @(8, r8), r7
        neg r5, r5
        neg r6, r6
        neg r7, r7
        mov.l r7, @-r15
        mov.l r6, @-r15
        mov.l r5, @-r15
        mov.l .L_pool_06029C30, r0
        jsr @r0
        mov r15, r5
        add #0xC, r15
        mov.l .L_pool_06029C2C, r5
        mov.l @r5, r5
        mov.l .L_pool_06029C40, r0
        jsr @r0
        nop
        mov.l .L_pool_06029C44, r5
        mov.l .L_pool_06029C48, r0
        jsr @r0
        nop
        mov.l .L_pool_06029C4C, r5
        mov.l .L_pool_06029C48, r0
        jsr @r0
        nop
        mov.l .L_pool_06029C50, r5
        mov.l .L_pool_06029C48, r0
        jsr @r0
        nop
        mov.l r4, @-r15
        mov.l .L_pool_06029C54, r0
        mov.b @r0, r0
        tst r0, r0
        bt .L_06029B32
        mov.l .L_pool_06029C58, r5
        mov.l .L_pool_06029C5C, r0
        jsr @r0
        nop
    .L_06029B32:
        /* == Ultimate: car_job == */
        /* The view: the slave's job, the player car, then the master's share and */
        /* the wait. */
        mov.l .L_pool_car_job_car_start_at, r0
        jsr @r0
        mov r4, r10  /* the view's r4 (the matrix stack) kept over the calls */
        mov r10, r4
        mov.l .L_pool_car_job_mode_at, r0
        mov.b @r0, r0
        mov #3, r1
        cmp/ge r1, r0
        bf car_job_player1
        mov.l .L_pool_car_job_car2_at, r5
        mov.l @r5, r5
        mov #2, r6
        mov.l .L_pool_car_job_draw_at, r0
        jsr @r0
        nop
    car_job_player1:
        mov.l .L_pool_car_job_car1_at, r5
        mov.l @r5, r5
        mov #44, r0
        mov.l .L_pool_car_job_camera_at, r1
        mov.l @r1, r1
        mov.b @(r0, r1), r0
        tst r0, r0
        bt/s car_job_view1
        mov #0, r6
        mov #1, r6
    car_job_view1:
        mov #49, r0
        mov.b @(r0, r1), r0
        tst r0, r0
        bt car_job_view2
        mov #2, r6
    car_job_view2:
        mov.l .L_pool_car_job_draw_at, r0
        jsr @r0
        nop
        mov.l .L_pool_car_job_car_start_at, r0
        add #20, r0  /* car_share */
        jsr @r0
        mov r4, r10
        mov r10, r4
        nop
        nop
        nop
    .L_06029B84:
        mov.l .L_pool_06029C78, r0
        mov.b @r0, r0
        tst r0, r0
        bt/s .L_06029BBC
        nop
        mov.l .L_pool_06029C7C, r5
        mov.l .L_pool_06029C6C, r6
        mov.l @r6, r6
        mov.l r4, @-r15
        mov.l .L_pool_06029C80, r0
        jsr @r0
        nop
        mov.l @r15+, r4
        mov.l r4, @-r15
        mov.l .L_pool_06029C84, r0
        jsr @r0
        mov #0x0, r5
        mov.l @r15+, r4
        mov.l .L_pool_06029C88, r0
        mov.b @r0, r0
        cmp/eq #0x1, r0
        bt/s .L_06029BBC
        nop
        mov.l r4, @-r15
        mov.l .L_pool_06029C84, r0
        jsr @r0
        mov #0x1, r5
        mov.l @r15+, r4
    .L_06029BBC:
        mov.l .L_pool_06029C8C, r0
        mov.l .L_pool_06029C90, r5
        mov.b @r5, r5
        add r5, r0
        mov.b @r0, r0
        tst r0, r0
        bt/s .L_06029BDA
        nop
        mov.l .L_pool_06029C6C, r5
        mov.l @r5, r5
        mov.l r4, @-r15
        mov.l .L_pool_06029C94, r0
        jsr @r0
        nop
        mov.l @r15+, r4
    .L_06029BDA:
        mov.l @r15+, r4
        mov.l .L_pool_06029C98, r0
        mov r0, r5
        mov r0, r6
        mov r0, r7
        mov.l .L_pool_06029C28, r0
        jsr @r0
        nop
        mov.l .L_pool_06029C50, r5
        mov.l .L_pool_06029C48, r0
        jsr @r0
        nop
        mov.l .L_pool_06029C9C, r0
        jsr @r0
        nop
        lds.l @r15+, pr
        mov.l @r15+, r0
        mov.l @r15+, r1
        mov.l @r15+, r2
        mov.l @r15+, r3
        mov.l @r15+, r4
        mov.l @r15+, r5
        mov.l @r15+, r6
        mov.l @r15+, r7
        mov.l @r15+, r8
        mov.l @r15+, r9
        mov.l @r15+, r10
        mov.l @r15+, r11
        mov.l @r15+, r12
        mov.l @r15+, r13
        mov.l @r15+, r14
        rts
        nop
    .L_pool_06029C1C:
        .4byte FUN_06044D74
    .L_pool_06029C20:
        .4byte FUN_06044D80
    .L_pool_06029C24:
        .4byte 0x06054925
    .L_pool_06029C28:
        .4byte FUN_06044F30
    .L_pool_06029C2C:
        /* == Ultimate: car_job == */
        /* The view's own literals, rewritten unchanged so the code above can name */
        /* them, and its call of 0603E488 pointed at car_start. */
    .L_pool_car_job_camera_at:
        .4byte 0x06052094
    .L_pool_06029C30:
        .4byte FUN_06044E3C
    .L_pool_06029C34:
        .4byte FUN_060450F2
    .L_pool_06029C38:
        .4byte FUN_06045006
    .L_pool_06029C3C:
        .4byte FUN_0604507E
    .L_pool_06029C40:
        .4byte FUN_06029CA0
    .L_pool_06029C44:
        .4byte 0x06051678
    .L_pool_06029C48:
        .4byte FUN_06044DF4
    .L_pool_06029C4C:
        .4byte 0x060516D8
    .L_pool_06029C50:
        .4byte 0x0605450C
    .L_pool_06029C54:
        .4byte 0x060540B4
    .L_pool_06029C58:
        .4byte 0x06052424
    .L_pool_06029C5C:
        .4byte FUN_060405CC
    .L_pool_06029C60:
        /* == Ultimate: car_job == */
    .L_pool_car_job_mode_at:
        .4byte 0x002FC233
    .L_pool_car_job_car2_at:
        .4byte 0x06052244
    .L_pool_car_job_draw_at:
        .4byte FUN_06040634
    .L_pool_06029C6C:
    .L_pool_car_job_car1_at:
        .4byte 0x06052098
    .L_pool_06029C70:
        .4byte 0x0605160A
    .L_pool_06029C74:
        /* == Ultimate: car_job == */
    .L_pool_car_job_car_start_at:
        .4byte car_job_car_start
    .L_pool_06029C78:
        .4byte 0x06054921
    .L_pool_06029C7C:
        .4byte 0x0605173C
    .L_pool_06029C80:
        .4byte FUN_0604208C
    .L_pool_06029C84:
        .4byte FUN_06043384
    .L_pool_06029C88:
        .4byte 0x06054922
    .L_pool_06029C8C:
        .4byte 0x060520C6
    .L_pool_06029C90:
        .4byte 0x0605161C
    .L_pool_06029C94:
        .4byte FUN_06043110
    .L_pool_06029C98:
        .4byte 0x00200000
    .L_pool_06029C9C:
        /* == Ultimate: course_list == */
        .4byte course_list_course_draw  /* the view build's course drawing, was 06029D8C */
}
