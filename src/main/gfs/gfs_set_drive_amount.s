/* gfs_set_drive_amount: CCE's 0600B864-0600B8AB
 * Sets how many sectors the drive is to read for the file. */
    .global gfs_set_drive_amount
gfs_set_drive_amount:
    mov.l r14, @-r15
    mov r4, r14
    sts.l pr, @-r15
    add #0x1C, r4
    mov.l @r4, r0
    tst r0, r0
    bf .L_0600B87C
    mov.l .L_drive_set_amount_0600B8A8, r3
    jsr @r3
    mov r14, r4
    bra .L_0600B886
    nop
.L_0600B87C:
    mov #0x54, r0
    mov #0x0, r3
    mov.l r5, @(r0, r14)
    mov #0x58, r0
    mov.l r3, @(r0, r14)
.L_0600B886:
    mov #0x0, r2
    mov #0x50, r0
    mov.l r2, @(r0, r14)
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_wpool_0600B892:
    .2byte 0x00B4
    .balign 4
.L_copy_room_left_0600B894:
    .4byte copy_room_left
.L_copy_only_in_buffer_0600B898:
    .4byte copy_only_in_buffer
.L_copy_run_0600B89C:
    .4byte copy_run
.L_gfs_get_dir_info_0600B8A0:
    .4byte gfs_get_dir_info
.L_divide_hardware_0600B8A4:
    .4byte divide_hardware
.L_drive_set_amount_0600B8A8:
    .4byte drive_set_amount
