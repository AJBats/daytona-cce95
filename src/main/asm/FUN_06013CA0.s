/* FUN_06013CA0: CCE's 06013CA0-06013CCB
 * Nothing in the program leads here. */
    .global FUN_06013CA0
FUN_06013CA0:
    stc.l gbr, @-r15
    mov.l .L_pool_06013CC8, r0
    ldc r0, gbr
    mov.w @(14, gbr), r0
    tst r0, r0
    bt .L_06013CBE
    add #-0x1, r0
    mov.w r0, @(14, gbr)
    mov r0, r2
    mov.l .L_DAT_06013DA8_06013CC4, r0
    shll2 r2
    mov.l @(r0, r2), r0
    mov #0x0, r2
    rts
    mov.l r2, @r0
.L_06013CBE:
    rts
    ldc.l @r15+, gbr
    nop
    .balign 4
.L_DAT_06013DA8_06013CC4:
    .4byte DAT_06013DA8
.L_pool_06013CC8:
    .4byte 0x060FFC00
