/* FUN_0603E3E8  0x0603E3E8-0x0603E45B  (generated naked asm shim) */
int FUN_0603E3E8(void) asm {
        /* == Ultimate: course_list == */
    course_list_list_of:  /* r2: the camera's record (+4 x its list); r3: the list to draw, or 0 */
        mov.l .L_pool_course_list_list_of_ptr, r0
        mov.l @r0, r3
        tst r3, r3
        bt course_list_record_list
        mov.w @r3, r0  /* an empty one draws nothing (0602A118 counts down from its count) */
        tst r0, r0
        bf course_list_list_done
        rts
        mov #0, r3
    course_list_record_list:
        mov.l @(36, r2), r3
        tst r3, r3
        bt course_list_list_done
        mov.l .L_pool_course_list_blk_at, r0
        mov.l @r0, r0
        add r0, r3
    course_list_list_done:
        rts
        nop
        nop  /* align */
    .L_pool_course_list_list_of_ptr:
        .4byte .L_pool_course_list_list_at + 0x20000000  /* cache-through */
    .L_pool_course_list_blk_at:
        .4byte 0x06054934  /* the course's sector map */
        /* == Ultimate: vdp1x == */
    vdp1x_list_copy:
        mov.l .L_pool_vdp1x_edsr_at, r1
        mov.w @r1, r1
        mova .L_pool_vdp1x_count, r0
        mov #2, r2
        tst r2, r1  /* T: VDP1 still drawing the list this copy replaces */
        mov.l @r0, r2
        movt r1
        add r1, r2
        mov.l r2, @r0
        mov.l .L_pool_vdp1x_race_block_at, r1
        mov.b @r1, r0
        cmp/eq #0x52, r0
        bt/s vdp1x_list_go
        add #10, r1  /* the block's win_upload */
        mov.l .L_pool_vdp1x_copy_at, r1
    vdp1x_list_go:
        jmp @r1
        nop
        nop  /* align */
    .L_pool_vdp1x_edsr_at:
        .4byte 0x25D00010
    .L_pool_vdp1x_count:
        .4byte 0x00000000
    .L_pool_vdp1x_race_block_at:
        .4byte 0x06018700
    .L_pool_vdp1x_copy_at:
        .4byte FUN_06047B90
    .L_pool_0603E448:
        .4byte 0x060529A8
    .L_pool_0603E44C:
        .4byte 0x060529AC
    .L_pool_0603E450:
        .4byte 0xFFFFFE92
    .L_0603E454:
        lds.l @r15+, pr
        rts
        nop
    .L_0603E45A:
        mov.l r0, @-r15
}
