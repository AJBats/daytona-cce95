/* gfs_reader_long: CCE's 0600CF02-0600CF1D
 * Takes a long. */
    .global gfs_reader_long
gfs_reader_long:
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov r5, r8
    add #-0x8, r15
    mov.l r5, @(4, r15)
    mov r15, r5
    bsr gfs_reader_bytes
    mov #0x4, r6
    mov.l r0, @r8
    mov.l @r15, r0
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r8
