/* gfs_reader_init: CCE's 0600CD44-0600CD61
 * Sets up the reading of a folder byte by byte. */
    .global gfs_reader_init
gfs_reader_init:
    mov.l r5, @r4
    mov r5, r6
    mov.l .L_gfs_memory_0600CDD4, r2
    add #0xC, r6
    mov.w .L_wpool_0600CDCC, r1
    mov.l @r2, r3
    add r3, r1
    mov #-0x1, r3
    mov.l r1, @(4, r4)
    mov.l r3, @(8, r4)
    mov.l @(20, r6), r1
    mov #0x0, r3
    mov.l r1, @(16, r4)
    rts
    mov.l r3, @(12, r4)
