/* drive_stop: CCE's 0600DFB0-0600E047
 * Stops the CD's reading for a file. */
    .global drive_stop
drive_stop:
    mov.l r14, @-r15
    mov #0x0, r1
    mov.w .L_wpool_0600E02C, r0
    mov.l r13, @-r15
    sts.l pr, @-r15
    mov r4, r13
    mov.l .L_gfs_memory_0600E034, r14
    add #-0x10, r15
    mov.l r5, @(4, r15)
    add #0x1C, r13
    mov.l @r14, r3
    mov r15, r5
    mov r3, r2
    add #0x8, r5
    mov.l r1, @(r0, r2)
    add #-0x4, r0
    mov.l r1, @(r0, r3)
    mov #0x3, r2
    mov r15, r3
    add #0x8, r3
    mov.l r2, @r3
    mov.l .L_drive_stop_if_mine_0600E038, r3
    jsr @r3
    mov r13, r4
    mov.l @(4, r15), r0
    tst r0, r0
    bt .L_0600DFEC
    mov.l .L_cdr_wait_paused_0600E03C, r3
    jsr @r3
    nop
.L_0600DFEC:
    mov.l .L_drive_empty_buffer_0600E040, r2
    jsr @r2
    mov r13, r4
    mov.l .L_drive_is_mine_0600E044, r3
    jsr @r3
    mov r13, r4
    tst r0, r0
    bt .L_0600E020
    mov.l .L_drive_give_up_0600E030, r3
    jsr @r3
    mov r13, r4
    mov r15, r4
    bsr drive_get_state
    mov #0x0, r5
    mov.l @r14, r3
    mov.l @r15, r2
    mov.w .L_wpool_0600E02C, r0
    mov.l @(r0, r3), r1
    cmp/gt r2, r1
    bt .L_0600E020
    mov.l @r14, r3
    mov r3, r2
    mov.w .L_wpool_0600E02C, r0
    mov.l @(r0, r2), r1
    add #-0x4, r0
    mov.l r1, @(r0, r3)
.L_0600E020:
    add #0x10, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_0600E02A:
    .2byte 0x00AC
.L_wpool_0600E02C:
    .2byte 0x00B0
    .2byte 0xFFFF
    .balign 4
.L_drive_give_up_0600E030:
    .4byte drive_give_up
.L_gfs_memory_0600E034:
    .4byte gfs_memory
.L_drive_stop_if_mine_0600E038:
    .4byte drive_stop_if_mine
.L_cdr_wait_paused_0600E03C:
    .4byte cdr_wait_paused
.L_drive_empty_buffer_0600E040:
    .4byte drive_empty_buffer
.L_drive_is_mine_0600E044:
    .4byte drive_is_mine
