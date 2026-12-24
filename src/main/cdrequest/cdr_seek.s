/* cdr_seek: CCE's 0600F16E-0600F1D5
 * Sends the drive to a place, for who has it. */
    .global cdr_seek
cdr_seek:
    sts.l pr, @-r15
    mov.l .L_cdr_memory_0600F1A4, r2
    add #-0x10, r15
    mov.l r4, @r15
    mov.l @r2, r3
    mov.l @(56, r3), r1
    cmp/eq r5, r1
    bt .L_0600F186
    add #0x10, r15
    lds.l @r15+, pr
    rts
    mov #-0x9, r0
.L_0600F186:
    mov r15, r4
    add #0x4, r4
    bsr cdr_get_status
    nop
    mov.l .L_cd_error_0600F1B8, r3
    mov.l @r3, r4
    tst r4, r4
    bt .L_0600F1C4
    add #0x10, r15
    lds.l @r15+, pr
    rts
    mov r4, r0
.L_wpool_0600F19E:
    .2byte 0x0338
.L_wpool_0600F1A0:
    .2byte 0x033C
    .2byte 0xFFFF
    .balign 4
.L_cdr_memory_0600F1A4:
    .4byte cdr_memory
.L_cd_was_played_0600F1A8:
    .4byte cd_was_played
.L_cd_get_report_0600F1AC:
    .4byte cd_get_report
.L_cd_get_status_0600F1B0:
    .4byte cd_get_status
.L_cd_get_flags_0600F1B4:
    .4byte cd_get_flags
.L_cd_error_0600F1B8:
    .4byte cd_error
.L_cd_seek_0600F1BC:
    .4byte cd_seek
.L_cdr_wait_subcode_0600F1C0:
    .4byte cdr_wait_subcode
.L_0600F1C4:
    mov.l @r15, r4
    mov.l .L_cd_seek_0600F2CC, r3
    jsr @r3
    nop
    mov #0x0, r0
    add #0x10, r15
    lds.l @r15+, pr
    rts
    nop
