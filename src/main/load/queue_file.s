/* queue_file: CCE's 06005C10-06005D3B
 * Opens the file r4 and puts it in the queue of eight, to be loaded to r5 by load_queued_files. r0
 * is its place, or -1. */
    .global queue_file
queue_file:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_print_text_06005D08, r12
    add #-0xC, r15
    mov.l .L_text_address_06005D0C, r13
    mov.l r5, @(8, r15)
    mov.l .L_queue_next_06005D10, r14
    mov.w @r14, r3
    mov.l .L_queue_states_06005D14, r0
    extu.w r3, r3
    mov.b @(r0, r3), r2
    extu.b r2, r2
    tst r2, r2
    bf/s .L_06005CCA
    mov r4, r11
    mov.w @r14, r9
    mov.l .L_queue_files_06005D18, r10
    extu.w r9, r9
    mov.w @r14, r3
    extu.w r3, r3
    mov.l .L_gfs_name_to_id_06005D1C, r2
    shll2 r3
    add r10, r3
    mov r3, r8
    jsr @r2
    mov r11, r4
    mov.l .L_gfs_open_06005D20, r3
    jsr @r3
    mov r0, r4
    mov r15, r7
    mov.l .L_gfs_get_file_size_06005D24, r3
    mov r15, r6
    mov.l r0, @r8
    mov #0x0, r5
    mov.w @r14, r0
    add #0x4, r7
    extu.w r0, r0
    shll2 r0
    jsr @r3
    mov.l @(r0, r10), r4
    mov.l @r15, r5
    mov.w @r14, r0
    mov.l .L_gfs_start_cd_read_06005D28, r3
    extu.w r0, r0
    shll2 r0
    jsr @r3
    mov.l @(r0, r10), r4
    mov r0, r10
    cmp/pz r10
    bt .L_06005CAA
    mov #0x5, r5
    jsr @r13
    mov #0xA, r4
    mov.l .L_cdread_error_text_06005D2C, r4
    jsr @r12
    mov r0, r5
    mov #0x6, r5
    jsr @r13
    mov #0xE, r4
    mov r0, r5
    mov.l .L_print_hex_06005D30, r3
    jsr @r3
    mov r10, r4
    mov #0x7, r5
    jsr @r13
    mov #0xE, r4
    mov r0, r5
    jsr @r12
    mov r11, r4
    bra .L_06005CF0
    nop
.L_06005CAA:
    mov #0x2, r2
    mov.w @r14, r3
    extu.w r3, r3
    mov.l .L_queue_states_06005D14, r0
    mov.b r2, @(r0, r3)
    mov.w @r14, r3
    extu.w r3, r3
    mov.l .L_queue_addresses_06005D34, r0
    shll2 r3
    mov.l @(8, r15), r2
    mov.l r2, @(r0, r3)
    mov.w @r14, r0
    add #0x1, r0
    and #0x7, r0
    bra .L_06005CF0
    mov.w r0, @r14
.L_06005CCA:
    mov #0x5, r5
    jsr @r13
    mov #0xA, r4
    mov.l .L_cdread_error_text_06005D2C, r4
    jsr @r12
    mov r0, r5
    mov #0x6, r5
    jsr @r13
    mov #0xA, r4
    mov.l .L_max_request_16_text_06005D38, r4
    jsr @r12
    mov r0, r5
    mov #0x7, r5
    jsr @r13
    mov #0xE, r4
    mov r0, r5
    jsr @r12
    mov r11, r4
    mov #-0x1, r9
.L_06005CF0:
    mov r9, r0
    add #0xC, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
    .2byte 0xFFFF
    .balign 4
.L_print_text_06005D08:
    .4byte print_text
.L_text_address_06005D0C:
    .4byte text_address
.L_queue_next_06005D10:
    .4byte queue_next
.L_queue_states_06005D14:
    .4byte queue_states
.L_queue_files_06005D18:
    .4byte queue_files
.L_gfs_name_to_id_06005D1C:
    .4byte gfs_name_to_id
.L_gfs_open_06005D20:
    .4byte gfs_open
.L_gfs_get_file_size_06005D24:
    .4byte gfs_get_file_size
.L_gfs_start_cd_read_06005D28:
    .4byte gfs_start_cd_read
.L_cdread_error_text_06005D2C:
    .4byte cdread_error_text
.L_print_hex_06005D30:
    .4byte print_hex
.L_queue_addresses_06005D34:
    .4byte queue_addresses
.L_max_request_16_text_06005D38:
    .4byte max_request_16_text
