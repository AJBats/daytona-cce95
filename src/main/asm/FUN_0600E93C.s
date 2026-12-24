/* FUN_0600E93C: CCE's 0600E93C-0600E94D */
    .global FUN_0600E93C
FUN_0600E93C:
    mov.l .L_FUN_0600F16E_0600E9D0, r3
    add #-0x8, r15
    mov.l r4, @(4, r15)
    mov.l r5, @r15
    mov.l @(4, r15), r5
    mov.l @(28, r5), r5
    mov.l @r15, r4
    jmp @r3
    add #0x8, r15
