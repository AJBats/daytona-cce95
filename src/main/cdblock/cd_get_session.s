/* cd_get_session: CCE's 06009D84-06009DC5
 * CD block command 03: information on session r4. */
    .global cd_get_session
cd_get_session:
    mov.l r14, @-r15
    mov #0x3, r3
    mov.l r13, @-r15
    mov r4, r0
    mov.l r12, @-r15
    mov #0x0, r13
    sts.l pr, @-r15
    add #-0x14, r15
    mov.l r5, @r15
    mov r15, r14
    add #0xC, r14
    mov r15, r12
    mov.l r13, @r14
    mov r14, r5
    mov.l r13, @(4, r14)
    add #0x4, r12
    mov.b r3, @r14
    mov r12, r6
    mov.b r0, @(1, r14)
    mov.l .L_cd_command_answer_06009E54, r3
    jsr @r3
    mov r13, r4
    mov.l @r15, r2
    mov r0, r4
    mov.l @(4, r12), r3
    mov r4, r0
    mov.l r3, @r2
    add #0x14, r15
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
