/* FUN_0602997C: CCE's 0602997C-060299A3
 * Nothing in the program leads here. */
    .global FUN_0602997C
FUN_0602997C:
    sts.l pr, @-r15
    add #-0x18, r15
    mov.l .L_pool_06029A44, r5
    mov r15, r6
    mov.l .L_backup_status_06029A48, r3
    jsr @r3
    mov #0x1, r4
    mov.l .L_pool_06029A44, r2
    mov.l @(12, r15), r3
    cmp/hs r2, r3
    bt .L_0602999A
    add #0x18, r15
    lds.l @r15+, pr
    rts
    mov #0x0, r0
.L_0602999A:
    mov #0x1, r0
    add #0x18, r15
    lds.l @r15+, pr
    rts
    nop
