/* cdr_do_delete: CCE's 0600FA8C-0600FB9F
 * The step for cdr_ask_delete. */
    .global cdr_do_delete
cdr_do_delete:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    sts.l pr, @-r15
    add #-0x4, r15
    mov.l .L_cdr_memory_0600FB90, r14
    mov.l r4, @r15
    mov.l @r14, r13
    mov #0x1, r4
    mov.w .L_wpool_0600FB84, r0
    mov r4, r12
    mov.l @(r0, r13), r3
    cmp/eq r4, r3
    bf/s .L_0600FAFA
    mov #0x0, r11
    mov.w .L_wpool_0600FB86, r0
    mov.l @(r0, r13), r1
    tst r1, r1
    bf .L_0600FAE8
    mov.w .L_wpool_0600FB88, r0
    mov.l @(r0, r13), r0
    cmp/eq #-0x1, r0
    bf .L_0600FAE8
    mov.w .L_wpool_0600FB8A, r0
    mov.l @(r0, r13), r5
    mov.l .L_cd_reset_selector_0600FB94, r3
    jsr @r3
    mov #0x0, r4
    mov r0, r4
    tst r4, r4
    bt .L_0600FAD0
    bra .L_0600FB76
    mov #0x1, r0
.L_0600FAD0:
    bsr cdr_keep_status
    nop
    mov.l @r15, r2
    mov.l @r2, r3
    mov.w .L_wpool_0600FB84, r0
    add #0x1, r3
    mov.l r3, @r2
    mov #0x4, r3
    mov.l @r14, r2
    mov.l r3, @(r0, r2)
    bra .L_0600FAFA
    nop
.L_0600FAE8:
    mov.w .L_wpool_0600FB88, r0
    mov.l @(r0, r13), r4
    tst r4, r4
    bf .L_0600FAF4
    bra .L_0600FAFA
    mov r11, r12
.L_0600FAF4:
    mov.w .L_wpool_0600FB84, r0
    mov #0x2, r2
    mov.l r2, @(r0, r13)
.L_0600FAFA:
    mov.l @r14, r0
    mov.w .L_wpool_0600FB84, r1
    mov.l @(r0, r1), r0
    cmp/eq #0x2, r0
    bf .L_0600FB34
    mov.l @r14, r6
    mov.w .L_wpool_0600FB88, r0
    mov.l @r14, r5
    mov.l @(r0, r6), r6
    mov.l @r14, r4
    add #-0x4, r0
    mov.l .L_cd_delete_sectors_0600FB98, r3
    mov.l @(r0, r5), r5
    add #-0x4, r0
    jsr @r3
    mov.l @(r0, r4), r4
    mov r0, r4
    mov.l @r15, r2
    tst r4, r4
    mov.l @r2, r3
    add #0x1, r3
    bf/s .L_0600FB34
    mov.l r3, @r2
    mov.l @r14, r2
    mov #0x3, r3
    mov.w .L_wpool_0600FB84, r0
    mov.l r3, @(r0, r2)
    bsr cdr_keep_status
    nop
.L_0600FB34:
    mov.l @r14, r0
    mov.w .L_wpool_0600FB84, r1
    mov.l @(r0, r1), r0
    cmp/eq #0x3, r0
    bf .L_0600FB4A
    mov.w .L_wpool_0600FB8C, r4
    bsr cdr_flag_set
    nop
    tst r0, r0
    bt .L_0600FB4A
    mov r11, r12
.L_0600FB4A:
    mov.l @r14, r0
    mov.w .L_wpool_0600FB84, r1
    mov.l @(r0, r1), r0
    cmp/eq #0x4, r0
    bf .L_0600FB5E
    bsr cdr_flag_set
    mov #0x40, r4
    tst r0, r0
    bt .L_0600FB5E
    mov r11, r12
.L_0600FB5E:
    mov r12, r0
    cmp/eq #0x1, r0
    bf .L_0600FB68
    bra .L_0600FB76
    mov #0x1, r0
.L_0600FB68:
    mov.l .L_cd_clear_flags_0600FB9C, r2
    jsr @r2
    mov #-0x9, r4
    mov.l @r14, r3
    mov.w .L_wpool_0600FB84, r0
    mov.l r11, @(r0, r3)
    mov r11, r0
.L_0600FB76:
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_0600FB84:
    .2byte 0x0338
.L_wpool_0600FB86:
    .2byte 0x0340
.L_wpool_0600FB88:
    .2byte 0x0344
.L_wpool_0600FB8A:
    .2byte 0x033C
.L_wpool_0600FB8C:
    .2byte 0x0080
    .2byte 0xFFFF
    .balign 4
.L_cdr_memory_0600FB90:
    .4byte cdr_memory
.L_cd_reset_selector_0600FB94:
    .4byte cd_reset_selector
.L_cd_delete_sectors_0600FB98:
    .4byte cd_delete_sectors
.L_cd_clear_flags_0600FB9C:
    .4byte cd_clear_flags
