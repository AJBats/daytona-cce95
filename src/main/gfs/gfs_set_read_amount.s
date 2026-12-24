/* gfs_set_read_amount: CCE's 0600AEEE-0600AF55
 * Sets how many sectors at once the CD block may read for the file r4. */
    .global gfs_set_read_amount
gfs_set_read_amount:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov r4, r14
    add #-0xC, r15
    tst r14, r14
    mov.l r5, @(4, r15)
    bf .L_0600AF08
    bsr gfs_set_error
    mov #-0xB, r4
    add #0xC, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600AF08:
    mov r15, r2
    mov #0x0, r7
    mov.l r2, @-r15
    mov r7, r6
    mov r7, r5
    bsr gfs_get_file_info
    mov r14, r4
    add #0x4, r15
    mov.l @r15, r0
    tst #0x40, r0
    bt .L_0600AF28
    mov #-0x11, r0
    add #0xC, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600AF28:
    mov r14, r4
    add #0xC, r4
    mov #0x5C, r0
    mov.l @(r0, r4), r3
    mov.l r3, @(8, r15)
    mov #0x5C, r0
    mov.l @(4, r15), r2
    mov.l r2, @(r0, r4)
    bsr gfs_set_error
    mov #0x0, r4
    mov r0, r4
    cmp/pz r4
    bt .L_0600AF4C
    mov r4, r0
    add #0xC, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600AF4C:
    mov.l @(8, r15), r0
    add #0xC, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
