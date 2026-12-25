/* unused_gfs_is_eof: CCE's 0600A732-0600A779
 * r0 = 1 at the file's end. */
    .global unused_gfs_is_eof
unused_gfs_is_eof:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov r4, r14
    add #-0x8, r15
    tst r14, r14
    bf .L_0600A74A
    bsr gfs_set_error
    mov #-0xB, r4
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600A74A:
    bsr gfs_tell
    mov r14, r4
    mov #0x0, r7
    mov.l r0, @(4, r15)
    mov r15, r6
    mov r7, r5
    bsr gfs_get_file_size
    mov r14, r4
    bsr gfs_set_error
    mov #0x0, r4
    mov.l @r15, r3
    mov.l @(4, r15), r2
    cmp/ge r3, r2
    bf .L_0600A770
    mov #0x1, r0
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600A770:
    mov #0x0, r0
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
