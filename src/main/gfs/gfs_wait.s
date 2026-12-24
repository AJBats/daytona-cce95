/* gfs_wait: CCE's 0600A9CA-0600AA51
 * Steps the file r4 until its reading has ended. */
    .global gfs_wait
gfs_wait:
    mov #0x0, r7
    mov.l r14, @-r15
    mov r7, r6
    mov.l r13, @-r15
    mov r7, r5
    mov.l r12, @-r15
    mov r4, r13
    mov.l r11, @-r15
    mov r4, r12
    mov.l r10, @-r15
    mov r4, r11
    sts.l pr, @-r15
    add #0x28, r12
    add #-0x4, r15
    add #0x6C, r11
    mov r15, r3
    mov.l r3, @-r15
    bsr gfs_get_file_info
    mov r13, r4
    add #0x4, r15
    mov.l @r15, r0
    tst #0x40, r0
    bt .L_0600A9FC
    bra .L_0600A9FE
    mov #-0x1, r14
.L_0600A9FC:
    mov #0x0, r14
.L_0600A9FE:
    mov.l .L_pool_0600AB4C, r10
.L_0600AA00:
    bsr gfs_step_one
    mov r13, r4
    mov r0, r4
    tst r4, r4
    bt .L_0600AA40
    cmp/pz r4
    bf .L_0600AA40
    mov.l @(52, r11), r0
    cmp/eq #0x6, r0
    bf .L_0600AA2C
    mov.l @r12, r0
    tst r0, r0
    bf .L_0600AA40
    mov.l @(44, r12), r3
    mov.l .L_drive_sector_now_0600AB50, r1
    mov.l @r1, r2
    cmp/ge r3, r2
    bf .L_0600AA40
    mov.l .L_drive_state_now_0600AB54, r3
    mov.l @r3, r0
    cmp/eq #0x2, r0
    bf .L_0600AA40
.L_0600AA2C:
    mov.l @(8, r11), r0
    tst r0, r0
    bf .L_0600AA00
    cmp/pz r14
    bf .L_0600AA00
    add #0x1, r14
    cmp/gt r10, r14
    bf .L_0600AA00
    bra .L_0600AA42
    mov #-0x16, r0
.L_0600AA40:
    mov r4, r0
.L_0600AA42:
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
