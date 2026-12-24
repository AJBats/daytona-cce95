/* gfs_find_root: CCE's 0600B5A0-0600B63B
 * Takes the first folder's place and size from that descriptor. */
    .global gfs_find_root
gfs_find_root:
    mov.l r14, @-r15
    mov.l r13, @-r15
    sts.l pr, @-r15
    add #-0x4, r15
    mov.l .L_gfs_memory_0600B670, r3
    mov.l @r3, r13
    mov.w .L_wpool_0600B658, r0
    mov.l @(r0, r13), r0
    tst #0x1, r0
    bf/s .L_0600B5BA
    mov r4, r14
    bra .L_0600B632
    mov #-0x2, r0
.L_0600B5BA:
    mov.w .L_wpool_0600B65A, r4
    bsr gfs_read_volume
    add r13, r4
    mov r0, r4
    tst r4, r4
    bt .L_0600B5CA
    bra .L_0600B632
    mov r4, r0
.L_0600B5CA:
    mov #0x4, r6
    mov.l .L_gfs_memory_0600B670, r3
    mov.l @r3, r13
    mov.w .L_wpool_0600B65C, r2
    mov.w .L_wpool_0600B65A, r1
    mov.l .L_move_bytes_0600B674, r3
    add r1, r13
    add r2, r13
    mov r13, r5
    add #0x6, r5
    jsr @r3
    mov r14, r4
    mov.w .L_wpool_0600B65E, r3
    mov.l @r14, r2
    add r3, r2
    mov.l r2, @r14
    mov r2, r0
    mov.w .L_wpool_0600B660, r1
    cmp/ge r1, r0
    bt .L_0600B5F6
    bra .L_0600B632
    mov #-0x3, r0
.L_0600B5F6:
    mov #0x4, r6
    mov.l .L_move_bytes_0600B674, r3
    mov r13, r5
    mov r15, r4
    jsr @r3
    add #0xE, r5
    mov.l @r15, r2
    cmp/pl r2
    bt .L_0600B60C
    bra .L_0600B632
    mov #-0x3, r0
.L_0600B60C:
    mov.w .L_wpool_0600B662, r4
    mov r4, r3
    mov.l @r15, r1
    add #-0x1, r3
    mov.l .L_divide_hardware_0600B678, r2
    add r3, r1
    jsr @r2
    mov r4, r0
    mul.l r4, r0
    mov #0x0, r4
    sts macl, r0
    mov.l r0, @(4, r14)
    mov r4, r0
    mov.b r0, @(10, r14)
    mov.w .L_wpool_0600B664, r0
    mov.b r0, @(11, r14)
    mov r4, r0
    mov.b r0, @(8, r14)
    mov.b r0, @(9, r14)
.L_0600B632:
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
