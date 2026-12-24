/* cd_get_sector_info: CCE's 06010770-060107C9
 * CD block command 54: a sector's address and subheader. */
    .global cd_get_sector_info
cd_get_sector_info:
    mov.l r14, @-r15
    mov #0x54, r3
    mov.l r13, @-r15
    mov r5, r0
    mov.l r12, @-r15
    mov r6, r12
    mov.l r11, @-r15
    mov #0x0, r11
    sts.l pr, @-r15
    add #-0x10, r15
    mov r15, r14
    add #0x8, r14
    mov.l r11, @r14
    mov r15, r13
    mov.l r11, @(4, r14)
    mov r14, r5
    mov.b r3, @r14
    mov r13, r6
    mov.w r0, @(2, r14)
    mov r4, r0
    mov.l .L_cd_command_answer_06010840, r3
    mov.b r0, @(4, r14)
    jsr @r3
    mov r11, r4
    mov.l .L_pool_06010848, r3
    mov r0, r4
    mov.l @r13, r2
    and r3, r2
    mov.l r2, @r12
    mov.b @(4, r13), r0
    mov.b r0, @(4, r12)
    mov.b @(5, r13), r0
    mov.b r0, @(5, r12)
    mov.b @(6, r13), r0
    mov.b r0, @(6, r12)
    mov.b @(7, r13), r0
    mov.b r0, @(7, r12)
    mov r4, r0
    add #0x10, r15
    lds.l @r15+, pr
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
