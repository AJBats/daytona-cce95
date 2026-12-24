/* cd_set_filter_subheader: CCE's 06010492-060104CF
 * CD block command 42: the subheader a filter lets through. */
    .global cd_set_filter_subheader
cd_set_filter_subheader:
    mov #0x0, r6
    mov.l r14, @-r15
    mov #0x42, r3
    sts.l pr, @-r15
    add #-0x8, r15
    mov r15, r14
    mov.l r6, @r14
    mov.l r6, @(4, r14)
    mov.b r3, @r14
    mov.b @(1, r5), r0
    mov.b r0, @(1, r14)
    mov.b @(2, r5), r0
    mov.b r0, @(2, r14)
    mov.b @(4, r5), r0
    mov.b r0, @(3, r14)
    mov.l .L_cd_command_status_06010640, r3
    mov r4, r0
    mov.b r0, @(4, r14)
    mov.b @r5, r0
    mov.b r0, @(5, r14)
    mov.b @(3, r5), r0
    mov.b r0, @(6, r14)
    mov.b @(5, r5), r0
    mov.b r0, @(7, r14)
    mov r14, r5
    jsr @r3
    mov #0x40, r4
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
