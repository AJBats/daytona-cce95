/* cd_seek: CCE's 06009FAE-06009FD9
 * CD block command 11: goes to a place, or stops the music there. */
    .global cd_seek
cd_seek:
    mov #0x11, r3
    mov.l r14, @-r15
    mov.l r13, @-r15
    sts.l pr, @-r15
    mov #0x0, r13
    add #-0x8, r15
    mov r15, r14
    mov.l r13, @r14
    mov r14, r5
    mov.l r13, @(4, r14)
    mov.b r3, @r14
    bsr cd_place_to_bytes
    add #0x1, r5
    mov.l .L_cd_command_status_0600A008, r3
    mov r14, r5
    jsr @r3
    mov r13, r4
    add #0x8, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
