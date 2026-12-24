/* gfs_load_dir: CCE's 0600A314-0600A39F
 * Reads the folder r4 to the list r5. */
    .global gfs_load_dir
gfs_load_dir:
    mov.l r14, @-r15
    mov r5, r1
    sts.l pr, @-r15
    tst r1, r1
    add #-0x8, r15
    mov.l r5, @r15
    bf .L_0600A360
    mov.l .L_gfs_memory_0600A40C, r2
    mov.w .L_wpool_0600A404, r0
    mov.l @r2, r3
    mov.l @(r0, r3), r0
    tst r0, r0
    bt .L_0600A33C
    mov.l .L_gfs_set_error_0600A410, r3
    jsr @r3
    mov #-0x7, r4
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600A33C:
    mov.l .L_gfs_go_folder_0600A414, r2
    jsr @r2
    nop
    mov r0, r4
    cmp/pz r4
    bt .L_0600A356
    mov.l .L_gfs_set_error_0600A410, r2
    jsr @r2
    nop
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600A356:
    mov r4, r0
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600A360:
    bsr gfs_open
    nop
    mov r0, r14
    tst r14, r14
    bf .L_0600A37A
    mov.l .L_gfs_memory_0600A40C, r3
    mov.w .L_wpool_0600A406, r1
    mov.l @r3, r0
    mov.l @(r0, r1), r0
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600A37A:
    mov #0x0, r7
    mov r15, r6
    add #0x4, r6
    mov r7, r5
    bsr gfs_get_file_size
    mov r14, r4
    mov.l @(4, r15), r6
    mov.l @r15, r5
    mov.l .L_gfs_parse_folder_0600A418, r3
    jsr @r3
    mov r14, r4
    mov.l r0, @r15
    bsr gfs_close
    mov r14, r4
    mov.l @r15, r0
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
