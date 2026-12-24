/* gfs_stop: CCE's 0600AC04-0600AC5B
 * Stops the file r4. r0 = its place. */
    .global gfs_stop
gfs_stop:
    mov.l r14, @-r15
    mov r4, r14
    mov.l r13, @-r15
    tst r14, r14
    sts.l pr, @-r15
    add #-0x4, r15
    bf .L_0600AC1E
    mov #-0xB, r4
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    bra gfs_set_error
    mov.l @r15+, r14
.L_0600AC1E:
    mov #0x0, r13
    mov.l r13, @(4, r14)
    mov.l r13, @(8, r14)
    bsr gfs_remove_active
    mov r14, r4
    bsr gfs_get_read_mode
    mov r14, r4
    tst r0, r0
    bf/s .L_0600AC36
    mov r14, r4
    bra .L_0600AC38
    mov r13, r5
.L_0600AC36:
    mov #0x1, r5
.L_0600AC38:
    bsr gfs_stop_drive
    nop
    bsr gfs_tell
    mov r14, r4
    mov.l r0, @r15
    bsr gfs_set_error
    mov #0x0, r4
    mov r0, r4
    cmp/pz r4
    bt .L_0600AC50
    bra .L_0600AC52
    mov r4, r0
.L_0600AC50:
    mov.l @r15, r0
.L_0600AC52:
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
