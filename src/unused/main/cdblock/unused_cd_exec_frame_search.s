/* unused_cd_exec_frame_search: CCE's 060107CA-060107F5
 * CD block command 55: looks for a sector by its address. */
    .global unused_cd_exec_frame_search
unused_cd_exec_frame_search:
    mov #0x0, r7
    mov.l r14, @-r15
    mov #0x55, r3
    sts.l pr, @-r15
    mov r5, r0
    add #-0x8, r15
    mov r15, r14
    mov.l r7, @r14
    mov r14, r5
    mov.l r7, @(4, r14)
    mov.b r3, @r14
    mov.w r0, @(2, r14)
    mov r4, r0
    mov.l .L_cd_command_status_06010844, r3
    mov.l r6, @(4, r14)
    mov.b r0, @(4, r14)
    jsr @r3
    mov #0x40, r4
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
