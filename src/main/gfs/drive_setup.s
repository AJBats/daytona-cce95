/* drive_setup: CCE's 0600DCC2-0600DDA9
 * Fills the drive's half of the file record. */
    .global drive_setup
drive_setup:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov r5, r13
    mov.l r12, @-r15
    tst r13, r13
    mov.l r11, @-r15
    mov r4, r12
    mov.l r10, @-r15
    mov.l r9, @-r15
    sts.l pr, @-r15
    mov r6, r9
    mov.w .L_wpool_0600DD4A, r10
    bf/s .L_0600DCF6
    mov r4, r14
    mov r14, r5
    mov.l .L_cdr_get_file_info_0600DD58, r3
    add #0x4, r5
    mov.l r9, @r14
    jsr @r3
    mov r9, r4
    tst r0, r0
    bt .L_0600DCF2
    bra .L_0600DD9A
    mov #0x0, r0
.L_0600DCF2:
    bra .L_0600DD26
    mov.l @(8, r14), r11
.L_0600DCF6:
    mov.b @(11, r13), r0
    extu.b r0, r0
    tst #0x80, r0
    bt/s .L_0600DD0E
    mov.l @(4, r13), r11
    mov.w .L_wpool_0600DD4C, r1
    add r11, r1
    mov.l .L_divide_hardware_0600DD5C, r3
    jsr @r3
    mov r10, r0
    mul.l r10, r0
    sts macl, r11
.L_0600DD0E:
    mov.l r9, @r14
    mov.l @r13, r2
    mov.l r2, @(4, r14)
    mov.l r11, @(8, r14)
    mov.b @(8, r13), r0
    mov.b r0, @(12, r14)
    mov.b @(9, r13), r0
    mov.b r0, @(13, r14)
    mov.b @(10, r13), r0
    mov.b r0, @(14, r14)
    mov.b @(11, r13), r0
    mov.b r0, @(15, r14)
.L_0600DD26:
    mov.b @(11, r13), r0
    bsr drive_sector_size
    extu.b r0, r4
    mov.l r0, @(16, r14)
    mov.w .L_wpool_0600DD4C, r2
    add r11, r2
    shlr8 r2
    shlr2 r2
    shlr r2
    mov.l r2, @(20, r14)
    mov.l @(16, r14), r0
    tst r0, r0
    bf/s .L_0600DD60
    mov #0x0, r13
    bra .L_0600DD74
    mov.l r13, @(24, r14)
.L_wpool_0600DD46:
    .2byte 0x00C4
.L_wpool_0600DD48:
    .2byte 0x00CC
.L_wpool_0600DD4A:
    .2byte 0x0800
.L_wpool_0600DD4C:
    .2byte 0x07FF
    .2byte 0xFFFF
    .balign 4
.L_gfs_memory_0600DD50:
    .4byte gfs_memory
.L_cdr_init_0600DD54:
    .4byte cdr_init
.L_cdr_get_file_info_0600DD58:
    .4byte cdr_get_file_info
.L_divide_hardware_0600DD5C:
    .4byte divide_hardware
.L_0600DD60:
    mov.l .L_modulo_hardware_0600DF04, r2
    mov r11, r1
    jsr @r2
    mov r10, r0
    mov.l .L_modulo_hardware_0600DF04, r3
    mov r10, r1
    sub r0, r1
    jsr @r3
    mov r10, r0
    mov.l r0, @(24, r14)
.L_0600DD74:
    mov.l .L_drive_take_buffer_0600DF08, r2
    jsr @r2
    mov r12, r4
    tst r0, r0
    bf .L_0600DD82
    bra .L_0600DD9A
    mov #0x0, r0
.L_0600DD82:
    mov #0x4C, r0
    mov.l .L_pool_0600DF0C, r3
    mov.l r13, @(r0, r12)
    mov #0x50, r0
    mov.l r13, @(r0, r12)
    mov #0x58, r0
    mov.l r13, @(r0, r12)
    mov #0x54, r0
    mov.l r13, @(r0, r12)
    mov #0x5C, r0
    mov.l r3, @(r0, r12)
    mov #0x1, r0
.L_0600DD9A:
    lds.l @r15+, pr
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
