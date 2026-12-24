/* drive_take_buffer: CCE's 0600E488-0600E563
 * Takes a filter and a part of the CD's buffer for a file. */
    .global drive_take_buffer
drive_take_buffer:
    mov.l r14, @-r15
    mov r4, r5
    mov.l r13, @-r15
    mov r4, r14
    sts.l pr, @-r15
    mov #0x0, r13
    add #-0x10, r15
    add #0x1C, r14
    mov.l r13, @r14
    mov #0x1, r3
    mov.l r3, @(24, r14)
    mov r15, r2
    mov.b @(14, r5), r0
    mov r15, r3
    add #0x8, r2
    add #0x8, r3
    mov.b r0, @r2
    mov r13, r0
    mov.b r0, @(1, r3)
    mov r15, r3
    add #0x8, r3
    mov.b r0, @(2, r3)
    mov r15, r3
    add #0x8, r3
    mov.b r0, @(3, r3)
    mov r15, r3
    add #0x8, r3
    mov.b r0, @(4, r3)
    mov r15, r3
    add #0x8, r3
    mov.b r0, @(5, r3)
    mov r14, r1
    mov.l .L_copy_struct_bytes_0600E5B0, r3
    mov r15, r2
    add #0x10, r1
    add #0x8, r2
    jsr @r3
    mov #0x6, r0
    mov.l .L_cdr_take_part_0600E5B4, r3
    mov #-0x1, r2
    mov.l r2, @(28, r14)
    mov r15, r4
    mov.l r13, @(36, r14)
    add #0x4, r4
    mov.l r13, @(32, r14)
    mov.l r13, @(44, r14)
    jsr @r3
    mov.l r13, @(40, r14)
    tst r0, r0
    bt .L_0600E4F0
    bra .L_0600E55A
    mov #0x0, r0
.L_0600E4F0:
    mov.l @(4, r15), r3
    mov r15, r4
    mov.l r3, @(4, r14)
    mov.l .L_cdr_take_filter_0600E5B8, r3
    jsr @r3
    nop
    tst r0, r0
    bt .L_0600E50C
    mov.l @(4, r15), r4
    mov.l .L_cdr_free_part_0600E5BC, r3
    jsr @r3
    nop
    bra .L_0600E55A
    mov #0x0, r0
.L_0600E50C:
    mov.l @r15, r2
    mov r13, r7
    mov.l .L_cdr_ask_filter_0600E5C0, r3
    mov.l r2, @(12, r14)
    mov.l r13, @-r15
    mov r15, r6
    mov.l @(4, r15), r4
    add #0xC, r6
    jsr @r3
    mov.l @(24, r14), r5
    tst r0, r0
    bt/s .L_0600E52A
    add #0x4, r15
    bra .L_0600E55A
    mov #0x0, r0
.L_0600E52A:
    mov.w .L_wpool_0600E5AC, r6
    mov.l @(4, r15), r5
    mov.l @r15, r4
    mov.l .L_cdr_ask_filter_connection_0600E5C4, r3
    jsr @r3
    nop
    tst r0, r0
    bt .L_0600E53E
    bra .L_0600E55A
    mov #0x0, r0
.L_0600E53E:
    mov.l .L_cdr_wait_0600E5C8, r3
    jsr @r3
    nop
    tst r0, r0
    bt .L_0600E54C
    bra .L_0600E55A
    mov #0x0, r0
.L_0600E54C:
    bsr drive_empty_buffer
    mov r14, r4
    tst r0, r0
    bt .L_0600E558
    bra .L_0600E55A
    mov #0x0, r0
.L_0600E558:
    mov #0x1, r0
.L_0600E55A:
    add #0x10, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
