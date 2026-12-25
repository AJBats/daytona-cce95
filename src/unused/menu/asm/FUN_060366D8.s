/* FUN_060366D8: CCE's 060366D8-060366FF
 * Nothing in the program leads here. */
    .global FUN_060366D8
FUN_060366D8:
    sts.l pr, @-r15
    add #-0x18, r15
    mov.l .L_pool_060367A0, r5
    mov r15, r6
    mov.l .L_backup_status_060367A4, r3
    jsr @r3
    mov #0x1, r4
    mov.l .L_pool_060367A0, r2
    mov.l @(12, r15), r3
    cmp/hs r2, r3
    bt .L_060366F6
    add #0x18, r15
    lds.l @r15+, pr
    rts
    mov #0x0, r0
.L_060366F6:
    mov #0x1, r0
    add #0x18, r15
    lds.l @r15+, pr
    rts
    nop
