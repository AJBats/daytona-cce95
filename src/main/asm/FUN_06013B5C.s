/* FUN_06013B5C: CCE's 06013B5C-06013B77 */
    .global FUN_06013B5C
FUN_06013B5C:
    stc.l gbr, @-r15
    mov.l .L_pool_06013BB0, r0
    ldc r0, gbr
    mov.w @(12, gbr), r0
    tst r0, r0
    bt .L_06013B74
    add #-0x1, r0
    mov.w r0, @(12, gbr)
    mov r0, r2
    mov.l .L_DAT_06013D28_06013BAC, r0
    shll2 r2
    mov.l @(r0, r2), r0
.L_06013B74:
    rts
    ldc.l @r15+, gbr
