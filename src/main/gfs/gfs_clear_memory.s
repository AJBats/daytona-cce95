/* gfs_clear_memory: CCE's 0600B1E8-0600B263
 * Clears the library's memory for r4 files. */
    .global gfs_clear_memory
gfs_clear_memory:
    mov.l r14, @-r15
    mov.l r13, @-r15
    sts.l pr, @-r15
    mov r4, r13
    mov.l .L_gfs_memory_0600B308, r14
    mov.l @r14, r3
    bsr gfs_set_drivers
    mov.l r4, @r3
    mov.l @r14, r3
    mov #0x0, r4
    mov.w .L_wpool_0600B2FC, r0
    cmp/ge r13, r4
    mov.l r4, @(r0, r3)
    add #0x20, r0
    mov.l @r14, r3
    mov r3, r2
    mov.l r4, @(r0, r2)
    add #-0xC, r0
    mov.l r4, @(r0, r3)
    add #0x8, r0
    mov.l @r14, r3
    mov r3, r2
    mov.l r4, @(r0, r2)
    add #-0x4, r0
    mov.l r4, @(r0, r3)
    add #0xC, r0
    mov.l @r14, r3
    mov.l r4, @(r0, r3)
    mov.l @r14, r3
    add #0xC, r0
    mov.l r4, @(r0, r3)
    mov.l @r14, r5
    mov.w .L_wpool_0600B2FE, r3
    add r3, r5
    bt/s .L_0600B23C
    mov r4, r6
.L_0600B230:
    mov.l r4, @r5
    add #0x1, r6
    mov.w .L_wpool_0600B300, r3
    cmp/ge r13, r6
    bf/s .L_0600B230
    add r3, r5
.L_0600B23C:
    mov.l @r14, r5
    mov.w .L_wpool_0600B302, r3
    mov.w .L_wpool_0600B304, r2
    add r3, r5
    mov.l r4, @r5
    mov.l r4, @(12, r5)
    mov.l r4, @(8, r5)
    mov.l r4, @(4, r5)
    mov.l r4, @(16, r5)
    mov.l @r14, r5
    add r2, r5
    mov.l r4, @r5
    mov.l r4, @(12, r5)
    mov.l r4, @(8, r5)
    mov.l r4, @(4, r5)
    mov.l r4, @(16, r5)
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
