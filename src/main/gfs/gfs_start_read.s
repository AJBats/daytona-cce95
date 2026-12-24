/* gfs_start_read: CCE's 0600AA52-0600AB2F
 * Starts reading r5 sectors of the file r4 to r6; goes on in the background. */
    .global gfs_start_read
gfs_start_read:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov r4, r14
    mov.l r12, @-r15
    tst r14, r14
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    add #-0x14, r15
    mov.l r5, @(4, r15)
    mov.l r6, @(8, r15)
    mov.l r7, @(12, r15)
    bf/s .L_0600AA76
    mov #0x0, r11
    bra .L_0600AB18
    mov #-0xB, r4
.L_0600AA76:
    mov r14, r10
    add #0xC, r10
    mov r14, r13
    mov.l r10, @(16, r15)
    mov r10, r3
    mov.l @(20, r3), r8
    add #0x6C, r13
    bsr gfs_tell
    mov r14, r4
    mov.l @(4, r15), r3
    mov r8, r4
    sub r0, r4
    cmp/ge r3, r4
    bt .L_0600AA96
    bra .L_0600AA98
    mov r4, r12
.L_0600AA96:
    mov.l @(4, r15), r12
.L_0600AA98:
    cmp/pz r12
    bt .L_0600AAA0
    bra .L_0600AB18
    mov #-0x11, r4
.L_0600AAA0:
    mov.l @(4, r14), r0
    tst r0, r0
    bf/s .L_0600AAB0
    mov #0x1, r9
    mov r12, r5
    bsr gfs_set_drive_amount
    mov r10, r4
    mov r9, r11
.L_0600AAB0:
    mov.l r9, @(4, r14)
    mov r15, r2
    mov.l r2, @-r15
    mov #0x0, r7
    mov r7, r6
    mov r7, r5
    bsr gfs_get_file_info
    mov r14, r4
    add #0x4, r15
    mov.l @r15, r0
    tst #0x40, r0
    bt .L_0600AAE0
    mov.l .L_copy_set_sectors_0600AB58, r3
    mov #0x0, r5
    jsr @r3
    mov r13, r4
    mov.l .L_copy_set_buffer_0600AB5C, r2
    mov #0x1, r7
    mov #0x0, r6
    mov r6, r5
    jsr @r2
    mov r13, r4
    bra .L_0600AB08
    nop
.L_0600AAE0:
    mov.l @(52, r13), r4
    tst r4, r4
    bt .L_0600AAEC
    mov r4, r0
    cmp/eq #0x6, r0
    bf .L_0600AB08
.L_0600AAEC:
    mov.l .L_copy_set_sectors_0600AB58, r2
    mov r12, r5
    jsr @r2
    mov r13, r4
    mov.l @(12, r15), r6
    mov #0x1, r7
    mov.l @(8, r15), r5
    mov.l .L_copy_set_buffer_0600AB5C, r3
    jsr @r3
    mov r13, r4
    mov.l .L_copy_allow_0600AB60, r2
    jsr @r2
    mov r13, r4
    mov #0x1, r11
.L_0600AB08:
    tst r11, r11
    bf .L_0600AB10
    bra .L_0600AB18
    mov #-0x10, r4
.L_0600AB10:
    bsr gfs_add_active
    mov r14, r4
    mov.l r9, @(8, r14)
    mov #0x0, r4
.L_0600AB18:
    bsr gfs_set_error
    nop
    add #0x14, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
