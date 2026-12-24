/* cd_last_status: CCE's 06009C12-06009C17
 * The status the last command's answer had. */
    .global cd_last_status
cd_last_status:
    mov.l .L_cd_copy_status_06009D34, r3
    jmp @r3
    nop
