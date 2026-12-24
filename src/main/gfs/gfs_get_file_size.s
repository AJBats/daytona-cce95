/* gfs_get_file_size: CCE's 0600A7CE-0600A825
 * The file r4's sector size, sectors and the bytes in the last one. */
    .global gfs_get_file_size
gfs_get_file_size:
    tst r4, r4
    mov.l r14, @-r15
    sts.l pr, @-r15
    add #-0x14, r15
    mov.l r5, @(4, r15)
    mov.l r6, @(12, r15)
    mov.l r7, @(8, r15)
    bf .L_0600A7E6
    bsr gfs_set_error
    mov #-0xB, r4
    bra .L_0600A81A
    nop
.L_0600A7E6:
    mov r4, r3
    add #0xC, r3
    mov #0x0, r14
    mov.l r3, @(16, r15)
    mov r15, r2
    mov.l .L_gfs_get_fields_0600A84C, r3
    mov r14, r6
    mov.l r2, @-r15
    mov.l r14, @-r15
    mov.l @(16, r15), r1
    mov.l r1, @-r15
    mov.l @(24, r15), r2
    mov.l r2, @-r15
    mov.l @(20, r15), r7
    mov.l @(32, r15), r4
    jsr @r3
    mov r14, r5
    add #0x10, r15
    mov.l @r15, r0
    tst #0x8, r0
    bt .L_0600A81A
    mov.l @r15, r0
    tst #0x10, r0
    bt .L_0600A81A
    mov.l @(4, r15), r1
    mov.l r14, @r1
.L_0600A81A:
    bsr gfs_set_error
    mov #0x0, r4
    add #0x14, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
