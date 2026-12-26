/* init_files: CCE's 060191A8-0601925B
 * Sets the file library up for eight open files, empties the queue, prints LOAD INIT.
 * The list of the disc's files is ours: 432 of them at DISC_DIRECTORY (src/shared.s), where CCE had 256 at 002FE800. */
    .global init_files
init_files:
    mov.l r14, @-r15
    mov #0x21, r3
    mov.l .L_not_loading_0601922C, r1
    mov #0x6, r5
    mov.l r13, @-r15
    mov #0x1, r2
    sts.l pr, @-r15
    mov.l .L_boot_step_06019228, r13
    mov.l r3, @r13
    mov.b r2, @r1
    mov.l .L_text_address_06019230, r3
    jsr @r3
    mov #0x2, r4
    mov.l .L_load_init_text_06019234, r4
    mov.l .L_print_text_06019238, r2
    jsr @r2
    mov r0, r5
    mov #0x22, r3
    mov.l .L_queue_next_0601923C, r2
    mov #0x8, r6
    mov.l .L_queue_states_06019240, r4
    mov #0x0, r14
    mov.l r3, @r13
    mov r14, r5
    mov.w r14, @r2
.L_060191DA:
    add #0x2, r5
    mov.b r14, @r4
    extu.w r5, r3
    add #0x1, r4
    cmp/ge r6, r3
    mov.b r14, @r4
    bf/s .L_060191DA
    add #0x1, r4
    mov #0x23, r3
    mov.l .L_gfs_directory_record_06019244, r2
    mov.l r3, @r13
    mov #0x1, r3
    mov r2, r1
    mov.l r3, @r2
    mov #0x6C, r3  /* 432 entries */
    shll2 r3
    mov #0x24, r2
    mov.l r3, @(4, r1)
    mov.l .L_pool_06019248, r3
    mov.l r3, @(8, r1)
    mov.l .L_watch_cd_drive_0601924C, r3
    jsr @r3
    mov.l r2, @r13
    mov.l .L_gfs_directory_record_06019244, r6
    mov #0x26, r1
    mov.l .L_gfs_memory_area_06019250, r5
    mov.l r1, @r13
    mov.l .L_gfs_init_06019254, r3
    jsr @r3
    mov #0x8, r4
    mov #0x25, r2
    mov.l .L_load_result_06019258, r3
    mov.l r2, @r13
    mov.l r14, @r3
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
    .2byte 0xFFFF
    .balign 4
.L_boot_step_06019228:
    .4byte boot_step
.L_not_loading_0601922C:
    .4byte not_loading
.L_text_address_06019230:
    .4byte text_address
.L_load_init_text_06019234:
    .4byte load_init_text
.L_print_text_06019238:
    .4byte print_text
.L_queue_next_0601923C:
    .4byte queue_next
.L_queue_states_06019240:
    .4byte queue_states
.L_gfs_directory_record_06019244:
    .4byte gfs_directory_record
.L_pool_06019248:
    .4byte DISC_DIRECTORY
.L_watch_cd_drive_0601924C:
    .4byte watch_cd_drive
.L_gfs_memory_area_06019250:
    .4byte gfs_memory_area
.L_gfs_init_06019254:
    .4byte gfs_init
.L_load_result_06019258:
    .4byte load_result
