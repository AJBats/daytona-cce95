/* drive_get_block: CCE's 0600E7E4-0600E8A7
 * Gives the block of data that is in the buffer. */
    .global drive_get_block
drive_get_block:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    sts.l pr, @-r15
    mov.l .L_gfs_memory_0600E8F0, r3
    add #-0x1C, r15
    mov.w .L_wpool_0600E8EC, r2
    mov.l r4, @(20, r15)
    mov.l r5, @(24, r15)
    mov.l @(20, r15), r12
    mov.l @r3, r14
    add r2, r14
    mov.l @(16, r14), r0
    tst r0, r0
    bt/s .L_0600E808
    add #0x1C, r12
    bra .L_0600E89C
    mov #0x0, r0
.L_0600E808:
    mov r15, r3
    add #0x4, r3
    mov.l r3, @-r15
    mov r15, r7
    mov.l @(28, r15), r6
    add #0x4, r7
    mov.l @(36, r12), r5
    mov.l .L_cdr_ask_size_0600E8F4, r3
    jsr @r3
    mov.l @(4, r12), r4
    tst r0, r0
    bt/s .L_0600E826
    add #0x4, r15
    bra .L_0600E89C
    mov #0x0, r0
.L_0600E826:
    mov.l .L_cdr_wait_0600E8F8, r3
    jsr @r3
    nop
    tst r0, r0
    bt .L_0600E834
    bra .L_0600E89C
    mov #0x0, r0
.L_0600E834:
    mov.l @(4, r15), r3
    cmp/pl r3
    bt .L_0600E83E
    bra .L_0600E89C
    mov #0x0, r0
.L_0600E83E:
    mov #0x0, r13
    mov.l r13, @-r15
    mov r13, r6
    mov.l r13, @-r15
    mov r15, r3
    add #0x10, r3
    mov.l r3, @-r15
    mov.l .L_drive_get_fields_0600E8FC, r3
    mov r15, r2
    add #0x1C, r2
    mov.l r2, @-r15
    mov.l @(36, r15), r4
    mov r15, r7
    add #0x1C, r7
    jsr @r3
    mov r13, r5
    add #0x10, r15
    bsr drive_get_place
    mov r12, r4
    mov.l @r15, r3
    add r3, r0
    mov.l @(16, r15), r2
    cmp/ge r2, r0
    bf .L_0600E884
    mov.l @(8, r15), r0
    tst r0, r0
    bt .L_0600E884
    cmp/pl r3
    bf .L_0600E884
    mov.l @(8, r15), r3
    mov.l @(12, r15), r2
    mov.l @(4, r15), r1
    sub r3, r2
    sub r2, r1
    mov.l r1, @(4, r15)
.L_0600E884:
    mov.l .L_cd_data_address_0600E900, r3
    jsr @r3
    nop
    mov.l r0, @r14
    mov.l r13, @(4, r14)
    mov r14, r0
    mov.l @(4, r15), r2
    mov.l r2, @(8, r14)
    mov.l @r15, r3
    mov #0x1, r2
    mov.l r3, @(12, r14)
    mov.l r2, @(16, r14)
.L_0600E89C:
    add #0x1C, r15
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
