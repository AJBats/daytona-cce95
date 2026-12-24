/* gfs_reader_long_both: CCE's 0600CEBA-0600CF01
 * Takes a long stored both ways round; returns the second. */
    .global gfs_reader_long_both
gfs_reader_long_both:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov r5, r14
    add #-0xC, r15
    mov r15, r5
    mov.l r4, @(4, r15)
    add #0x8, r5
    bsr gfs_reader_bytes
    mov #0x4, r6
    mov r0, r1
    tst r1, r1
    bt/s .L_0600CEDE
    mov.l r0, @r14
    mov #0x0, r0
    add #0xC, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600CEDE:
    mov r15, r5
    mov.l @(4, r15), r4
    bsr gfs_reader_bytes
    mov #0x4, r6
    mov r0, r1
    tst r1, r1
    bt/s .L_0600CEF8
    mov.l r0, @r14
    mov #0x0, r0
    add #0xC, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600CEF8:
    mov.l @r15, r0
    add #0xC, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
