/* unused_cd_get_filter_range: CCE's 06010442-06010491
 * CD block command 41. */
    .global unused_cd_get_filter_range
unused_cd_get_filter_range:
    mov #0x41, r3
    mov.l r14, @-r15
    mov r4, r0
    mov.l r13, @-r15
    mov.l r12, @-r15
    sts.l pr, @-r15
    mov #0x0, r12
    add #-0x18, r15
    mov r15, r14
    mov.l r5, @r15
    mov r15, r13
    mov.l r6, @(4, r15)
    add #0x10, r14
    mov.l r12, @r14
    add #0x8, r13
    mov.l r12, @(4, r14)
    mov r14, r5
    mov.b r3, @r14
    mov r13, r6
    mov.b r0, @(4, r14)
    mov.l .L_cd_command_answer_06010644, r3
    jsr @r3
    mov r12, r4
    mov.l .L_pool_06010648, r4
    mov r0, r5
    mov.l @r15, r2
    mov r5, r0
    mov.l @r13, r3
    and r4, r3
    mov.l r3, @r2
    mov.l @(4, r15), r2
    mov.l @(4, r13), r3
    and r3, r4
    mov.l r4, @r2
    add #0x18, r15
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
