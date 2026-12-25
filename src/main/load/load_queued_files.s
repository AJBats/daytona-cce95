/* load_queued_files: CCE's 06005D3C-06005F6B
 * Starts the loading of every file in the queue. */
    .global load_queued_files
load_queued_files:
    mov.l r14, @-r15
    mov #0x0, r4
    mov.l .L_not_loading_06005F94, r3
    mov #0x1, r14
    mov.l r13, @-r15
    mov r4, r0
    mov.l r12, @-r15
    mov #0x0, r12
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    add #-0x14, r15
    mov.l .L_print_hex_06005F9C, r8
    mov.b r4, @r3
    mov.w r0, @(8, r15)
    mov.l .L_queue_states_06005F98, r4
    mov.l .L_text_address_06005FA0, r10
    mov r4, r13
    mov r4, r11
.L_06005D66:
    mov.b @r11, r0
    extu.b r0, r0
    cmp/eq #0x2, r0
    bf .L_06005DD2
    mov r15, r7
    mov.l r12, @(16, r15)
    mov r15, r6
    mov.l .L_queue_files_06005FA4, r9
    mov #0x0, r5
    mov.l .L_gfs_get_file_size_06005FA8, r3
    add #0x4, r7
    add r12, r9
    jsr @r3
    mov.l @r9, r4
    mov.l @r15, r2
    mov.l @(4, r15), r3
    add #-0x1, r2
    mov.l .L_gfs_set_copy_amount_06005FAC, r1
    shll8 r2
    shll2 r2
    shll r2
    add r3, r2
    mov.l r2, @(12, r15)
    mov.l @r15, r5
    jsr @r1
    mov.l @r9, r4
    mov.l @(12, r15), r7
    mov.l .L_queue_addresses_06005FB0, r3
    mov.l @(16, r15), r6
    mov.l @r15, r5
    add r3, r6
    mov.l .L_gfs_start_read_06005FB4, r2
    mov.l @r6, r6
    jsr @r2
    mov.l @r9, r4
    mov.l .L_load_result_06005FB8, r3
    mov r0, r9
    mov.l r14, @r3
    cmp/pz r9
    bt/s .L_06005DD2
    mov.b r14, @r13
    mov #0x5, r5
    jsr @r10
    mov #0xA, r4
    mov.l .L_read_buff_error_text_06005FBC, r4
    mov.l .L_print_text_06005FC0, r3
    jsr @r3
    mov r0, r5
    mov #0x6, r5
    jsr @r10
    mov #0xE, r4
    mov r0, r5
    jsr @r8
    mov r9, r4
.L_06005DD2:
    add #0x1, r13
    mov.w @(8, r15), r0
    add #0x1, r11
    add #0x1, r0
    mov.w r0, @(8, r15)
    mov.b @r11, r0
    extu.b r0, r0
    cmp/eq #0x2, r0
    bf/s .L_06005E4A
    add #0x4, r12
    mov r15, r7
    mov.l r12, @(16, r15)
    mov r15, r6
    mov.l .L_queue_files_06005FA4, r9
    mov #0x0, r5
    mov.l .L_gfs_get_file_size_06005FA8, r3
    add #0x4, r7
    add r12, r9
    jsr @r3
    mov.l @r9, r4
    mov.l @r15, r2
    mov.l @(4, r15), r3
    add #-0x1, r2
    mov.l .L_gfs_set_copy_amount_06005FAC, r1
    shll8 r2
    shll2 r2
    shll r2
    add r3, r2
    mov.l r2, @(12, r15)
    mov.l @r15, r5
    jsr @r1
    mov.l @r9, r4
    mov.l @(12, r15), r7
    mov.l .L_queue_addresses_06005FB0, r3
    mov.l @(16, r15), r6
    mov.l @r15, r5
    add r3, r6
    mov.l .L_gfs_start_read_06005FB4, r2
    mov.l @r6, r6
    jsr @r2
    mov.l @r9, r4
    mov.l .L_load_result_06005FB8, r3
    mov r0, r9
    mov.l r14, @r3
    cmp/pz r9
    bt/s .L_06005E4A
    mov.b r14, @r13
    mov #0x5, r5
    jsr @r10
    mov #0xA, r4
    mov.l .L_read_buff_error_text_06005FBC, r4
    mov.l .L_print_text_06005FC0, r3
    jsr @r3
    mov r0, r5
    mov #0x6, r5
    jsr @r10
    mov #0xE, r4
    mov r0, r5
    jsr @r8
    mov r9, r4
.L_06005E4A:
    add #0x1, r13
    mov.w @(8, r15), r0
    add #0x1, r11
    add #0x1, r0
    mov.w r0, @(8, r15)
    mov.b @r11, r0
    extu.b r0, r0
    cmp/eq #0x2, r0
    bf/s .L_06005EC2
    add #0x4, r12
    mov r15, r7
    mov.l r12, @(16, r15)
    mov r15, r6
    mov.l .L_queue_files_06005FA4, r9
    mov #0x0, r5
    mov.l .L_gfs_get_file_size_06005FA8, r3
    add #0x4, r7
    add r12, r9
    jsr @r3
    mov.l @r9, r4
    mov.l @r15, r2
    mov.l @(4, r15), r3
    add #-0x1, r2
    mov.l .L_gfs_set_copy_amount_06005FAC, r1
    shll8 r2
    shll2 r2
    shll r2
    add r3, r2
    mov.l r2, @(12, r15)
    mov.l @r15, r5
    jsr @r1
    mov.l @r9, r4
    mov.l @(12, r15), r7
    mov.l .L_queue_addresses_06005FB0, r3
    mov.l @(16, r15), r6
    mov.l @r15, r5
    add r3, r6
    mov.l .L_gfs_start_read_06005FB4, r2
    mov.l @r6, r6
    jsr @r2
    mov.l @r9, r4
    mov.l .L_load_result_06005FB8, r3
    mov r0, r9
    mov.l r14, @r3
    cmp/pz r9
    bt/s .L_06005EC2
    mov.b r14, @r13
    mov #0x5, r5
    jsr @r10
    mov #0xA, r4
    mov.l .L_read_buff_error_text_06005FBC, r4
    mov.l .L_print_text_06005FC0, r3
    jsr @r3
    mov r0, r5
    mov #0x6, r5
    jsr @r10
    mov #0xE, r4
    mov r0, r5
    jsr @r8
    mov r9, r4
.L_06005EC2:
    add #0x1, r13
    mov.w @(8, r15), r0
    add #0x1, r11
    add #0x1, r0
    mov.w r0, @(8, r15)
    mov.b @r11, r0
    extu.b r0, r0
    cmp/eq #0x2, r0
    bf/s .L_06005F3A
    add #0x4, r12
    mov r15, r7
    mov.l r12, @(16, r15)
    mov r15, r6
    mov.l .L_queue_files_06005FA4, r9
    mov #0x0, r5
    mov.l .L_gfs_get_file_size_06005FA8, r3
    add #0x4, r7
    add r12, r9
    jsr @r3
    mov.l @r9, r4
    mov.l @r15, r2
    mov.l @(4, r15), r3
    add #-0x1, r2
    mov.l .L_gfs_set_copy_amount_06005FAC, r1
    shll8 r2
    shll2 r2
    shll r2
    add r3, r2
    mov.l r2, @(12, r15)
    mov.l @r15, r5
    jsr @r1
    mov.l @r9, r4
    mov.l @(12, r15), r7
    mov.l .L_queue_addresses_06005FB0, r3
    mov.l @(16, r15), r6
    mov.l @r15, r5
    add r3, r6
    mov.l .L_gfs_start_read_06005FB4, r2
    mov.l @r6, r6
    jsr @r2
    mov.l @r9, r4
    mov.l .L_load_result_06005FB8, r3
    mov r0, r9
    mov.l r14, @r3
    cmp/pz r9
    bt/s .L_06005F3A
    mov.b r14, @r13
    mov #0x5, r5
    jsr @r10
    mov #0xA, r4
    mov.l .L_read_buff_error_text_06005FBC, r4
    mov.l .L_print_text_06005FC0, r3
    jsr @r3
    mov r0, r5
    mov #0x6, r5
    jsr @r10
    mov #0xE, r4
    mov r0, r5
    jsr @r8
    mov r9, r4
.L_06005F3A:
    add #0x1, r13
    mov.w @(8, r15), r0
    add #0x4, r12
    add #0x1, r0
    mov #0x8, r3
    mov.w r0, @(8, r15)
    extu.w r0, r0
    cmp/ge r3, r0
    bt/s .L_06005F52
    add #0x1, r11
    bra .L_06005D66
    nop
.L_06005F52:
    mov r9, r0
    mov.l .L_not_loading_06005F94, r1
    mov.b r14, @r1
    add #0x14, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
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
