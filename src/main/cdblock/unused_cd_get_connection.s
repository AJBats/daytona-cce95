/* unused_cd_get_connection: CCE's 0601039A-060103D3
 * CD block command 31. */
    .global unused_cd_get_connection
unused_cd_get_connection:
    mov #0x31, r3
    mov.l .L_cd_command_answer_06010414, r2
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov #0x0, r13
    sts.l pr, @-r15
    add #-0x14, r15
    mov.l r4, @r15
    mov r15, r5
    add #0xC, r5
    mov r15, r14
    mov.l r13, @r5
    add #0x4, r14
    mov.l r13, @(4, r5)
    mov r14, r6
    mov.b r3, @r5
    jsr @r2
    mov r13, r4
    mov r0, r4
    mov.l @r15, r3
    mov.b @(4, r14), r0
    extu.b r0, r0
    mov.l r0, @r3
    mov r4, r0
    add #0x14, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
