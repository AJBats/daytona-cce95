/* cd_stop_file: CCE's 0600C982-0600C9BF
 * CD block command 75: stops reading a file. */
    .global cd_stop_file
cd_stop_file:
    mov #0x0, r4
    mov.l .L_cd_note_flags_0600C9BC, r2
    mov #0x75, r3
    mov.l r14, @-r15
    sts.l pr, @-r15
    add #-0x8, r15
    mov r15, r14
    mov.l r4, @r14
    mov.l r4, @(4, r14)
    mov.w .L_wpool_0600C9AA, r4
    jsr @r2
    mov.b r3, @r14
    mov.w .L_wpool_0600C9AA, r4
    mov.l .L_cd_command_status_0600C9AC, r3
    jsr @r3
    mov r14, r5
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_wpool_0600C9AA:
    .2byte 0x0200
    .balign 4
.L_cd_command_status_0600C9AC:
    .4byte cd_command_status
.L_cd_command_answer_0600C9B0:
    .4byte cd_command_answer
.L_pool_0600C9B4:
    .4byte 0x00FFFFFF
.L_cd_read_words_0600C9B8:
    .4byte cd_read_words
.L_cd_note_flags_0600C9BC:
    .4byte cd_note_flags
