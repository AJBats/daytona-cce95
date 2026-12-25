/* unused_unqueue_file: CCE's 06005F6C-06005FC7
 * Closes the file in place r4 of the queue. */
    .global unused_unqueue_file
unused_unqueue_file:
    mov.l .L_queue_states_06005F98, r3
    add #-0x4, r15
    mov.l r4, @r15
    add r3, r4
    mov.b @r4, r0
    extu.b r0, r0
    cmp/eq #0x2, r0
    bf .L_06005F8E
    mov.l .L_queue_files_06005FA4, r0
    mov #0x0, r1
    mov.l .L_gfs_close_06005FC4, r2
    mov.b r1, @r4
    mov.l @r15, r4
    shll2 r4
    mov.l @(r0, r4), r4
    jmp @r2
    add #0x4, r15
.L_06005F8E:
    rts
    add #0x4, r15
    .2byte 0xFFFF
    .balign 4
.L_not_loading_06005F94:
    .4byte not_loading
.L_queue_states_06005F98:
    .4byte queue_states
.L_print_hex_06005F9C:
    .4byte print_hex
.L_text_address_06005FA0:
    .4byte text_address
.L_queue_files_06005FA4:
    .4byte queue_files
.L_gfs_get_file_size_06005FA8:
    .4byte gfs_get_file_size
.L_gfs_set_copy_amount_06005FAC:
    .4byte gfs_set_copy_amount
.L_queue_addresses_06005FB0:
    .4byte queue_addresses
.L_gfs_start_read_06005FB4:
    .4byte gfs_start_read
.L_load_result_06005FB8:
    .4byte load_result
.L_read_buff_error_text_06005FBC:
    .4byte read_buff_error_text
.L_print_text_06005FC0:
    .4byte print_text
.L_gfs_close_06005FC4:
    .4byte gfs_close
