/* FUN_06008E7C: CCE's 06008E7C-06008E87 */
    .global FUN_06008E7C
FUN_06008E7C:
    mov.l r3, @-r15
    mov.l .L_DAT_06008EDC_06008E94, r3
    mov.l @(r0, r3), r3
    add #-0x4, r0
    jmp @r3
    mov.l @(r0, r2), r0
