/* cd_wait_data: CCE's 06009E70-06009EB9
 * Waits until the CD block has data to give (DRDY). */
    .global cd_wait_data
cd_wait_data:
    mov.l r14, @-r15
    sts.l pr, @-r15
    add #-0xC, r15
    mov.l r4, @(4, r15)
    mov.l @(4, r15), r0
    cmp/eq #0x1, r0
    bf/s .L_06009E82
    mov #0x2, r4
    mov.w .L_wpool_06009EFC, r4
.L_06009E82:
    mov r15, r5
    mov.l .L_cd_wait_any_flag_06009F00, r2
    jsr @r2
    nop
    mov r0, r14
    mov.l @(4, r15), r0
    cmp/eq #0x1, r0
    bf .L_06009E9E
    tst r14, r14
    bf .L_06009E9E
    mov.l @r15, r0
    tst #0x80, r0
    bt .L_06009E9E
    mov #-0x4, r14
.L_06009E9E:
    tst r14, r14
    bt .L_06009EAA
    mov r15, r4
    add #0x8, r4
    bsr cd_end_data
    nop
.L_06009EAA:
    mov.l .L_cd_write_flags_06009F04, r2
    jsr @r2
    mov #-0x3, r4
    mov r14, r0
    add #0xC, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
