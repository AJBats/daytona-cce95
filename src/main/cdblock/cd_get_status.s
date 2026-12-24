/* cd_get_status: CCE's 06009BD8-06009C11
 * CD block command 00: the drive's status, to r4. */
    .global cd_get_status
cd_get_status:
    mov.l r14, @-r15
    mov #0x1, r7
    mov.l .L_cd_command_keep_06009D2C, r3
    mov #0x0, r14
    mov.l r13, @-r15
    sts.l pr, @-r15
    add #-0x18, r15
    mov r15, r5
    mov.l r4, @r15
    mov r15, r13
    add #0x10, r5
    add #0x8, r13
    mov.l r14, @r5
    mov r13, r6
    mov.l r14, @(4, r5)
    mov.b r14, @r5
    jsr @r3
    mov r14, r4
    mov.l r0, @(4, r15)
    mov.l @r15, r5
    mov.l .L_cd_unpack_status_06009D30, r3
    jsr @r3
    mov r13, r4
    mov.l @(4, r15), r0
    add #0x18, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
