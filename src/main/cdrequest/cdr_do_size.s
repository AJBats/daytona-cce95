/* cdr_do_size: CCE's 0600F8AA-0600F9FD
 * The step for cdr_ask_size. */
    .global cdr_do_size
cdr_do_size:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov r4, r12
    mov.l .L_cdr_memory_0600F960, r14
    sts.l pr, @-r15
    mov.w .L_wpool_0600F952, r0
    add #-0x8, r15
    mov.l @r14, r11
    mov.l @(r0, r11), r0
    cmp/eq #0x1, r0
    bf/s .L_0600F938
    mov #0x0, r13
    mov r15, r5
    mov.w .L_wpool_0600F954, r0
    mov.l .L_cd_get_sector_count_0600F968, r3
    jsr @r3
    mov.l @(r0, r11), r4
    bsr cdr_keep_status
    nop
    mov.l @r12, r3
    add #0x1, r3
    mov.l r3, @r12
    mov.l @r14, r2
    mov.w .L_wpool_0600F956, r0
    mov.l @(r0, r2), r3
    mov.l @r15, r1
    sub r3, r1
    mov.l r1, @r15
    mov.l @r14, r4
    mov.w .L_wpool_0600F958, r0
    mov.l @(r0, r4), r4
    cmp/ge r4, r1
    bt .L_0600F8F6
    mov.l @r15, r2
    bra .L_0600F8F8
    nop
.L_0600F8F6:
    mov r4, r2
.L_0600F8F8:
    mov.l r2, @r15
    mov.l @r14, r3
    mov.w .L_wpool_0600F95A, r0
    mov.l @(r0, r3), r2
    mov.l @r15, r1
    mov.l r1, @r2
    mov.l @r14, r3
    mov.w .L_wpool_0600F95C, r0
    mov.l @(r0, r3), r0
    tst r0, r0
    bf .L_0600F918
    mov.l @r14, r2
    mov.w .L_wpool_0600F952, r0
    mov.l r13, @(r0, r2)
    bra .L_0600F9F0
    mov r13, r0
.L_0600F918:
    mov.l @r15, r3
    cmp/pl r3
    bt .L_0600F930
    mov.l @r14, r1
    mov.w .L_wpool_0600F952, r0
    mov.l r13, @(r0, r1)
    mov.l @r14, r3
    add #0x18, r0
    mov.l @(r0, r3), r2
    mov.l r13, @r2
    bra .L_0600F9F0
    mov r13, r0
.L_0600F930:
    mov.l @r14, r3
    mov #0x2, r2
    mov.w .L_wpool_0600F952, r0
    mov.l r2, @(r0, r3)
.L_0600F938:
    mov.l @r14, r0
    mov.w .L_wpool_0600F952, r1
    mov.l @(r0, r1), r0
    cmp/eq #0x2, r0
    bf .L_0600F9AA
    mov.l @r14, r0
    mov.l @(52, r0), r0
    cmp/eq #-0x1, r0
    bt .L_0600F96C
    bra .L_0600F9F0
    mov #0x2, r0
.L_wpool_0600F94E:
    .2byte 0x0304
.L_wpool_0600F950:
    .2byte 0x0308
.L_wpool_0600F952:
    .2byte 0x030C
.L_wpool_0600F954:
    .2byte 0x0310
.L_wpool_0600F956:
    .2byte 0x0314
.L_wpool_0600F958:
    .2byte 0x0318
.L_wpool_0600F95A:
    .2byte 0x0320
.L_wpool_0600F95C:
    .2byte 0x0324
    .2byte 0xFFFF
    .balign 4
.L_cdr_memory_0600F960:
    .4byte cdr_memory
.L_cd_set_connection_0600F964:
    .4byte cd_set_connection
.L_cd_get_sector_count_0600F968:
    .4byte cd_get_sector_count
.L_0600F96C:
    mov.l @r14, r2
    mov r2, r3
    mov.w .L_wpool_0600FA70, r0
    mov.l @(r0, r3), r1
    mov.l .L_cd_calc_size_0600FA78, r3
    add #0x10, r0
    mov.l r1, @(52, r2)
    mov.l @r14, r6
    mov.l @r14, r5
    mov.l @(r0, r6), r6
    mov.l @r14, r4
    add #-0xC, r0
    mov.l @r6, r6
    mov.l @(r0, r5), r5
    add #-0x4, r0
    jsr @r3
    mov.l @(r0, r4), r4
    mov r0, r4
    tst r4, r4
    bt .L_0600F998
    bra .L_0600F9F0
    mov #0x2, r0
.L_0600F998:
    bsr cdr_keep_status
    nop
    mov.l @r12, r2
    add #0x1, r2
    mov.l r2, @r12
    mov #0x3, r2
    mov.w .L_wpool_0600FA72, r0
    mov.l @r14, r3
    mov.l r2, @(r0, r3)
.L_0600F9AA:
    mov.l @r14, r0
    mov.w .L_wpool_0600FA72, r1
    mov.l @(r0, r1), r0
    cmp/eq #0x3, r0
    bf .L_0600F9EE
    mov.l .L_cd_get_size_0600FA7C, r2
    mov r15, r4
    add #0x4, r4
    jsr @r2
    nop
    mov r0, r4
    tst r4, r4
    bt .L_0600F9C8
    bra .L_0600F9F0
    mov #0x1, r0
.L_0600F9C8:
    bsr cdr_keep_status
    nop
    mov.l @r12, r2
    add #0x1, r2
    mov.l r2, @r12
    mov.l @r14, r3
    mov.w .L_wpool_0600FA72, r0
    mov.l r13, @(r0, r3)
    mov.l @r14, r3
    add #0x18, r0
    mov.l @(4, r15), r1
    mov.l @(r0, r3), r2
    shll r1
    mov.l r1, @r2
    mov.l @r14, r3
    mov #-0x1, r2
    mov.l r2, @(52, r3)
    bra .L_0600F9F0
    mov r13, r0
.L_0600F9EE:
    mov #0x1, r0
.L_0600F9F0:
    add #0x8, r15
    lds.l @r15+, pr
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
