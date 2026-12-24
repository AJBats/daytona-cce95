/* cd_play: CCE's 06009F10-06009F53
 * CD block command 10: plays from place r4 to r4 + 8, with the mode at r4 + 10. */
    .global cd_play
cd_play:
    mov.l r14, @-r15
    mov #0x10, r3
    mov.l r13, @-r15
    mov r4, r13
    mov.l r12, @-r15
    mov #0x0, r12
    sts.l pr, @-r15
    add #-0x8, r15
    mov r15, r14
    mov r14, r5
    mov.l r12, @r14
    add #0x1, r5
    mov.l r12, @(4, r14)
    mov.b r3, @r14
    bsr cd_place_to_bytes
    mov r13, r4
    mov #0x10, r0
    mov r14, r5
    mov.b @(r0, r13), r0
    mov r13, r4
    mov.b r0, @(4, r14)
    add #0x5, r5
    bsr cd_place_to_bytes
    add #0x8, r4
    mov.l .L_cd_command_status_0600A008, r2
    mov r14, r5
    jsr @r2
    mov r12, r4
    add #0x8, r15
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
