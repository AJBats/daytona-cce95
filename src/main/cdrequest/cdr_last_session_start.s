/* cdr_last_session_start: CCE's 0600ED32-0600ED57
 * r0 = the sector where the disc's last session starts. */
    .global cdr_last_session_start
cdr_last_session_start:
    sts.l pr, @-r15
    mov.l .L_cd_get_session_0600EE04, r3
    add #-0x4, r15
    mov r15, r5
    jsr @r3
    mov #0x0, r4
    mov r15, r5
    mov.l .L_cd_get_session_0600EE04, r3
    mov r15, r4
    mov.b @r4, r4
    jsr @r3
    extu.b r4, r4
    mov r15, r0
    mov.l .L_pool_0600EE08, r3
    mov.l @r0, r0
    add #0x4, r15
    lds.l @r15+, pr
    rts
    and r3, r0
