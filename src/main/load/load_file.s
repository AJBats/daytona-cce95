/* load_file: CCE's 060058B4-0600594F
 * Loads the file named r4 to r5, in three tries. If all fail, load_failed. r0 is the number of
 * bytes, or below 0. */
    .global load_file
load_file:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov #-0x1, r10
    mov.w .L_wpool_06005934, r11
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_not_loading_06005938, r3
    add #-0x8, r15
    mov.l .L_gfs_open_0600593C, r8
    mov.l r4, @(4, r15)
    mov.l r5, @r15
    mov #0x0, r4
    mov.l .L_pool_06005940, r9
    mov r4, r12
    mov.b r4, @r3
.L_060058DA:
    mov.l @(4, r15), r4
    mov.l .L_gfs_name_to_id_06005944, r3
    jsr @r3
    nop
    jsr @r8
    mov r0, r4
    mov r0, r13
    tst r13, r13
    bf .L_060058F0
    bra .L_06005910
    mov r10, r14
.L_060058F0:
    mov.l @r15, r6
    mov r11, r5
    mov.l .L_gfs_read_06005948, r3
    mov r9, r7
    jsr @r3
    mov r13, r4
    mov.l .L_gfs_close_0600594C, r2
    mov r0, r14
    jsr @r2
    mov r13, r4
    cmp/pz r14
    bt/s .L_06005910
    add #0x1, r12
    mov #0x3, r2
    cmp/ge r2, r12
    bf .L_060058DA
.L_06005910:
    cmp/pz r14
    bt .L_06005918
    bsr load_failed
    nop
.L_06005918:
    mov.l .L_not_loading_06005938, r3
    mov r14, r0
    mov #0x1, r2
    mov.b r2, @r3
    add #0x8, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_06005934:
    .2byte 0x01C0
    .2byte 0xFFFF
    .balign 4
.L_not_loading_06005938:
    .4byte not_loading
.L_gfs_open_0600593C:
    .4byte gfs_open
.L_pool_06005940:
    .4byte 0x000E0000
.L_gfs_name_to_id_06005944:
    .4byte gfs_name_to_id
.L_gfs_read_06005948:
    .4byte gfs_read
.L_gfs_close_0600594C:
    .4byte gfs_close
