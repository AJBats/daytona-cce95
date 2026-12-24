/* unused_cd_open_tray: CCE's 06009E30-06009E6F
 * CD block command 05: opens the tray. */
    .global unused_cd_open_tray
unused_cd_open_tray:
    mov.l r14, @-r15
    mov #0x5, r3
    mov.l .L_cd_command_status_06009E68, r2
    mov #0x0, r14
    sts.l pr, @-r15
    add #-0x8, r15
    mov r15, r5
    mov.l r14, @r5
    mov.l r14, @(4, r5)
    mov.b r3, @r5
    jsr @r2
    mov r14, r4
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_wpool_06009E50:
    .2byte 0x0081
.L_wpool_06009E52:
    .2byte 0x2904
    .balign 4
.L_cd_command_answer_06009E54:
    .4byte cd_command_answer
.L_pool_06009E58:
    .4byte 0x00FFFFFF
.L_cd_read_words_06009E5C:
    .4byte cd_read_words
.L_wait_loops_06009E60:
    .4byte wait_loops
.L_cd_note_flags_06009E64:
    .4byte cd_note_flags
.L_cd_command_status_06009E68:
    .4byte cd_command_status
.L_cd_reset_flags_06009E6C:
    .4byte cd_reset_flags
