/* gfs_note_drive_state: CCE's 0600B988-0600B9FF
 * Turns the drive's state r5 into the file's status, or an error. */
    .global gfs_note_drive_state
gfs_note_drive_state:
    mov.l r14, @-r15
    mov r5, r0
    sts.l pr, @-r15
    cmp/eq #0x3, r0
    bt/s .L_0600B9D4
    mov r4, r14
    cmp/eq #0x5, r0
    bt .L_0600B9BC
    cmp/eq #0x6, r0
    bt .L_0600B9C4
    cmp/eq #0x7, r0
    bt .L_0600B9CC
    cmp/eq #0x8, r0
    bt .L_0600B9B4
    cmp/eq #0x9, r0
    bt .L_0600B9AC
    bra .L_0600B9E8
    nop
.L_0600B9AC:
    mov #-0x19, r3
    mov.l r3, @(8, r14)
    bra .L_0600B9E2
    mov r3, r4
.L_0600B9B4:
    mov #-0x1, r3
    mov.l r3, @(8, r14)
    bra .L_0600B9E2
    mov r3, r4
.L_0600B9BC:
    mov #-0x17, r3
    mov.l r3, @(8, r14)
    bra .L_0600B9E2
    mov r3, r4
.L_0600B9C4:
    mov #-0x2, r3
    mov.l r3, @(8, r14)
    bra .L_0600B9E2
    mov r3, r4
.L_0600B9CC:
    mov #-0x14, r3
    mov.l r3, @(8, r14)
    bra .L_0600B9E2
    mov r3, r4
.L_0600B9D4:
    bsr gfs_get_read_mode
    mov r14, r4
    cmp/eq #0x1, r0
    bf .L_0600B9EC
    mov #-0x18, r3
    mov #-0x18, r4
    mov.l r3, @(8, r14)
.L_0600B9E2:
    lds.l @r15+, pr
    bra gfs_set_error
    mov.l @r15+, r14
.L_0600B9E8:
    mov #0x1, r2
    mov.l r2, @(8, r14)
.L_0600B9EC:
    mov #0x0, r0
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
    .balign 4
.L_drive_free_buffer_0600B9F4:
    .4byte drive_free_buffer
.L_gfs_get_file_info_0600B9F8:
    .4byte gfs_get_file_info
.L_gfs_drive_amount_in_0600B9FC:
    .4byte gfs_drive_amount_in
