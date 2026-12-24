/* copy_only_in_buffer: CCE's 0600D542-0600D5AF
 * The step for a file with nowhere to copy to. */
    .global copy_only_in_buffer
copy_only_in_buffer:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov r4, r14
    sts.l pr, @-r15
    add #0x6C, r14
    mov.l @(24, r14), r3
    cmp/pl r3
    bt/s .L_0600D558
    mov r4, r13
    bra .L_0600D5A8
    mov #0x6, r0
.L_0600D558:
    mov.l @(48, r14), r1
    tst r1, r1
    bf .L_0600D562
    bra .L_0600D5A8
    mov.l @(52, r14), r0
.L_0600D562:
    mov.l @(52, r14), r0
    cmp/eq #0x0, r0
    bt .L_0600D570
    cmp/eq #0x5, r0
    bt .L_0600D57E
    bra .L_0600D5A6
    nop
.L_0600D570:
    bsr copy_take_block
    mov r13, r4
    mov.l @(12, r14), r0
    tst r0, r0
    bt .L_0600D5A6
    mov #0x5, r2
    mov.l r2, @(52, r14)
.L_0600D57E:
    mov #-0x1, r6
    mov.l @(12, r14), r5
    mov.l .L_gfs_drive_end_copy_0600D6AC, r3
    jsr @r3
    mov r13, r4
    mov.l @(12, r14), r2
    mov #0x0, r4
    mov.l @(28, r14), r1
    mov.l @(12, r2), r3
    add r3, r1
    mov.l r1, @(28, r14)
    mov.l r4, @(12, r14)
    mov.l @(24, r14), r3
    mov.l @(28, r14), r2
    cmp/ge r3, r2
    bf .L_0600D5A4
    mov #0x6, r0
    bra .L_0600D5A6
    mov.l r0, @(52, r14)
.L_0600D5A4:
    mov.l r4, @(52, r14)
.L_0600D5A6:
    mov.l @(52, r14), r0
.L_0600D5A8:
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
