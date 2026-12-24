/* cd_command_status: CCE's 0600C9C4-0600C9D5
 * cd_command for a command whose answer is a status; it is kept. */
    .global cd_command_status
cd_command_status:
    sts.l pr, @-r15
    add #-0x8, r15
    mov r15, r6
    bsr cd_command_keep
    mov #0x1, r7
    add #0x8, r15
    lds.l @r15+, pr
    rts
    nop
