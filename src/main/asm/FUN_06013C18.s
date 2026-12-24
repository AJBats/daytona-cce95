/* FUN_06013C18: CCE's 06013C18-06013C37
 * Nothing in the program leads here. */
    .global FUN_06013C18
FUN_06013C18:
    stc.l gbr, @-r15
    mov.l .L_pool_06013C34, r0
    ldc r0, gbr
    mov.w @(12, gbr), r0
    extu.b r0, r1
    add #0x1, r0
    mov.w r0, @(12, gbr)
    shll2 r1
    mov.l .L_DAT_06013D28_06013C30, r0
    mov.l r4, @(r0, r1)
    rts
    ldc.l @r15+, gbr
    .balign 4
.L_DAT_06013D28_06013C30:
    .4byte DAT_06013D28
.L_pool_06013C34:
    .4byte 0x060FFC00
