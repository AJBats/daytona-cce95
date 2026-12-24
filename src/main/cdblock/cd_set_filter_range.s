/* cd_set_filter_range: CCE's 06010418-06010441
 * CD block command 40: the sectors a filter lets through. */
    .global cd_set_filter_range
cd_set_filter_range:
    mov.l r14, @-r15
    mov #0x0, r7
    sts.l pr, @-r15
    mov #0x40, r3
    add #-0x8, r15
    mov r15, r14
    mov.l r7, @r14
    mov r4, r0
    mov.l r7, @(4, r14)
    mov r3, r4
    mov.l r5, @r14
    mov.b r3, @r14
    mov.l r6, @(4, r14)
    mov.b r0, @(4, r14)
    mov.l .L_cd_command_status_06010640, r3
    jsr @r3
    mov r14, r5
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
