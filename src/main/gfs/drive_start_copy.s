/* drive_start_copy: CCE's 0600E8A8-0600E8E7
 * Starts giving it. */
    .global drive_start_copy
drive_start_copy:
    sts.l pr, @-r15
    add #-0x8, r15
    mov.l .L_cdr_ask_data_0600E904, r3
    mov.l r4, @(4, r15)
    mov.l r5, @r15
    mov.l @(4, r15), r6
    mov.l @(36, r5), r5
    mov.l @(12, r6), r6
    mov.l @r15, r4
    jsr @r3
    mov.l @(4, r4), r4
    mov r0, r4
    tst r4, r4
    bt .L_0600E8CC
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov #0x0, r0
.L_0600E8CC:
    mov.l .L_cdr_wait_0600E8F8, r3
    jsr @r3
    nop
    tst r0, r0
    bt .L_0600E8DE
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov #0x0, r0
.L_0600E8DE:
    mov #0x1, r0
    add #0x8, r15
    lds.l @r15+, pr
    rts
    nop
