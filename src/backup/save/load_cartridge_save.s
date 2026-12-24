/* load_cartridge_save: CCE's 06034D8A-06034DF7
 * read_cartridge_save until the sum is right, three tries. 0 if it worked. */
    .global load_cartridge_save
load_cartridge_save:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov #0x0, r13
    mov.l r12, @-r15
    mov r13, r14
    mov.l r11, @-r15
    mov #0x1, r12
    mov.l r10, @-r15
    sts.l pr, @-r15
    mov.l .L_save_sum_right_06034DEC, r10
    mov.l .L_read_cartridge_save_06034DF4, r11
.L_06034DA0:
    jsr @r11
    nop
    mov r0, r4
    extu.b r4, r3
    tst r3, r3
    bf .L_06034DBC
    jsr @r10
    nop
    tst r0, r0
    bt/s .L_06034DBA
    add #0x1, r14
    bra .L_06034DBC
    mov r13, r4
.L_06034DBA:
    mov r12, r4
.L_06034DBC:
    extu.b r4, r2
    tst r2, r2
    bt .L_06034DCA
    extu.b r14, r3
    mov #0x3, r2
    cmp/ge r2, r3
    bf .L_06034DA0
.L_06034DCA:
    mov r4, r0
    lds.l @r15+, pr
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_06034DDA:
    .2byte 0xFF68
.L_wpool_06034DDC:
    .2byte 0x0098
    .2byte 0xFFFF
    .balign 4
.L_save_file_names_06034DE0:
    .4byte save_file_names
.L_save_devices_06034DE4:
    .4byte save_devices
.L_backup_dir_06034DE8:
    .4byte backup_dir
.L_save_sum_right_06034DEC:
    .4byte save_sum_right
.L_read_system_save_06034DF0:
    .4byte read_system_save
.L_read_cartridge_save_06034DF4:
    .4byte read_cartridge_save
