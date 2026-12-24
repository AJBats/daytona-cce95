/* gfs_parse_folder: CCE's 0600CAB8-0600CB1D
 * Reads the folder open as r4 into the list r5. */
    .global gfs_parse_folder
gfs_parse_folder:
    mov.l r14, @-r15
    mov r4, r14
    mov.l r13, @-r15
    tst r14, r14
    sts.l pr, @-r15
    add #-0x8, r15
    mov.l r6, @(4, r15)
    bt/s .L_0600CAF8
    mov r5, r13
    mov r15, r3
    mov.l .L_gfs_get_file_info_0600CCC4, r2
    mov #0x0, r7
    mov.l r3, @-r15
    mov r7, r6
    mov r7, r5
    jsr @r2
    mov r14, r4
    add #0x4, r15
    mov.l @r15, r0
    tst #0x80, r0
    bf .L_0600CAE6
    bra .L_0600CB14
    mov #-0x6, r0
.L_0600CAE6:
    mov.l @(4, r15), r5
    mov.l .L_gfs_start_cd_read_0600CCC8, r3
    jsr @r3
    mov r14, r4
    mov r0, r4
    tst r4, r4
    bt .L_0600CAF8
    bra .L_0600CB14
    mov r4, r0
.L_0600CAF8:
    mov.l @r13, r2
    tst r2, r2
    bf .L_0600CB0A
    mov.l @(4, r13), r6
    mov.l @(8, r13), r5
    bsr gfs_parse_short
    mov r14, r4
    bra .L_0600CB12
    nop
.L_0600CB0A:
    mov.l @(4, r13), r6
    mov.l @(8, r13), r5
    bsr gfs_parse_named
    mov r14, r4
.L_0600CB12:
    mov r0, r4
.L_0600CB14:
    add #0x8, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
