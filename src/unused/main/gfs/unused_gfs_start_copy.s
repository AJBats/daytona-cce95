/* unused_gfs_start_copy: CCE's 0600B008-0600B049
 * For such a routine: starts the giving of the sectors. */
    .global unused_gfs_start_copy
unused_gfs_start_copy:
    mov.l r14, @-r15
    tst r4, r4
    mov.l r13, @-r15
    sts.l pr, @-r15
    add #-0x4, r15
    mov.l r5, @r15
    bf .L_0600B01E
    bsr gfs_set_error
    mov #-0xB, r4
    bra .L_0600B040
    mov #0x0, r0
.L_0600B01E:
    mov r4, r5
    add #0xC, r5
    mov r5, r13
    add #0x1C, r13
    mov #0x78, r0
    mov.l @r13, r1
    tst r1, r1
    bf/s .L_0600B038
    mov.l @(r0, r4), r14
    mov.l .L_drive_start_copy_0600B0F0, r3
    mov r13, r5
    jsr @r3
    mov r14, r4
.L_0600B038:
    mov.l @r15, r2
    mov.l @(4, r14), r3
    mov.l r3, @r2
    mov.l @r14, r0
.L_0600B040:
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
