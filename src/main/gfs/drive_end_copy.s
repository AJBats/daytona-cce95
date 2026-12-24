/* drive_end_copy: CCE's 0600E908-0600E93B
 * Ends giving it, and moves the place on. */
    .global drive_end_copy
drive_end_copy:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov.l .L_cdr_end_data_0600E9CC, r3
    add #-0xC, r15
    mov.l r4, @(4, r15)
    mov r15, r4
    mov.l r5, @r15
    add #0x8, r4
    jsr @r3
    mov r6, r14
    mov r14, r0
    cmp/eq #-0x1, r0
    bf/s .L_0600E928
    mov #0x1, r6
    mov.l @r15, r14
    mov.l @(12, r14), r14
.L_0600E928:
    mov.l @(4, r15), r4
    bsr drive_set_place
    mov r14, r5
    mov #0x0, r3
    mov.l @r15, r2
    mov.l r3, @(16, r2)
    add #0xC, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
