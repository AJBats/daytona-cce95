/* cd_get_filter_mode: CCE's 06010550-06010593
 * CD block command 45. */
    .global cd_get_filter_mode
cd_get_filter_mode:
    mov.l r14, @-r15
    mov #0x45, r3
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
    mov.b r0, @(4, r14)
    mov.l .L_cd_command_answer_06010644, r3
    jsr @r3
    mov r13, r4
    mov.l @r15, r2
    mov r0, r4
    mov.b @(1, r12), r0
    extu.b r0, r0
    mov.l r0, @r2
    mov r4, r0
    add #0x14, r15
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
