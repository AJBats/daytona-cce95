/* unused_stop_file: CCE's 06005B20-06005B5D
 * Stops the file being loaded, prints an error, and clears the queue. */
    .global unused_stop_file
unused_stop_file:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov.l .L_load_file_now_06005BF8, r3
    mov.l @r3, r4
    tst r4, r4
    bt .L_06005B58
    mov.l .L_gfs_stop_06005C04, r2
    jsr @r2
    nop
    mov r0, r14
    cmp/pz r14
    bt .L_06005B58
    mov.l .L_text_address_06005BC4, r2
    mov #0x9, r5
    jsr @r2
    mov #0xA, r4
    mov.l .L_abort_error_text_06005C08, r4
    mov.l .L_print_text_06005BC0, r3
    jsr @r3
    mov r0, r5
    mov.l .L_text_address_06005BC4, r2
    mov #0xA, r5
    jsr @r2
    mov #0xE, r4
    mov.l .L_print_hex_06005BEC, r3
    mov r0, r5
    jsr @r3
    mov r14, r4
.L_06005B58:
    lds.l @r15+, pr
    bra clear_file_queue
    mov.l @r15+, r14
