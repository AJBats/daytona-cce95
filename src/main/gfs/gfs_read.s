/* gfs_read: CCE's 0600A95C-0600A9C9
 * Reads r5 sectors of the file r4 to r6 and waits for them. r0 = the bytes read, or an error. */
    .global gfs_read
gfs_read:
    mov.l r14, @-r15
    mov r4, r14
    mov.l r13, @-r15
    tst r14, r14
    sts.l pr, @-r15
    add #-0x8, r15
    bf .L_0600A972
    bsr gfs_set_error
    mov #-0xB, r4
    bra .L_0600A9C0
    nop
.L_0600A972:
    bsr gfs_start_read
    mov r14, r4
    mov r0, r4
    tst r4, r4
    bt .L_0600A980
    bra .L_0600A9C0
    mov r4, r0
.L_0600A980:
    mov.l .L_pool_0600AB48, r5
    bsr gfs_set_read_amount
    mov r14, r4
    mov r0, r13
    bsr gfs_wait
    mov r14, r4
    mov r0, r4
    cmp/pz r4
    bt .L_0600A99C
    bsr gfs_set_error
    nop
    mov.l r0, @r15
    bra .L_0600A9B4
    nop
.L_0600A99C:
    mov r15, r6
    mov r15, r5
    add #0x4, r5
    bsr gfs_get_status
    mov r14, r4
    bsr gfs_set_error
    mov #0x0, r4
    mov r0, r4
    cmp/pz r4
    bt .L_0600A9B4
    bra .L_0600A9C0
    mov r4, r0
.L_0600A9B4:
    cmp/pz r13
    bf .L_0600A9BE
    mov r13, r5
    bsr gfs_set_read_amount
    mov r14, r4
.L_0600A9BE:
    mov.l @r15, r0
.L_0600A9C0:
    add #0x8, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
