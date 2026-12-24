/* gfs_reader_word_both: CCE's 0600CE72-0600CEB9
 * Takes a word stored both ways round; returns the second. */
    .global gfs_reader_word_both
gfs_reader_word_both:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov r5, r14
    add #-0xC, r15
    mov r15, r5
    mov.l r4, @(4, r15)
    add #0x8, r5
    bsr gfs_reader_bytes
    mov #0x2, r6
    mov r0, r1
    tst r1, r1
    bt/s .L_0600CE96
    mov.l r0, @r14
    mov #0x0, r0
    add #0xC, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600CE96:
    mov r15, r5
    mov.l @(4, r15), r4
    bsr gfs_reader_bytes
    mov #0x2, r6
    mov r0, r1
    tst r1, r1
    bt/s .L_0600CEB0
    mov.l r0, @r14
    mov #0x0, r0
    add #0xC, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600CEB0:
    mov.w @r15, r0
    add #0xC, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
