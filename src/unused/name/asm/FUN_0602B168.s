/* FUN_0602B168: CCE's 0602B168-0602B18F
 * Nothing in the program leads here. */
    .global FUN_0602B168
FUN_0602B168:
    sts.l pr, @-r15
    add #-0x18, r15
    mov.l .L_pool_0602B230, r5
    mov r15, r6
    mov.l .L_backup_status_0602B234, r3
    jsr @r3
    mov #0x1, r4
    mov.l .L_pool_0602B230, r2
    mov.l @(12, r15), r3
    cmp/hs r2, r3
    bt .L_0602B186
    add #0x18, r15
    lds.l @r15+, pr
    rts
    mov #0x0, r0
.L_0602B186:
    mov #0x1, r0
    add #0x18, r15
    lds.l @r15+, pr
    rts
    nop
