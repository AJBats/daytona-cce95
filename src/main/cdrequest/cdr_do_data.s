/* cdr_do_data: CCE's 0600F9FE-0600FA8B
 * The step for cdr_ask_data. */
    .global cdr_do_data
cdr_do_data:
    mov.l r14, @-r15
    mov.l r13, @-r15
    sts.l pr, @-r15
    mov.l .L_cdr_memory_0600FA80, r13
    add #-0x4, r15
    mov.w .L_wpool_0600FA74, r0
    mov.l r4, @r15
    mov.l @r13, r14
    mov.l @(r0, r14), r0
    cmp/eq #0x1, r0
    bf .L_0600FA42
    mov.w .L_wpool_0600FA76, r0
    mov.l @(r0, r14), r6
    mov.l .L_cd_get_sectors_0600FA84, r3
    add #-0x4, r0
    mov.l @(r0, r14), r5
    add #-0x4, r0
    jsr @r3
    mov.l @(r0, r14), r4
    mov r0, r4
    tst r4, r4
    bt .L_0600FA2E
    bra .L_0600FA66
    mov #0x1, r0
.L_0600FA2E:
    bsr cdr_keep_status
    nop
    mov.l @r15, r2
    mov.w .L_wpool_0600FA74, r0
    mov.l @r2, r3
    add #0x1, r3
    mov.l r3, @r2
    mov.l @r13, r2
    mov #0x2, r3
    mov.l r3, @(r0, r2)
.L_0600FA42:
    mov.l @r13, r0
    mov.w .L_wpool_0600FA74, r1
    mov.l @(r0, r1), r0
    cmp/eq #0x2, r0
    bf .L_0600FA64
    mov.l .L_cd_wait_data_0600FA88, r2
    jsr @r2
    mov #0x0, r4
    mov r0, r4
    tst r4, r4
    bf .L_0600FA64
    mov.l @r13, r3
    mov #0x0, r4
    mov.w .L_wpool_0600FA74, r0
    mov.l r4, @(r0, r3)
    bra .L_0600FA66
    mov r4, r0
.L_0600FA64:
    mov #0x1, r0
.L_0600FA66:
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_0600FA70:
    .2byte 0x0310
.L_wpool_0600FA72:
    .2byte 0x030C
.L_wpool_0600FA74:
    .2byte 0x0328
.L_wpool_0600FA76:
    .2byte 0x0334
    .balign 4
.L_cd_calc_size_0600FA78:
    .4byte cd_calc_size
.L_cd_get_size_0600FA7C:
    .4byte cd_get_size
.L_cdr_memory_0600FA80:
    .4byte cdr_memory
.L_cd_get_sectors_0600FA84:
    .4byte cd_get_sectors
.L_cd_wait_data_0600FA88:
    .4byte cd_wait_data
