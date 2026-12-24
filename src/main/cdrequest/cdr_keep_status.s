/* cdr_keep_status: CCE's 060100B8-060100D9
 * Keeps the status byte of the last answer. */
    .global cdr_keep_status
cdr_keep_status:
    sts.l pr, @-r15
    add #-0xC, r15
    mov.l .L_cd_last_status_060100FC, r3
    mov r15, r4
    jsr @r3
    nop
    mov.l .L_cdr_memory_060100F8, r3
    mov r15, r1
    mov.l @r3, r2
    mov.b @r1, r0
    mov #0x40, r1
    add r2, r1
    mov.b r0, @r1
    add #0xC, r15
    lds.l @r15+, pr
    rts
    nop
