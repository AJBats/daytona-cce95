/* unused_file_bytes: CCE's 06006122-0600617B
 * r0 = the size in bytes of the file named r4. */
    .global unused_file_bytes
unused_file_bytes:
    mov.l r14, @-r15
    sts.l pr, @-r15
    add #-0xC, r15
    mov.l .L_gfs_name_to_id_0600616C, r3
    mov.l r4, @(8, r15)
    jsr @r3
    nop
    mov.l .L_gfs_open_06006170, r2
    jsr @r2
    mov r0, r4
    mov r0, r14
    mov.l .L_gfs_get_file_size_06006174, r3
    mov r15, r7
    add #0x4, r7
    mov r15, r6
    mov #0x0, r5
    jsr @r3
    mov r0, r4
    mov.l @r15, r2
    mov.l @(4, r15), r3
    add #-0x1, r2
    mov.l .L_gfs_close_06006178, r1
    shll8 r2
    shll2 r2
    shll r2
    add r3, r2
    mov.l r2, @(8, r15)
    jsr @r1
    mov r14, r4
    mov.l @(8, r15), r0
    add #0xC, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
    .2byte 0xFFFF
    .balign 4
.L_leave_game_06006168:
    .4byte leave_game
.L_gfs_name_to_id_0600616C:
    .4byte gfs_name_to_id
.L_gfs_open_06006170:
    .4byte gfs_open
.L_gfs_get_file_size_06006174:
    .4byte gfs_get_file_size
.L_gfs_close_06006178:
    .4byte gfs_close
