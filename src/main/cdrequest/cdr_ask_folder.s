/* cdr_ask_folder: CCE's 0600F28E-0600F30D
 * Asks for the CD block to go to a folder. */
    .global cdr_ask_folder
cdr_ask_folder:
    mov.l r14, @-r15
    sts.l pr, @-r15
    add #-0x4, r15
    mov.l .L_cdr_memory_0600F2D0, r14
    mov.l @r14, r7
    mov r7, r0
    add #0x18, r0
    mov.b @(r0, r5), r0
    cmp/eq #0x1, r0
    bf .L_0600F2AA
    mov r7, r0
    mov.b @(r0, r5), r0
    cmp/eq #0x1, r0
    bt .L_0600F2B4
.L_0600F2AA:
    mov #-0x5, r0
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_0600F2B4:
    mov.w .L_wpool_0600F2C8, r0
    mov.l @(r0, r7), r1
    tst r1, r1
    bt .L_0600F2D8
    mov #-0x1, r0
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_wpool_0600F2C6:
    .2byte 0x0348
.L_wpool_0600F2C8:
    .2byte 0x0360
    .2byte 0xFFFF
    .balign 4
.L_cd_seek_0600F2CC:
    .4byte cd_seek
.L_cdr_memory_0600F2D0:
    .4byte cdr_memory
.L_cd_get_sector_info_0600F2D4:
    .4byte cd_get_sector_info
.L_0600F2D8:
    mov r4, r0
    cmp/eq #-0x1, r0
    bf .L_0600F2E6
    mov #0x3, r2
    mov.w .L_wpool_0600F394, r0
    bra .L_0600F2EC
    mov.l r2, @(r0, r7)
.L_0600F2E6:
    mov #0x1, r1
    mov.w .L_wpool_0600F394, r0
    mov.l r1, @(r0, r7)
.L_0600F2EC:
    mov.l @r14, r3
    mov.w .L_wpool_0600F396, r0
    mov.w r4, @(r0, r3)
    add #0x2, r0
    mov.l @r14, r3
    mov r15, r4
    mov.w r5, @(r0, r3)
    add #0x2, r0
    mov.l @r14, r3
    mov.l r6, @(r0, r3)
    bsr cdr_do_folder
    nop
    mov #0x0, r0
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
