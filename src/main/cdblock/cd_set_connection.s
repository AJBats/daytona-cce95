/* cd_set_connection: CCE's 06010374-06010399
 * CD block command 30: which filter the disc's sectors go to. */
    .global cd_set_connection
cd_set_connection:
    mov.l r14, @-r15
    mov #0x0, r5
    sts.l pr, @-r15
    mov #0x30, r3
    add #-0x8, r15
    mov r15, r14
    mov.l r5, @r14
    mov r4, r0
    mov.l r5, @(4, r14)
    mov r14, r5
    mov.b r3, @r14
    mov.b r0, @(4, r14)
    mov.l .L_cd_command_status_06010410, r3
    jsr @r3
    mov #0x40, r4
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
