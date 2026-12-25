/* clear_file_queue: CCE's 06005B5E-06005C0F
 * Closes every open file and empties the queue. */
    .global clear_file_queue
clear_file_queue:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov #0x0, r14
    mov.l .L_queue_next_06005BC8, r3
    mov.l .L_gfs_close_all_06005C0C, r2
    jsr @r2
    mov.w r14, @r3
    mov.l .L_queue_states_06005BCC, r7
    mov r14, r6
    mov r7, r4
    mov r7, r5
    mov #0x8, r7
.L_06005B76:
    mov.b @r5, r0
    tst r0, r0
    bt/s .L_06005B80
    add #0x1, r6
    mov.b r14, @r4
.L_06005B80:
    add #0x1, r5
    mov.b @r5, r0
    tst r0, r0
    bt/s .L_06005B8C
    add #0x1, r4
    mov.b r14, @r4
.L_06005B8C:
    add #0x1, r6
    add #0x1, r5
    mov.b @r5, r0
    tst r0, r0
    bt/s .L_06005B9A
    add #0x1, r4
    mov.b r14, @r4
.L_06005B9A:
    add #0x1, r6
    add #0x1, r5
    mov.b @r5, r0
    tst r0, r0
    bt/s .L_06005BA8
    add #0x1, r4
    mov.b r14, @r4
.L_06005BA8:
    add #0x1, r6
    add #0x1, r4
    extu.w r6, r3
    cmp/ge r7, r3
    bf/s .L_06005B76
    add #0x1, r5
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
    .2byte 0xFFFF
    .balign 4
    .4byte not_loading
.L_print_text_06005BC0:
    .4byte print_text
.L_text_address_06005BC4:
    .4byte text_address
.L_queue_next_06005BC8:
    .4byte queue_next
.L_queue_states_06005BCC:
    .4byte queue_states
.L_queue_files_06005BD0:
    .4byte queue_files
    .4byte gfs_name_to_id
    .4byte gfs_open
    .4byte gfs_set_copy_amount
    .4byte gfs_get_file_size
    .4byte gfs_start_read
    .4byte load_error_text
.L_print_hex_06005BEC:
    .4byte print_hex
.L_load_result_06005BF0:
    .4byte load_result
    .4byte max_request_16_text
.L_load_file_now_06005BF8:
    .4byte load_file_now
.L_gfs_step_06005BFC:
    .4byte gfs_step
.L_gfs_close_06005C00:
    .4byte gfs_close
.L_gfs_stop_06005C04:
    .4byte gfs_stop
.L_abort_error_text_06005C08:
    .4byte abort_error_text
.L_gfs_close_all_06005C0C:
    .4byte gfs_close_all
