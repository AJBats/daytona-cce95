/* cd_command_answer: CCE's 0600C9C0-0600C9C3
 * cd_command for a command whose answer is not a status. */
    .global cd_command_answer
cd_command_answer:
    bra cd_command_keep
    mov #0x0, r7
