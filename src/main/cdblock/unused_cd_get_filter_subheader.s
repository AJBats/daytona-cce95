/* unused_cd_get_filter_subheader: CCE's 060104D0-06010525
 * CD block command 43. */
    .global unused_cd_get_filter_subheader
unused_cd_get_filter_subheader:
    mov.l r14, @-r15
    mov #0x43, r3
    mov.l r13, @-r15
    mov r4, r0
    mov.l r12, @-r15
    mov r5, r12
    mov.l r11, @-r15
    mov #0x0, r11
    sts.l pr, @-r15
    add #-0x10, r15
    mov r15, r13
    add #0x8, r13
    mov.l r11, @r13
    mov r15, r14
    mov.l r11, @(4, r13)
    mov r13, r5
    mov.b r3, @r13
    mov r14, r6
    mov.b r0, @(4, r13)
    mov.l .L_cd_command_answer_06010644, r3
    jsr @r3
    mov r11, r4
    mov r0, r4
    mov.b @(1, r14), r0
    mov.b r0, @(1, r12)
    mov.b @(2, r14), r0
    mov.b r0, @(2, r12)
    mov.b @(3, r14), r0
    mov.b r0, @(4, r12)
    mov.b @(5, r14), r0
    mov.b r0, @r12
    mov.b @(6, r14), r0
    mov.b r0, @(3, r12)
    mov.b @(7, r14), r0
    mov.b r0, @(5, r12)
    mov r4, r0
    add #0x10, r15
    lds.l @r15+, pr
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
