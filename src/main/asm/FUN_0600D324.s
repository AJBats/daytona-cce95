/* FUN_0600D324: CCE's 0600D324-0600D341 */
    .global FUN_0600D324
FUN_0600D324:
    mov.l r14, @-r15
    add #-0x4, r15
    mov.l .L_DAT_06011B28_0600D388, r1
    mov r4, r14
    add #0xC, r14
    mov r14, r4
    mov.l @(28, r14), r3
    mov.l r3, @r15
    mov r3, r0
    shll2 r0
    shll2 r0
    mov.l @(r0, r1), r0
    add #0x4, r15
    jmp @r0
    mov.l @r15+, r14
