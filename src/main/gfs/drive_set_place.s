/* drive_set_place: CCE's 0600E6E4-0600E7E3
 * Moves the file's place, dropping the sectors passed over. */
    .global drive_set_place
drive_set_place:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov r5, r13
    mov.l r11, @-r15
    cmp/pz r13
    sts.l pr, @-r15
    mov r4, r11
    add #-0x4, r15
    mov r11, r14
    mov.l r6, @r15
    bt/s .L_0600E700
    add #0x1C, r14
    mov #0x0, r13
.L_0600E700:
    mov.l @r15, r0
    cmp/eq #0x1, r0
    bf .L_0600E712
    mov r13, r12
    bsr drive_get_place
    mov r14, r4
    mov r0, r13
    bra .L_0600E72C
    add r12, r13
.L_0600E712:
    bsr drive_get_place
    mov r14, r4
    cmp/eq r13, r0
    bf .L_0600E71E
    bra .L_0600E7BA
    mov r13, r0
.L_0600E71E:
    bsr drive_count_in
    mov r14, r4
    mov r0, r12
    cmp/pz r12
    bt .L_0600E72C
    bra .L_0600E7BA
    mov #-0x1, r0
.L_0600E72C:
    mov #0x4C, r0
    mov.l @(r0, r11), r1
    tst r1, r1
    bf .L_0600E76C
    mov.l @(32, r14), r3
    cmp/gt r13, r3
    bt .L_0600E748
    bsr drive_get_place
    mov r14, r4
    cmp/ge r0, r13
    bt .L_0600E748
    mov r13, r12
    mov.l @(32, r14), r3
    sub r3, r12
.L_0600E748:
    cmp/pl r12
    bf .L_0600E764
    mov.l .L_cdr_ask_delete_0600E7D8, r3
    mov r12, r6
    mov #0x0, r5
    jsr @r3
    mov.l @(4, r14), r4
    mov.l .L_cdr_wait_0600E7C8, r2
    jsr @r2
    nop
    tst r0, r0
    bt .L_0600E764
    bra .L_0600E7BA
    mov #-0x1, r0
.L_0600E764:
    mov.l r13, @(32, r14)
    mov #0x0, r3
    bra .L_0600E7AA
    mov.l r3, @(36, r14)
.L_0600E76C:
    mov #0x4C, r0
    mov.l @(r0, r11), r0
    cmp/eq #0x1, r0
    bf .L_0600E7AA
    mov.l @r15, r0
    cmp/eq #0x1, r0
    bf .L_0600E788
    bsr drive_count_in
    mov r14, r4
    mov r0, r12
    cmp/pz r12
    bt .L_0600E788
    bra .L_0600E7BA
    mov #-0x1, r0
.L_0600E788:
    mov.l @(32, r14), r4
    cmp/ge r4, r13
    bf .L_0600E796
    add r4, r12
    add #0x1, r12
    cmp/gt r12, r13
    bf .L_0600E7A4
.L_0600E796:
    bsr drive_empty_buffer
    mov r14, r4
    tst r0, r0
    bt .L_0600E7A2
    bra .L_0600E7BA
    mov #-0x1, r0
.L_0600E7A2:
    mov.l r13, @(32, r14)
.L_0600E7A4:
    mov.l @(32, r14), r3
    sub r3, r13
    mov.l r13, @(36, r14)
.L_0600E7AA:
    mov r14, r4
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    bra drive_get_place
    mov.l @r15+, r14
.L_0600E7BA:
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
    .balign 4
.L_cdr_wait_0600E7C8:
    .4byte cdr_wait
.L_drive_get_fields_0600E7CC:
    .4byte drive_get_fields
.L_copy_struct_bytes_0600E7D0:
    .4byte copy_struct_bytes
.L_cdr_ask_filter_0600E7D4:
    .4byte cdr_ask_filter
.L_cdr_ask_delete_0600E7D8:
    .4byte cdr_ask_delete
.L_pool_0600E7DC:
    .4byte 0x0000FFFF
.L_cdr_ask_size_0600E7E0:
    .4byte cdr_ask_size
