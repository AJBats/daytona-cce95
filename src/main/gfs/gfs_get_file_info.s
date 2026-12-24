/* gfs_get_file_info: CCE's 0600A826-0600A8A3
 * The file r4's number, size in bytes and kind. */
    .global gfs_get_file_info
gfs_get_file_info:
    tst r4, r4
    mov.l r14, @-r15
    sts.l pr, @-r15
    add #-0x14, r15
    mov.l r6, @(12, r15)
    mov.l r7, @(8, r15)
    mov.l @(28, r15), r14
    bf .L_0600A850
    bsr gfs_set_error
    mov #-0xB, r4
    bra .L_0600A898
    nop
    .2byte 0xFFFF
    .balign 4
.L_gfs_release_0600A840:
    .4byte gfs_release
.L_gfs_memory_0600A844:
    .4byte gfs_memory
.L_divide_unsigned_0600A848:
    .4byte divide_unsigned
.L_gfs_get_fields_0600A84C:
    .4byte gfs_get_fields
.L_0600A850:
    mov r4, r3
    add #0xC, r3
    mov.l r3, @(16, r15)
    mov #0x0, r7
    mov.l r14, @-r15
    mov.l @(16, r15), r2
    mov.l .L_gfs_get_fields_0600A94C, r3
    mov.l r2, @-r15
    mov r15, r1
    add #0xC, r1
    mov.l r1, @-r15
    mov r15, r2
    add #0xC, r2
    mov.l r2, @-r15
    mov.l @(32, r15), r4
    jsr @r3
    mov r7, r6
    tst r14, r14
    bt/s .L_0600A880
    add #0x10, r15
    mov.l @r14, r2
    mov #-0x7, r3
    and r3, r2
    mov.l r2, @r14
.L_0600A880:
    mov.l @(8, r15), r0
    tst r0, r0
    bt .L_0600A898
    mov.l @(8, r15), r1
    mov.l @r15, r3
    add #-0x1, r3
    mov.l @(4, r15), r2
    shll8 r3
    shll2 r3
    shll r3
    add r2, r3
    mov.l r3, @r1
.L_0600A898:
    bsr gfs_set_error
    mov #0x0, r4
    add #0x14, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
