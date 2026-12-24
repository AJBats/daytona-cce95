/* write_ghost_file: CCE's 0602A3A8-0602A4B3
 * write_save_file for the ghost's file: writes r6 under its name and comment with today's date to
 * listed partition r4. */
    .global write_ghost_file
write_ghost_file:
    mov.l r14, @-r15
    mov r4, r0
    mov.l .L_ghost_name_0602A48C, r5
    mov.l r13, @-r15
    sts.l pr, @-r15
    sts.l macl, @-r15
    mov.l .L_copy_name_0602A490, r3
    add #-0x38, r15
    mov.w r0, @(4, r15)
    mov r15, r4
    mov.l r6, @r15
    add #0x14, r4
    mov.l r7, @(8, r15)
    jsr @r3
    nop
    mov r15, r4
    mov.l .L_copy_name_0602A490, r3
    add #0x20, r4
    mov.l @(8, r15), r5
    jsr @r3
    nop
    mov #0x0, r2
    mov #0x2B, r0
    mov.b r2, @(r0, r15)
    bsr read_clock
    nop
    mov.l .L_DAT_0603A6B0_0602A494, r4
    mov #0x64, r3
    mov.l .L_pool_0602A498, r2
    mov r15, r1
    mov.b @r4, r5
    add #0x10, r1
    mov.b @(1, r4), r0
    extu.b r5, r5
    mulu.w r3, r5
    extu.b r0, r0
    sts macl, r5
    add r0, r5
    add r2, r5
    mov r5, r0
    mov.b r0, @(12, r15)
    mov.b @(2, r4), r0
    mov.b r0, @(13, r15)
    mov.b @(4, r4), r0
    mov.b r0, @(14, r15)
    mov.b @(5, r4), r0
    mov.b r0, @(15, r15)
    mov.b @(6, r4), r0
    mov.b r0, @r1
    mov r15, r1
    mov.b @(3, r4), r0
    add #0x11, r1
    mov.b r0, @r1
    mov r15, r4
    mov.l .L_backup_set_date_0602A49C, r1
    add #0xC, r4
    jsr @r1
    nop
    mov.l r0, @(44, r15)
    mov #0x1, r14
    mov.l .L_pool_0602A4A0, r3
    mov.l r3, @(48, r15)
    mov.l .L_pool_0602A4A4, r13
.L_0602A426:
    mov.b @r13, r2
    extu.b r2, r2
    and r14, r2
    cmp/eq r14, r2
    bt .L_0602A426
    mov.b r14, @r13
    mov #0x1A, r2
    mov.l .L_pool_0602A4A8, r3
    mov.b r2, @r3
.L_0602A438:
    mov.b @r13, r0
    extu.b r0, r0
    tst r14, r0
    bf .L_0602A438
    mov.l @r15, r6
    mov r15, r5
    mov.w @(4, r15), r0
    mov #0x0, r7
    add #0x14, r5
    mov r0, r3
    shll2 r0
    shll r0
    add r3, r0
    shll2 r0
    mov.l .L_backup_write_0602A4B0, r3
    exts.w r0, r4
    mov.l .L_save_devices_0602A4AC, r0
    mov.w @(r0, r4), r4
    jsr @r3
    extu.w r4, r4
    mov r0, r4
.L_0602A462:
    mov.b @r13, r3
    extu.b r3, r3
    and r14, r3
    cmp/eq r14, r3
    bt .L_0602A462
    mov.b r14, @r13
    mov #0x19, r3
    mov.l .L_pool_0602A4A8, r2
    mov.b r3, @r2
.L_0602A474:
    mov.b @r13, r0
    extu.b r0, r0
    tst r14, r0
    bf .L_0602A474
    mov r4, r0
    add #0x38, r15
    lds.l @r15+, macl
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
    .2byte 0xFFFF
    .balign 4
.L_ghost_name_0602A48C:
    .4byte ghost_name
.L_copy_name_0602A490:
    .4byte copy_name
.L_DAT_0603A6B0_0602A494:
    .4byte DAT_0603A6B0
.L_pool_0602A498:
    .4byte 0x0000F844
.L_backup_set_date_0602A49C:
    .4byte backup_set_date
.L_pool_0602A4A0:
    .4byte 0x0000F111
.L_pool_0602A4A4:
    .4byte 0x20100063
.L_pool_0602A4A8:
    .4byte 0x2010001F
.L_save_devices_0602A4AC:
    .4byte save_devices
.L_backup_write_0602A4B0:
    .4byte backup_write
