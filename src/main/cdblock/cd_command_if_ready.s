/* cd_command_if_ready: CCE's 06010740-0601076F
 * cd_command_answer, once the buffer's work is done (HIRQ ESEL); -1 before. */
    .global cd_command_if_ready
cd_command_if_ready:
    sts.l pr, @-r15
    add #-0x8, r15
    mov.l .L_cd_get_flags_0601084C, r3
    mov.l r4, @(4, r15)
    mov.l r5, @r15
    jsr @r3
    nop
    mov r0, r4
    mov #0x40, r2
    tst r2, r4
    bf .L_0601075E
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov #-0x1, r0
.L_0601075E:
    mov.l @r15, r6
    mov.l @(4, r15), r5
    mov.l .L_cd_command_answer_06010840, r3
    jsr @r3
    mov #0x0, r4
    add #0x8, r15
    lds.l @r15+, pr
    rts
    nop
