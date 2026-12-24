/* cdr_wait_paused: CCE's 0601014E-060101B3
 * Waits until the drive has paused, with a limit. */
    .global cdr_wait_paused
cdr_wait_paused:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov #0xF, r14
    mov.l r12, @-r15
    mov #0x0, r13
    sts.l pr, @-r15
    add #-0xC, r15
    mov.l .L_pool_060101A8, r12
.L_0601015E:
    mov r15, r4
    mov.l .L_cdr_get_status_060101AC, r3
    jsr @r3
    nop
    mov r15, r0
    mov.b @r0, r0
    extu.b r0, r0
    and r14, r0
    cmp/eq #0x1, r0
    bt .L_0601018C
    mov r15, r0
    mov.b @r0, r0
    extu.b r0, r0
    and r14, r0
    cmp/eq #0x2, r0
    bt .L_0601018C
    mov.l .L_cd_error_060101B0, r3
    mov.l @r3, r0
    tst r0, r0
    bf .L_0601018C
    add #0x1, r13
    cmp/ge r12, r13
    bf .L_0601015E
.L_0601018C:
    add #0xC, r15
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_06010198:
    .2byte 0x0400
.L_wpool_0601019A:
    .2byte 0xFBFF
.L_wpool_0601019C:
    .2byte 0x5F34
    .2byte 0xFFFF
    .balign 4
.L_cd_get_flags_060101A0:
    .4byte cd_get_flags
.L_cd_clear_flags_060101A4:
    .4byte cd_clear_flags
.L_pool_060101A8:
    .4byte 0x00069CB5
.L_cdr_get_status_060101AC:
    .4byte cdr_get_status
.L_cd_error_060101B0:
    .4byte cd_error
