/* FUN_0600E9B2: CCE's 0600E9B2-0600E9BD */
    .global FUN_0600E9B2
FUN_0600E9B2:
    add #-0x4, r15
    mov.l .L_FUN_0600EDAA_0600E9E0, r3
    mov.l r4, @r15
    mov.l @(28, r4), r4
    jmp @r3
    add #0x4, r15
