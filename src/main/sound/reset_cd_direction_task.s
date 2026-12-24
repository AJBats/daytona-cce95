/* reset_cd_direction_task: CCE's 06007C50-06007C8F
 * The task that sends the CD's direction again two ticks after set_sound_output. */
    .global reset_cd_direction_task
reset_cd_direction_task:
    sts.l pr, @-r15
    add #-0x14, r15
    mov.l r4, @r15
    add #0x10, r4
    mov.b @r4, r3
    add #-0x1, r3
    mov.b r3, @r4
    mov.b @r4, r2
    tst r2, r2
    bf .L_06007C88
    bsr run_sound_commands
    nop
    mov.w .L_wpool_06007D58, r0
    mov r15, r4
    mov.b r0, @(4, r15)
    add #0x4, r4
    mov #0x1F, r0
    mov.b r0, @(6, r15)
    mov #0xF, r0
    mov.b r0, @(7, r15)
    bsr send_sound_command
    nop
    bsr run_sound_commands
    nop
    mov.l @r15, r4
    mov.l .L_task_remove_06007D5C, r3
    jsr @r3
    nop
.L_06007C88:
    add #0x14, r15
    lds.l @r15+, pr
    rts
    nop
