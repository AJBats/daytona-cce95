/* course_list_choice: ours, not in CCE
 * The list of course blocks to draw: the attract's own while it has one, or the camera's sector's. */

    .balign 4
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
    .balign 4
.L_pool_course_list_list_of_ptr:
    .4byte .L_pool_course_list_list_at + 0x20000000  /* cache-through */
.L_pool_course_list_blk_at:
    .4byte SECTOR_MAP  /* the course's sector map */
    .balign 4
