/* gfs_step_copy: CCE's 0600B75E-0600B801
 * A step of the copying for the file r4. */
    .global gfs_step_copy
gfs_step_copy:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov r4, r14
    mov.w .L_wpool_0600B780, r0
    sts.l pr, @-r15
    mov.l .L_gfs_memory_0600B784, r13
    add #-0x8, r15
    mov.l @r13, r4
    mov.l @(r0, r4), r4
    cmp/eq r14, r4
    bt .L_0600B790
    tst r4, r4
    bt .L_0600B790
    bra .L_0600B7F8
    mov #0x1, r0
.L_wpool_0600B77C:
    .2byte 0x00C4
.L_wpool_0600B77E:
    .2byte 0x00A8
.L_wpool_0600B780:
    .2byte 0x00B4
    .2byte 0xFFFF
    .balign 4
.L_gfs_memory_0600B784:
    .4byte gfs_memory
.L_gfs_parse_folder_0600B788:
    .4byte gfs_parse_folder
.L_gfs_close_0600B78C:
    .4byte gfs_close
.L_0600B790:
    mov r15, r3
    mov #0x0, r7
    mov.l r3, @-r15
    mov r7, r6
    mov r7, r5
    bsr gfs_get_file_info
    mov r14, r4
    add #0x4, r15
    mov.l @r15, r0
    tst #0x40, r0
    bt .L_0600B7AA
    bra .L_0600B7F8
    mov #0x6, r0
.L_0600B7AA:
    mov r14, r4
    mov.l .L_copy_room_left_0600B894, r3
    jsr @r3
    add #0x6C, r4
    mov r0, r4
    tst r4, r4
    bf .L_0600B7C2
    mov.l .L_copy_only_in_buffer_0600B898, r3
    jsr @r3
    mov r14, r4
    bra .L_0600B7CC
    nop
.L_0600B7C2:
    mov r15, r5
    mov.l .L_copy_run_0600B89C, r3
    add #0x4, r5
    jsr @r3
    mov r14, r4
.L_0600B7CC:
    cmp/eq #0x6, r0
    bf/s .L_0600B7E6
    mov r0, r4
    mov.l @r13, r3
    mov.w .L_wpool_0600B892, r0
    mov.l @(r0, r3), r2
    cmp/eq r14, r2
    bf .L_0600B7F6
    mov.l @r13, r1
    mov #0x0, r3
    mov.w .L_wpool_0600B892, r0
    bra .L_0600B7F6
    mov.l r3, @(r0, r1)
.L_0600B7E6:
    mov.l @r13, r1
    mov.w .L_wpool_0600B892, r0
    mov.l @(r0, r1), r0
    tst r0, r0
    bf .L_0600B7F6
    mov.l @r13, r3
    mov.w .L_wpool_0600B892, r0
    mov.l r14, @(r0, r3)
.L_0600B7F6:
    mov r4, r0
.L_0600B7F8:
    add #0x8, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
