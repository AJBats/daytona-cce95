/* FUN_06043C20  0x06043C20-0x06043CCB  (generated naked asm shim) */
int FUN_06043C20(void) asm {
        /* == Ultimate: course_list == */
    .L_pool_course_list_list_at:
        .4byte 0x00000000  /* src/attract.c's list, while DUSA's demo plays */
    course_list_course_draw:
        mov.l .L_pool_course_list_attract_at, r0
        mov.b @r0, r0
        tst r0, r0
        mov.l .L_pool_course_list_list_ptr_at, r1
        bf course_list_in_attract
        mov #0, r0
        mov.l r0, @r1  /* no list outside the attract */
    course_list_in_attract:
        mov.l @r1, r0
        tst r0, r0
        bf course_list_own_draw
        mov.l .L_pool_course_list_cce_draw_at, r0
        jmp @r0
        nop
    course_list_own_draw:  /* 06029D8C's steps, with the list for the run */
        sts.l pr, @-r15
        mov.l r4, @-r15
        mov.l .L_pool_course_list_flags_at, r1
        mov.l .L_pool_course_list_clear_at, r0  /* the blocks' drawn flags cleared */
        jsr @r0
        nop
        mov.l .L_pool_course_list_cam_at, r13  /* the camera's sector (as 06029D98-06029DA6) */
        mov.l @r13, r0
        add #32, r0
        mov r0, r14
        mov.l @r13, r13
        mov.l .L_pool_course_list_lookup_at, r0  /* through the view build's own pointer to it */
        mov.l @r0, r0
        jsr @r0
        nop
        mov.l .L_pool_course_list_cam_at, r10  /* the way it looks (06029DA8) */
        mov.l @r10, r10
        mov.l .L_pool_course_list_facing_at, r0
        jsr @r0
        nop
        mov.l .L_pool_course_list_k_14000, r4
        mov.l .L_pool_course_list_context_at, r0
        jsr @r0
        nop
        mov.l @r15+, r4
        mov.l .L_pool_course_list_draw_list_at, r0  /* the list, shared with the slave */
        jsr @r0
        nop
        mov.l .L_pool_course_list_slave_wait_at, r0
        jsr @r0
        nop
        mov.l .L_pool_course_list_k_8000, r4
        mov.l .L_pool_course_list_context_at, r0
        jsr @r0
        nop
        lds.l @r15+, pr
        rts
        nop
        nop  /* align */
    .L_pool_course_list_list_ptr_at:
        .4byte .L_pool_course_list_list_at + 0x20000000  /* cache-through */
    .L_pool_course_list_attract_at:
        .4byte 0x2601335C  /* the attract's demo number, 0 in a race */
    .L_pool_course_list_cce_draw_at:
        .4byte FUN_06029D8C
    .L_pool_course_list_flags_at:
        .4byte 0x0605173C
    .L_pool_course_list_clear_at:
        .4byte FUN_0602AA84
    .L_pool_course_list_cam_at:
        .4byte 0x06052094
    .L_pool_course_list_lookup_at:
        .4byte .L_pool_06029F18  /* the view build's pointer to the sector lookup */
    .L_pool_course_list_facing_at:
        .4byte FUN_0602A958
    .L_pool_course_list_k_14000:
        .4byte 0x00014000
    .L_pool_course_list_context_at:
        .4byte FUN_060456C8
    .L_pool_course_list_draw_list_at:
        .4byte FUN_0602A118
    .L_pool_course_list_slave_wait_at:
        .4byte 0x0600751C
    .L_pool_course_list_k_8000:
        .4byte 0x00008000
    .L_wpool_06043CC0:
        .2byte 0x0605
    .L_wpool_06043CC2:
        .2byte 0x69C0
    .L_wpool_06043CC4:
        .2byte 0x0605
    .L_wpool_06043CC6:
        .2byte 0x69C0
    .L_wpool_06043CC8:
        .2byte 0x0605
    .L_wpool_06043CCA:
        .2byte 0x69C0
}
