/* cdr_do_filter_connections: CCE's 0600FE9C-06010019
 * The step for cdr_ask_filter_connection. */
    .global cdr_do_filter_connections
cdr_do_filter_connections:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov #0x0, r12
    mov.l .L_cdr_memory_0600FF88, r14
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov #0x1, r10
    mov.w .L_wpool_0600FF7E, r11
    mov.l r9, @-r15
    mov.l r8, @-r15
    mov #0x2, r9
    sts.l pr, @-r15
    add #-0x4, r15
    mov.l .L_cd_set_filter_connection_0600FF84, r8
    mov.l r4, @r15
    bra .L_0600FF5A
    mov r12, r13
.L_0600FEC0:
    mov.l @r14, r0
    mov r13, r3
    mov r13, r2
    shll r3
    add r2, r3
    shll2 r3
    mov.w .L_wpool_0600FF80, r2
    exts.w r3, r3
    add r2, r0
    add r3, r0
    mov.l @(4, r0), r0
    cmp/eq #-0x2, r0
    bf/s .L_0600FEE2
    mov.l @r14, r0
    mov r12, r5
    bra .L_0600FEFA
    mov r11, r6
.L_0600FEE2:
    mov r10, r5
    mov.l @r14, r6
    mov r13, r3
    mov r13, r1
    shll r3
    add r1, r3
    shll2 r3
    mov.w .L_wpool_0600FF80, r1
    exts.w r3, r3
    add r1, r6
    add r3, r6
    mov.l @(4, r6), r6
.L_0600FEFA:
    mov r13, r3
    mov r13, r2
    shll r3
    add r2, r3
    shll2 r3
    mov.w .L_wpool_0600FF80, r2
    exts.w r3, r3
    add r2, r0
    add r3, r0
    mov.l @(8, r0), r0
    cmp/eq #-0x2, r0
    bf/s .L_0600FF18
    mov.l @r14, r4
    bra .L_0600FF30
    mov r11, r7
.L_0600FF18:
    mov.l @r14, r7
    mov r13, r3
    or r9, r5
    mov r13, r1
    shll r3
    add r1, r3
    mov.w .L_wpool_0600FF80, r1
    shll2 r3
    exts.w r3, r3
    add r1, r7
    add r3, r7
    mov.l @(8, r7), r7
.L_0600FF30:
    mov r13, r3
    mov r13, r2
    shll r3
    add r2, r3
    mov.w .L_wpool_0600FF80, r2
    shll2 r3
    exts.w r3, r3
    add r2, r4
    add r3, r4
    jsr @r8
    mov.l @r4, r4
    mov r0, r4
    tst r4, r4
    bf .L_0600FF64
    bsr cdr_keep_status
    nop
    mov.l @r15, r3
    add #0x1, r13
    mov.l @r3, r2
    add #0x1, r2
    mov.l r2, @r3
.L_0600FF5A:
    mov.l @r14, r3
    mov.w .L_wpool_0600FF82, r0
    mov.l @(r0, r3), r2
    cmp/ge r2, r13
    bf .L_0600FEC0
.L_0600FF64:
    mov.l @r14, r1
    mov.w .L_wpool_0600FF82, r0
    mov.l @(r0, r1), r3
    cmp/ge r3, r13
    bf .L_0600FF76
    mov.l @r14, r1
    mov.w .L_wpool_0600FF82, r0
    bra .L_0600FFE8
    mov.l r12, @(r0, r1)
.L_0600FF76:
    bra .L_0600FFD8
    mov r12, r4
.L_wpool_0600FF7A:
    .2byte 0x0368
.L_wpool_0600FF7C:
    .2byte 0x0360
.L_wpool_0600FF7E:
    .2byte 0x00FF
.L_wpool_0600FF80:
    .2byte 0x01E4
.L_wpool_0600FF82:
    .2byte 0x01DC
    .balign 4
.L_cd_set_filter_connection_0600FF84:
    .4byte cd_set_filter_connection
.L_cdr_memory_0600FF88:
    .4byte cdr_memory
.L_0600FF8C:
    mov.l @r14, r7
    mov r4, r5
    mov.w .L_wpool_060100EA, r3
    mov r4, r2
    add r3, r7
    shll r5
    add r2, r5
    shll2 r5
    exts.w r5, r5
    mov r7, r1
    add r5, r1
    mov r13, r6
    mov r13, r2
    shll r6
    add r2, r6
    shll2 r6
    exts.w r6, r6
    mov r7, r0
    mov.l @(r0, r6), r2
    mov.l r2, @r1
    mov.l @r14, r7
    mov r3, r2
    add r2, r7
    mov r7, r1
    add r5, r1
    mov r7, r0
    add r6, r0
    mov.l @(4, r0), r0
    mov.l r0, @(4, r1)
    mov r2, r1
    mov.l @r14, r7
    add r1, r7
    add r7, r5
    add r7, r6
    mov.l @(8, r6), r3
    add #0x1, r13
    mov.l r3, @(8, r5)
    add #0x1, r4
.L_0600FFD8:
    mov.l @r14, r2
    mov.w .L_wpool_060100EC, r0
    mov.l @(r0, r2), r3
    cmp/ge r3, r13
    bf .L_0600FF8C
    mov.l @r14, r1
    mov.w .L_wpool_060100EC, r0
    mov.l r4, @(r0, r1)
.L_0600FFE8:
    bsr cdr_flag_set
    mov #0x40, r4
    tst r0, r0
    bt .L_06010000
    mov.l @r14, r3
    mov.w .L_wpool_060100EC, r0
    mov.l @(r0, r3), r0
    tst r0, r0
    bf .L_06010000
    mov.l @r14, r2
    mov.w .L_wpool_060100EE, r0
    mov.l r12, @(r0, r2)
.L_06010000:
    mov.l @r14, r0
    mov.w .L_wpool_060100EC, r1
    mov.l @(r0, r1), r0
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
