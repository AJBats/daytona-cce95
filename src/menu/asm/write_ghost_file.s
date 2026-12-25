/* write_ghost_file: CCE's 06037104-0603720F
 * The same code as the backup program's write_ghost_file.
 * Nothing in the program leads here. */
    .global write_ghost_file
write_ghost_file:
    mov.l r14, @-r15
    mov r4, r0
    mov.l .L_daytona96_1_text_060371E8, r5
    mov.l r13, @-r15
    sts.l pr, @-r15
    sts.l macl, @-r15
    mov.l .L_copy_name_060371EC, r3
    add #-0x38, r15
    mov.w r0, @(4, r15)
    mov r15, r4
    mov.l r6, @r15
    add #0x14, r4
    mov.l r7, @(8, r15)
    jsr @r3
    nop
    mov r15, r4
    mov.l .L_copy_name_060371EC, r3
    add #0x20, r4
    mov.l @(8, r15), r5
    jsr @r3
    nop
    mov #0x0, r2
    mov #0x2B, r0
    mov.b r2, @(r0, r15)
    bsr read_clock
    nop
    mov.l .L_clock_now_060371F0, r4
    mov #0x64, r3
    mov.l .L_pool_060371F4, r2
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
    mov.l .L_backup_set_date_060371F8, r1
    add #0xC, r4
    jsr @r1
    nop
    mov.l r0, @(44, r15)
    mov #0x1, r14
    mov.l .L_pool_060371FC, r3
    mov.l r3, @(48, r15)
    mov.l .L_pool_06037200, r13
.L_06037182:
    mov.b @r13, r2
    extu.b r2, r2
    and r14, r2
    cmp/eq r14, r2
    bt .L_06037182
    mov.b r14, @r13
    mov #0x1A, r2
    mov.l .L_pool_06037204, r3
    mov.b r2, @r3
.L_06037194:
    mov.b @r13, r0
    extu.b r0, r0
    tst r14, r0
    bf .L_06037194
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
    mov.l .L_backup_write_0603720C, r3
    exts.w r0, r4
    mov.l .L_save_devices_06037208, r0
    mov.w @(r0, r4), r4
    jsr @r3
    extu.w r4, r4
    mov r0, r4
.L_060371BE:
    mov.b @r13, r3
    extu.b r3, r3
    and r14, r3
    cmp/eq r14, r3
    bt .L_060371BE
    mov.b r14, @r13
    mov #0x19, r3
    mov.l .L_pool_06037204, r2
    mov.b r3, @r2
.L_060371D0:
    mov.b @r13, r0
    extu.b r0, r0
    tst r14, r0
    bf .L_060371D0
    mov r4, r0
    add #0x38, r15
    lds.l @r15+, macl
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
    .2byte 0xFFFF
    .balign 4
.L_daytona96_1_text_060371E8:
    .4byte daytona96_1_text
.L_copy_name_060371EC:
    .4byte copy_name
.L_clock_now_060371F0:
    .4byte clock_now
.L_pool_060371F4:
    .4byte 0x0000F844
.L_backup_set_date_060371F8:
    .4byte backup_set_date
.L_pool_060371FC:
    .4byte 0x0000F111
.L_pool_06037200:
    .4byte 0x20100063
.L_pool_06037204:
    .4byte 0x2010001F
.L_save_devices_06037208:
    .4byte save_devices
.L_backup_write_0603720C:
    .4byte backup_write
