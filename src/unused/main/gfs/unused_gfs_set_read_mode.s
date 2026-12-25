/* unused_gfs_set_read_mode: CCE's 0600AE1E-0600AE85
 * Sets how the CD block reads the file r4; r0 = the setting before. */
    .global unused_gfs_set_read_mode
unused_gfs_set_read_mode:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov r4, r14
    add #-0xC, r15
    tst r14, r14
    mov.l r5, @(4, r15)
    bf .L_0600AE38
    bsr gfs_set_error
    mov #-0xB, r4
    add #0xC, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600AE38:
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
    bt .L_0600AE58
    mov #-0x11, r0
    add #0xC, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600AE58:
    mov r14, r4
    add #0xC, r4
    mov #0x4C, r0
    mov.l @(r0, r4), r3
    mov.l r3, @(8, r15)
    mov #0x4C, r0
    mov.l @(4, r15), r2
    mov.l r2, @(r0, r4)
    bsr gfs_set_error
    mov #0x0, r4
    mov r0, r4
    cmp/pz r4
    bt .L_0600AE7C
    mov r4, r0
    add #0xC, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600AE7C:
    mov.l @(8, r15), r0
    add #0xC, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
