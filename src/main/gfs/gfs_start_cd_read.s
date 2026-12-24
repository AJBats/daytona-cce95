/* gfs_start_cd_read: CCE's 0600AB30-0600ABBF
 * Starts reading r5 sectors of the file r4 into the CD block's buffer only. */
    .global gfs_start_cd_read
gfs_start_cd_read:
    mov.l r14, @-r15
    mov r4, r14
    mov.l r13, @-r15
    tst r14, r14
    mov.l r8, @-r15
    sts.l pr, @-r15
    add #-0x8, r15
    mov.l r5, @r15
    bf .L_0600AB64
    bra .L_0600AB72
    mov #-0xB, r4
    .2byte 0xFFFF
    .balign 4
.L_pool_0600AB48:
    .4byte 0x7FFFFFFF
.L_pool_0600AB4C:
    .4byte 0x000493E0
.L_drive_sector_now_0600AB50:
    .4byte drive_sector_now
.L_drive_state_now_0600AB54:
    .4byte drive_state_now
.L_copy_set_sectors_0600AB58:
    .4byte copy_set_sectors
.L_copy_set_buffer_0600AB5C:
    .4byte copy_set_buffer
.L_copy_allow_0600AB60:
    .4byte copy_allow
.L_0600AB64:
    mov r14, r13
    add #0xC, r13
    mov.l r13, @(4, r15)
    mov.l @(4, r14), r1
    tst r1, r1
    bt .L_0600AB7E
    mov #-0x10, r4
.L_0600AB72:
    add #0x8, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r13
    bra gfs_set_error
    mov.l @r15+, r14
.L_0600AB7E:
    mov.l @(4, r15), r2
    mov.l @(20, r2), r8
    bsr gfs_tell
    mov r14, r4
    mov r8, r4
    mov.l @r15, r3
    sub r0, r4
    cmp/ge r3, r4
    bt .L_0600AB94
    bra .L_0600AB96
    mov r4, r5
.L_0600AB94:
    mov.l @r15, r5
.L_0600AB96:
    bsr gfs_set_drive_amount
    mov r13, r4
    mov #0x2, r3
    mov.l r3, @(4, r14)
    mov #0x1, r2
    mov.l r2, @(8, r14)
    bsr gfs_add_active
    mov r14, r4
    mov #0x0, r4
    add #0x8, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r13
    bra gfs_set_error
    mov.l @r15+, r14
FUN_0600ABB4:
    add #0x8, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
