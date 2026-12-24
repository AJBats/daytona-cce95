/* cdr_play: CCE's 0600EF06-0600EF71
 * Starts the drive reading, for who has it. */
    .global cdr_play
cdr_play:
    sts.l pr, @-r15
    mov.l .L_cdr_memory_0600EF4C, r2
    add #-0x10, r15
    mov.l r4, @r15
    mov.l @r2, r3
    mov.l @(56, r3), r1
    cmp/eq r5, r1
    bt .L_0600EF1E
    add #0x10, r15
    lds.l @r15+, pr
    rts
    mov #-0x9, r0
.L_0600EF1E:
    mov r15, r4
    add #0x4, r4
    bsr cdr_get_status
    nop
    mov.l .L_cd_error_0600EF50, r3
    mov.l @r3, r4
    tst r4, r4
    bt .L_0600EF54
    add #0x10, r15
    lds.l @r15+, pr
    rts
    mov r4, r0
.L_wpool_0600EF36:
    .2byte 0x00FF
.L_wpool_0600EF38:
    .2byte 0x0304
    .2byte 0xFFFF
    .balign 4
.L_copy_struct_bytes_0600EF3C:
    .4byte copy_struct_bytes
.L_cd_get_filter_mode_0600EF40:
    .4byte cd_get_filter_mode
.L_unused_cd_get_filter_subheader_0600EF44:
    .4byte unused_cd_get_filter_subheader
.L_cdr_keep_status_0600EF48:
    .4byte cdr_keep_status
.L_cdr_memory_0600EF4C:
    .4byte cdr_memory
.L_cd_error_0600EF50:
    .4byte cd_error
.L_0600EF54:
    mov.l .L_cd_clear_flags_0600F088, r3
    jsr @r3
    mov #-0x15, r4
    mov.l @r15, r4
    mov.l .L_cd_play_0600F08C, r3
    jsr @r3
    nop
    mov #0x1, r2
    mov.l .L_cd_was_played_0600F090, r3
    mov #0x0, r0
    mov.l r2, @r3
    add #0x10, r15
    lds.l @r15+, pr
    rts
    nop
