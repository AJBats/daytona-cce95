/* gfs_set_dir: CCE's 0600A3A0-0600A3E3
 * Makes the list r4 the current folder. */
    .global gfs_set_dir
gfs_set_dir:
    mov.l r14, @-r15
    tst r4, r4
    mov.l .L_gfs_memory_0600A40C, r3
    sts.l pr, @-r15
    mov.l @r3, r14
    mov.w .L_wpool_0600A408, r2
    bf/s .L_0600A3CA
    add r2, r14
    mov.l @(8, r14), r1
    tst r1, r1
    bt .L_0600A3C0
    mov #-0x7, r4
    lds.l @r15+, pr
    mov.l .L_gfs_set_error_0600A410, r1
    jmp @r1
    mov.l @r15+, r14
.L_0600A3C0:
    mov #0x0, r4
    mov.l r4, @(8, r14)
    mov.l r4, @(12, r14)
    bra .L_0600A3DA
    mov.l r4, @(4, r14)
.L_0600A3CA:
    mov r14, r1
    mov.l .L_copy_struct_0600A41C, r3
    mov r4, r2
    jsr @r3
    mov #0xC, r0
    bsr gfs_count_entries
    nop
    mov.l r0, @(12, r14)
.L_0600A3DA:
    mov #0x0, r4
    lds.l @r15+, pr
    mov.l .L_gfs_set_error_0600A410, r3
    jmp @r3
    mov.l @r15+, r14
