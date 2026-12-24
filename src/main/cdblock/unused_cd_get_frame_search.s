/* unused_cd_get_frame_search: CCE's 060107F6-0601084F
 * CD block command 56: what that found. */
    .global unused_cd_get_frame_search
unused_cd_get_frame_search:
    mov #0x56, r3
    mov.l r14, @-r15
    sts.l pr, @-r15
    add #-0x1C, r15
    mov r15, r14
    mov.l r4, @r15
    add #0xC, r14
    mov.l r5, @(8, r15)
    mov r15, r4
    mov.l r6, @(4, r15)
    mov #0x0, r5
    add #0x14, r4
    mov.l r5, @r4
    mov.l r5, @(4, r4)
    mov.b r3, @r4
    bsr cd_command_if_ready
    mov r14, r5
    mov.l @(8, r15), r3
    mov r0, r4
    mov.l .L_pool_06010848, r2
    mov.w @(2, r14), r0
    extu.w r0, r0
    mov.l r0, @r3
    mov.l @r15, r3
    mov.b @(4, r14), r0
    extu.b r0, r0
    mov.l r0, @r3
    mov.l @(4, r15), r3
    mov r4, r0
    mov.l @(4, r14), r1
    and r2, r1
    mov.l r1, @r3
    add #0x1C, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
    .2byte 0xFFFF
    .balign 4
.L_cd_command_answer_06010840:
    .4byte cd_command_answer
.L_cd_command_status_06010844:
    .4byte cd_command_status
.L_pool_06010848:
    .4byte 0x00FFFFFF
.L_cd_get_flags_0601084C:
    .4byte cd_get_flags
