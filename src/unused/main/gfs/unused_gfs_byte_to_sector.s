/* unused_gfs_byte_to_sector: CCE's 0600A77A-0600A7CD
 * r0 = how many sectors r5 bytes of the file r4 take. */
    .global unused_gfs_byte_to_sector
unused_gfs_byte_to_sector:
    tst r4, r4
    sts.l pr, @-r15
    add #-0x8, r15
    mov.l r5, @(4, r15)
    bf .L_0600A790
    bsr gfs_set_error
    mov #-0xB, r4
    add #0x8, r15
    lds.l @r15+, pr
    rts
    nop
.L_0600A790:
    mov #0x0, r7
    mov r15, r5
    bsr gfs_get_file_size
    mov r7, r6
    mov.l @r15, r0
    tst r0, r0
    bf .L_0600A7A6
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov #0x0, r0
.L_0600A7A6:
    bsr gfs_set_error
    mov #0x0, r4
    mov r0, r4
    cmp/pz r4
    bt .L_0600A7B8
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov r4, r0
.L_0600A7B8:
    mov.l @r15, r3
    mov.l @(4, r15), r1
    add r3, r1
    mov r3, r0
    mov.l .L_divide_unsigned_0600A848, r3
    jsr @r3
    add #-0x1, r1
    add #0x8, r15
    lds.l @r15+, pr
    rts
    nop
