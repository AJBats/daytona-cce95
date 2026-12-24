/* cdr_do_move: CCE's 0600FBA0-0600FCC3
 * The step for unused_cdr_ask_move. */
    .global cdr_do_move
cdr_do_move:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    sts.l pr, @-r15
    mov.l .L_cdr_memory_0600FC7C, r14
    mov.l @r14, r12
    mov.w .L_wpool_0600FC74, r0
    mov.l @(r0, r12), r0
    cmp/eq #0x1, r0
    bf/s .L_0600FBF2
    mov r4, r13
    mov.w .L_wpool_0600FC76, r5
    mov.w .L_wpool_0600FC78, r0
    add r12, r5
    mov.l .L_cd_get_filter_mode_0600FC80, r3
    jsr @r3
    mov.l @(r0, r12), r4
    mov.l @r13, r2
    add #0x1, r2
    bsr cdr_keep_status
    mov.l r2, @r13
    mov #0x0, r5
    mov.l @r14, r4
    mov.w .L_wpool_0600FC78, r0
    mov.l .L_cd_set_filter_mode_0600FC84, r3
    jsr @r3
    mov.l @(r0, r4), r4
    mov r0, r4
    tst r4, r4
    bt .L_0600FBE0
    bra .L_0600FCBA
    mov #0x1, r0
.L_0600FBE0:
    bsr cdr_keep_status
    nop
    mov.l @r13, r2
    add #0x1, r2
    mov.l r2, @r13
    mov #0x2, r2
    mov.w .L_wpool_0600FC74, r0
    mov.l @r14, r3
    mov.l r2, @(r0, r3)
.L_0600FBF2:
    mov.l @r14, r0
    mov.w .L_wpool_0600FC74, r1
    mov.l @(r0, r1), r0
    cmp/eq #0x2, r0
    bf .L_0600FC34
    mov.l @r14, r7
    mov.w .L_wpool_0600FC78, r0
    mov.l @r14, r6
    mov.l @(r0, r7), r7
    mov.l @r14, r5
    add #0xC, r0
    mov.l @r14, r4
    mov.l @(r0, r6), r6
    mov.l .L_cd_move_sectors_0600FC88, r3
    add #-0x4, r0
    mov.l @(r0, r5), r5
    add #-0x4, r0
    jsr @r3
    mov.l @(r0, r4), r4
    mov r0, r4
    tst r4, r4
    bt .L_0600FC22
    bra .L_0600FCBA
    mov #0x1, r0
.L_0600FC22:
    bsr cdr_keep_status
    nop
    mov.l @r13, r2
    mov.w .L_wpool_0600FC74, r0
    add #0x1, r2
    mov.l r2, @r13
    mov #0x3, r2
    mov.l @r14, r3
    mov.l r2, @(r0, r3)
.L_0600FC34:
    mov.l @r14, r0
    mov.w .L_wpool_0600FC74, r1
    mov.l @(r0, r1), r0
    cmp/eq #0x3, r0
    bf .L_0600FC50
    mov.w .L_wpool_0600FC7A, r4
    bsr cdr_flag_set
    nop
    tst r0, r0
    bt .L_0600FC50
    mov.l @r14, r3
    mov #0x4, r2
    mov.w .L_wpool_0600FC74, r0
    mov.l r2, @(r0, r3)
.L_0600FC50:
    mov.l @r14, r0
    mov.w .L_wpool_0600FC74, r1
    mov.l @(r0, r1), r0
    cmp/eq #0x4, r0
    bf .L_0600FC9A
    mov.l @r14, r5
    mov.w .L_wpool_0600FC76, r0
    mov.l @(r0, r5), r5
    mov.l @r14, r4
    add #-0x10, r0
    mov.l .L_cd_set_filter_mode_0600FC84, r3
    jsr @r3
    mov.l @(r0, r4), r4
    mov r0, r4
    tst r4, r4
    bt .L_0600FC8C
    bra .L_0600FCBA
    mov #0x1, r0
.L_wpool_0600FC74:
    .2byte 0x0348
.L_wpool_0600FC76:
    .2byte 0x035C
.L_wpool_0600FC78:
    .2byte 0x034C
.L_wpool_0600FC7A:
    .2byte 0x0100
    .balign 4
.L_cdr_memory_0600FC7C:
    .4byte cdr_memory
.L_cd_get_filter_mode_0600FC80:
    .4byte cd_get_filter_mode
.L_cd_set_filter_mode_0600FC84:
    .4byte cd_set_filter_mode
.L_cd_move_sectors_0600FC88:
    .4byte cd_move_sectors
.L_0600FC8C:
    mov.l @r13, r3
    add #0x1, r3
    mov.l r3, @r13
    mov #0x5, r3
    mov.w .L_wpool_0600FD62, r0
    mov.l @r14, r2
    mov.l r3, @(r0, r2)
.L_0600FC9A:
    mov.l @r14, r0
    mov.w .L_wpool_0600FD62, r1
    mov.l @(r0, r1), r0
    cmp/eq #0x5, r0
    bf .L_0600FCB4
    bsr cdr_flag_set
    mov #0x40, r4
    cmp/eq #0x1, r0
    bf .L_0600FCB4
    mov.l @r14, r2
    mov #0x0, r3
    mov.w .L_wpool_0600FD62, r0
    mov.l r3, @(r0, r2)
.L_0600FCB4:
    mov.l @r14, r0
    mov.w .L_wpool_0600FD62, r1
    mov.l @(r0, r1), r0
.L_0600FCBA:
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
