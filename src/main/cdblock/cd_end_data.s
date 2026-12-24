/* cd_end_data: CCE's 06009EBA-06009F0F
 * CD block command 06: ends giving data. How many words were given goes to r4. */
    .global cd_end_data
cd_end_data:
    mov #0x6, r3
    mov.l .L_cd_command_answer_06009F08, r2
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov #0x0, r13
    sts.l pr, @-r15
    add #-0x18, r15
    mov.l r4, @r15
    mov r15, r5
    add #0x10, r5
    mov r15, r14
    mov.l r13, @r5
    add #0x8, r14
    mov.l r13, @(4, r5)
    mov r14, r6
    mov.b r3, @r5
    jsr @r2
    mov r13, r4
    mov.l r0, @(4, r15)
    mov.l @r15, r3
    mov.l .L_pool_06009F0C, r2
    mov.l @r14, r1
    and r2, r1
    mov.l r1, @r3
    mov.l .L_cd_write_flags_06009F04, r3
    jsr @r3
    mov #-0x3, r4
    mov.l @(4, r15), r0
    add #0x18, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_06009EFC:
    .2byte 0x0082
    .2byte 0xFFFF
    .balign 4
.L_cd_wait_any_flag_06009F00:
    .4byte cd_wait_any_flag
.L_cd_write_flags_06009F04:
    .4byte cd_write_flags
.L_cd_command_answer_06009F08:
    .4byte cd_command_answer
.L_pool_06009F0C:
    .4byte 0x00FFFFFF
