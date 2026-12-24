/* cdr_get_status: CCE's 0600F0E6-0600F16D
 * Reads the drive's status and notes in cd_error a disc changed or missing, or a broken read. */
    .global cdr_get_status
cdr_get_status:
    mov.l r14, @-r15
    mov.l r13, @-r15
    sts.l pr, @-r15
    mov.l .L_cd_was_played_0600F1A8, r5
    add #-0x8, r15
    mov.l @r5, r0
    cmp/eq #0x1, r0
    bf/s .L_0600F100
    mov r4, r14
    mov #-0x8, r4
    mov #0x0, r2
    bra .L_0600F108
    mov.l r2, @r5
.L_0600F100:
    mov.l .L_cd_get_report_0600F1AC, r2
    jsr @r2
    mov r14, r4
    mov r0, r4
.L_0600F108:
    tst r4, r4
    bt .L_0600F112
    mov.l .L_cd_get_status_0600F1B0, r3
    jsr @r3
    mov r14, r4
.L_0600F112:
    mov.l .L_cd_get_flags_0600F1B4, r2
    jsr @r2
    nop
    mov.l .L_cd_error_0600F1B8, r4
    mov #0x20, r3
    mov r0, r13
    tst r13, r3
    bf/s .L_0600F13A
    mov #-0xD, r5
    mov.b @r14, r0
    extu.b r0, r0
    and #0xF, r0
    cmp/eq #0x6, r0
    bt .L_0600F13A
    cmp/eq #0x7, r0
    bt .L_0600F13E
    cmp/eq #0xA, r0
    bt .L_0600F144
    bra .L_0600F162
    nop
.L_0600F13A:
    bra .L_0600F162
    mov.l r5, @r4
.L_0600F13E:
    mov #-0xE, r2
    bra .L_0600F162
    mov.l r2, @r4
.L_0600F144:
    mov #-0x10, r1
    mov r15, r3
    mov.l r1, @r4
    mov #0x0, r2
    mov.l r2, @r3
    mov r15, r4
    mov.l .L_cd_seek_0600F1BC, r3
    jsr @r3
    nop
    mov.l .L_cdr_wait_subcode_0600F1C0, r2
    jsr @r2
    nop
    mov.l .L_cdr_wait_subcode_0600F1C0, r3
    jsr @r3
    nop
.L_0600F162:
    mov r13, r0
    add #0x8, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
