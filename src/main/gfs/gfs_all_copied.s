/* gfs_all_copied: CCE's 0600B93A-0600B987
 * r0 = 1 when the drive has ended and nothing is left to copy. */
    .global gfs_all_copied
gfs_all_copied:
    mov r4, r3
    mov.l .L_gfs_get_file_info_0600B9F8, r1
    mov #0x0, r7
    mov.l r14, @-r15
    add #0xC, r3
    sts.l pr, @-r15
    mov r4, r14
    add #-0x8, r15
    mov r15, r2
    mov.l r3, @(4, r15)
    mov r7, r6
    mov.l r2, @-r15
    mov r7, r5
    jsr @r1
    mov r14, r4
    add #0x4, r15
    mov #0x50, r1
    mov.l @(4, r15), r0
    mov.l @(r0, r1), r0
    cmp/eq #0x4, r0
    bf .L_0600B97E
    mov.l .L_gfs_drive_amount_in_0600B9FC, r2
    jsr @r2
    mov r14, r4
    tst r0, r0
    bt .L_0600B974
    mov.l @r15, r0
    tst #0x40, r0
    bt .L_0600B97E
.L_0600B974:
    mov #0x1, r0
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600B97E:
    mov #0x0, r0
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
