/* drive_empty_buffer: CCE's 0600E674-0600E68B
 * Deletes the file's sectors from the buffer. */
    .global drive_empty_buffer
drive_empty_buffer:
    sts.l pr, @-r15
    mov #-0x1, r6
    mov.l .L_cdr_ask_delete_0600E7D8, r3
    mov #0x0, r5
    add #-0x4, r15
    mov.l r4, @r15
    jsr @r3
    mov.l @(4, r4), r4
    mov.l .L_cdr_wait_0600E7C8, r2
    add #0x4, r15
    jmp @r2
    lds.l @r15+, pr
