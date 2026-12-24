/* gfs_stop_drive: CCE's 0600B314-0600B387
 * Stops the drive's and the copying's work for the file r4. */
    .global gfs_stop_drive
gfs_stop_drive:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov r4, r13
    mov.w .L_wpool_0600B408, r0
    mov r13, r14
    mov.l r11, @-r15
    add #0xC, r14
    sts.l pr, @-r15
    add #-0x8, r15
    mov.l .L_gfs_memory_0600B410, r11
    mov.l r5, @r15
    mov.l @r11, r4
    mov.l @(r0, r4), r3
    cmp/eq r13, r3
    bf/s .L_0600B342
    mov #0x0, r12
    mov #-0x1, r5
    mov.l .L_copy_stop_0600B414, r3
    mov.w .L_wpool_0600B408, r0
    mov.l r12, @(r0, r4)
    jsr @r3
    mov r13, r4
.L_0600B342:
    mov.l @r11, r5
    mov.w .L_wpool_0600B40A, r0
    mov.l @(r0, r5), r5
    cmp/eq r13, r5
    bt/s .L_0600B356
    mov.l @(28, r14), r4
    tst r4, r4
    bt .L_0600B37A
    tst r5, r5
    bf .L_0600B37A
.L_0600B356:
    shll2 r4
    mov.l @r11, r3
    shll2 r4
    mov.w .L_wpool_0600B40A, r0
    mov.l r12, @(r0, r3)
    mov.l @r11, r2
    add #0x4, r2
    add r2, r4
    mov r4, r3
    mov.l r4, @(4, r15)
    mov.l @(4, r3), r2
    mov.l @r15, r5
    jsr @r2
    mov r14, r4
    mov #0x50, r0
    mov.l r12, @(r0, r14)
    mov #0x58, r0
    mov.l r12, @(r0, r14)
.L_0600B37A:
    add #0x8, r15
    lds.l @r15+, pr
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
