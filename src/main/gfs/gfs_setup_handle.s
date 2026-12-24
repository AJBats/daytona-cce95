/* gfs_setup_handle: CCE's 0600B49C-0600B4E9
 * Fills the file record r4 for the file with the folder record r5, number r6. */
    .global gfs_setup_handle
gfs_setup_handle:
    mov.l r14, @-r15
    mov r4, r14
    sts.l pr, @-r15
    tst r14, r14
    add #-0x8, r15
    mov.l r5, @r15
    mov.l r6, @(4, r15)
    bf .L_0600B4B6
    mov #0x0, r0
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600B4B6:
    mov r14, r4
    mov.l .L_copy_init_0600B54C, r3
    jsr @r3
    add #0x6C, r4
    mov r14, r4
    mov.l .L_drive_setup_0600B550, r3
    mov.l @(4, r15), r6
    mov.l @r15, r5
    jsr @r3
    add #0xC, r4
    mov r0, r4
    tst r4, r4
    bf .L_0600B4DA
    mov #0x0, r0
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600B4DA:
    mov #0x0, r4
    mov.l r4, @(4, r14)
    mov r14, r0
    mov.l r4, @(8, r14)
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
