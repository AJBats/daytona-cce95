/* cd_set_filter_mode: CCE's 06010526-0601054F
 * CD block command 44: what a filter looks at. */
    .global cd_set_filter_mode
cd_set_filter_mode:
    mov #0x0, r6
    mov.l r14, @-r15
    mov #0x44, r3
    sts.l pr, @-r15
    mov r5, r0
    add #-0x8, r15
    mov r15, r14
    mov.l r6, @r14
    mov r14, r5
    mov.l r6, @(4, r14)
    mov.b r3, @r14
    mov.b r0, @(1, r14)
    mov r4, r0
    mov.l .L_cd_command_status_06010640, r3
    mov.b r0, @(4, r14)
    jsr @r3
    mov #0x40, r4
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
