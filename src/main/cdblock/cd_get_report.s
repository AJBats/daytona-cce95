/* cd_get_report: CCE's 06009C18-06009C5B
 * The status the CD block reports by itself every 1/60 s or so. r0 is not 0 if there is none yet. */
    .global cd_get_report
cd_get_report:
    mov.l r14, @-r15
    mov.l r13, @-r15
    sts.l pr, @-r15
    add #-0xC, r15
    mov.l r4, @r15
    mov r15, r13
    add #0x4, r13
    bsr cd_read_report
    mov r13, r4
    mov r0, r14
    tst r14, r14
    bt .L_06009C34
    bra .L_06009C52
    mov r14, r0
.L_06009C34:
    mov.l @r15, r5
    mov.l .L_cd_unpack_status_06009D30, r3
    jsr @r3
    mov r13, r4
    mov.l @r15, r4
    mov.b @r4, r4
    mov.w .L_wpool_06009D26, r3
    extu.b r4, r4
    cmp/eq r3, r4
    bt .L_06009C4E
    mov #0x20, r1
    tst r4, r1
    bf .L_06009C50
.L_06009C4E:
    mov #-0x8, r14
.L_06009C50:
    mov r14, r0
.L_06009C52:
    add #0xC, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
