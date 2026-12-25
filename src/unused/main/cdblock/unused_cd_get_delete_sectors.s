/* unused_cd_get_delete_sectors: CCE's 060108D6-06010903
 * CD block command 63: both. */
    .global unused_cd_get_delete_sectors
unused_cd_get_delete_sectors:
    mov #0x0, r7
    mov.l r14, @-r15
    mov #0x63, r3
    sts.l pr, @-r15
    mov r5, r0
    add #-0x8, r15
    mov r15, r14
    mov.l r7, @r14
    mov.l r7, @(4, r14)
    mov.b r3, @r14
    mov.w r0, @(2, r14)
    mov.l .L_cd_command_status_060109D4, r3
    mov r4, r0
    mov.b r0, @(4, r14)
    mov r6, r0
    mov.w .L_wpool_060109D0, r4
    mov.w r0, @(6, r14)
    jsr @r3
    mov r14, r5
    add #0x8, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
