/* gfs_reader_byte: CCE's 0600CE3A-0600CE55
 * Takes a byte. */
    .global gfs_reader_byte
gfs_reader_byte:
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov r5, r8
    add #-0x8, r15
    mov.l r5, @(4, r15)
    mov r15, r5
    bsr gfs_reader_bytes
    mov #0x1, r6
    mov.l r0, @r8
    mov.b @r15, r0
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r8
