/* cdr_do_filters: CCE's 0600F6CE-0600F847
 * The step for cdr_ask_filter. */
    .global cdr_do_filters
cdr_do_filters:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov #0x1, r12
    mov.l .L_cdr_memory_0600F830, r14
    mov r4, r11
    mov.l r10, @-r15
    mov #0x0, r10
    mov.l r9, @-r15
    mov #0x3, r9
    mov.l r8, @-r15
    sts.l pr, @-r15
    bra .L_0600F7B2
    mov r10, r13
.L_0600F6EC:
    mov.l @r14, r0
    mov #0x58, r1
    mov.l @(r0, r1), r0
    cmp/eq #0x1, r0
    bf .L_0600F726
    mov r13, r3
    mov.l @r14, r8
    shll2 r3
    shll2 r3
    add #0x5C, r8
    add r3, r8
    mov.b @(1, r8), r0
    mov.b @r8, r4
    extu.b r0, r5
    mov.l .L_cd_set_filter_mode_0600F838, r3
    jsr @r3
    extu.b r4, r4
    mov r0, r4
    tst r4, r4
    bf .L_0600F7BC
    bsr cdr_keep_status
    nop
    mov.l @r11, r3
    mov #0x58, r0
    add #0x1, r3
    mov.l r3, @r11
    mov.l @r14, r2
    mov #0x2, r3
    mov.l r3, @(r0, r2)
.L_0600F726:
    mov #0x58, r1
    mov.l @r14, r0
    mov.l @(r0, r1), r0
    cmp/eq #0x2, r0
    bf .L_0600F778
    mov.l @r14, r8
    mov r13, r3
    mov.l .L_cd_set_filter_subheader_0600F83C, r2
    add #0x5C, r8
    shll2 r3
    shll2 r3
    add r3, r8
    mov r8, r5
    mov.b @r8, r4
    add #0x2, r5
    jsr @r2
    extu.b r4, r4
    mov r0, r4
    tst r4, r4
    bf .L_0600F7BC
    bsr cdr_keep_status
    nop
    mov.l @r11, r3
    add #0x1, r3
    mov.l r3, @r11
    mov.l @r14, r2
    mov r13, r3
    shll2 r3
    shll2 r3
    add #0x5C, r2
    add r2, r3
    mov.l @(12, r3), r0
    tst r0, r0
    bt .L_0600F772
    mov #0x58, r0
    mov.l @r14, r1
    bra .L_0600F778
    mov.l r9, @(r0, r1)
.L_0600F772:
    mov #0x58, r0
    mov.l @r14, r2
    mov.l r12, @(r0, r2)
.L_0600F778:
    mov.l @r14, r0
    mov #0x58, r1
    mov.l @(r0, r1), r0
    cmp/eq #0x3, r0
    bf .L_0600F7B0
    mov r13, r3
    mov.l .L_cd_set_filter_range_0600F840, r2
    shll2 r3
    mov.l @r14, r8
    shll2 r3
    add #0x5C, r8
    add r3, r8
    mov.l @(12, r8), r6
    mov.l @(8, r8), r5
    mov.b @r8, r4
    jsr @r2
    extu.b r4, r4
    mov r0, r4
    tst r4, r4
    bf .L_0600F7BC
    bsr cdr_keep_status
    nop
    mov.l @r11, r3
    mov #0x58, r0
    add #0x1, r3
    mov.l r3, @r11
    mov.l @r14, r2
    mov.l r12, @(r0, r2)
.L_0600F7B0:
    add #0x1, r13
.L_0600F7B2:
    mov #0x54, r0
    mov.l @r14, r3
    mov.l @(r0, r3), r2
    cmp/ge r2, r13
    bf .L_0600F6EC
.L_0600F7BC:
    mov.l @r14, r1
    mov #0x54, r0
    mov.l @(r0, r1), r3
    cmp/ge r3, r13
    bf .L_0600F7CE
    mov #0x54, r0
    mov.l @r14, r1
    bra .L_0600F800
    mov.l r10, @(r0, r1)
.L_0600F7CE:
    bra .L_0600F7F0
    mov r10, r4
.L_0600F7D2:
    mov r4, r1
    mov.l .L_copy_struct_in_0600F844, r3
    mov r13, r2
    mov.l @r14, r5
    shll2 r1
    add #0x5C, r5
    shll2 r1
    add r5, r1
    shll2 r2
    shll2 r2
    add r5, r2
    jsr @r3
    mov #0x10, r0
    add #0x1, r13
    add #0x1, r4
.L_0600F7F0:
    mov.l @r14, r2
    mov #0x54, r0
    mov.l @(r0, r2), r3
    cmp/ge r3, r13
    bf .L_0600F7D2
    mov #0x54, r0
    mov.l @r14, r1
    mov.l r4, @(r0, r1)
.L_0600F800:
    bsr cdr_flag_set
    mov #0x40, r4
    tst r0, r0
    bt .L_0600F818
    mov.l @r14, r3
    mov #0x54, r0
    mov.l @(r0, r3), r0
    tst r0, r0
    bf .L_0600F818
    mov #0x58, r0
    mov.l @r14, r2
    mov.l r10, @(r0, r2)
.L_0600F818:
    mov.l @r14, r0
    mov #0x54, r1
    lds.l @r15+, pr
    mov.l @(r0, r1), r0
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
    .balign 4
.L_cdr_memory_0600F830:
    .4byte cdr_memory
.L_pool_0600F834:
    .4byte 0x00030000
.L_cd_set_filter_mode_0600F838:
    .4byte cd_set_filter_mode
.L_cd_set_filter_subheader_0600F83C:
    .4byte cd_set_filter_subheader
.L_cd_set_filter_range_0600F840:
    .4byte cd_set_filter_range
.L_copy_struct_in_0600F844:
    .4byte copy_struct_in
