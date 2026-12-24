/* reset_cd_volume: CCE's 06007A3E-06007A73
 * Sends the driver the CD's volume and direction as they are at the start (commands 80h and 81h).
 * The volume is set_cd_volume's 6. */
    .global reset_cd_volume
reset_cd_volume:
    sts.l pr, @-r15
    mov.w .L_wpool_06007AD0, r3
    add #-0x10, r15
    mov.w .L_wpool_06007AD2, r4
    mov.b r3, @r15
    mov r4, r0
    mov.b r0, @(2, r15)
    mov r4, r0
    mov r15, r4
    mov.b r0, @(3, r15)
    bsr send_sound_command
    nop
    mov #0x1F, r0
    mov.w .L_wpool_06007AD4, r2
    mov r15, r4
    mov.b r2, @r15
    mov.b r0, @(2, r15)
    mov #0xF, r0
    mov.b r0, @(3, r15)
    bsr send_sound_command
    nop
    bsr run_sound_commands
    nop
    add #0x10, r15
    lds.l @r15+, pr
    rts
    nop
