/* sound_command_88: CCE's 06007A08-06007A3D
 * Sends the driver command 88h twice, with the two values the table at 06011A72 has for r4: the level and
 * pan of effect returns 2 and 3 (command_effect_return in src/sound). */
    .global sound_command_88
sound_command_88:
    mov.l r14, @-r15
    mov #0x2, r0
    mov.l .L_effect_return_values_06007ADC, r3
    extu.b r4, r14
    mov.w .L_wpool_06007ACE, r2
    shll r14
    sts.l pr, @-r15
    add r3, r14
    add #-0x10, r15
    mov r15, r4
    mov.b r2, @r15
    mov.b r0, @(2, r15)
    mov.b @r14+, r0
    mov.b r0, @(3, r15)
    bsr send_sound_command
    nop
    mov #0x3, r0
    mov r15, r4
    mov.b r0, @(2, r15)
    mov.b @r14, r0
    mov.b r0, @(3, r15)
    bsr send_sound_command
    nop
    add #0x10, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
