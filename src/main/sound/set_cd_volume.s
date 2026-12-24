/* set_cd_volume: CCE's 06007C90-06007CB3
 * Sets the CD music's volume to r4, 0 to 7. */
    .global set_cd_volume
set_cd_volume:
    sts.l pr, @-r15
    extu.b r4, r5
    mov.w .L_wpool_06007D5A, r3
    add #-0x10, r15
    mov.b r3, @r15
    mov r15, r4
    mov.l .L_cd_volumes_06007D60, r3
    add r3, r5
    mov.b @r5, r0
    mov.b r0, @(2, r15)
    mov.b @r5, r0
    mov.b r0, @(3, r15)
    bsr send_sound_command
    nop
    add #0x10, r15
    lds.l @r15+, pr
    rts
    nop
