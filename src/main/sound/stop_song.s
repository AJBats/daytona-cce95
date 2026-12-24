/* stop_song: CCE's 06007926-0600793F
 * Driver command 2, stop a sequence: r4 the control. */
    .global stop_song
stop_song:
    mov #0x2, r3
    sts.l pr, @-r15
    mov r4, r0
    add #-0x10, r15
    mov r15, r4
    mov.b r3, @r15
    mov.b r0, @(2, r15)
    bsr send_sound_command
    nop
    add #0x10, r15
    lds.l @r15+, pr
    rts
    nop
