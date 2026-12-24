/* FUN_06010336: CCE's 06010336-06010341
 * Nothing in the program leads here. */
    .global FUN_06010336
FUN_06010336:
    mov #-0x50, r5
    mov.l @r5, r4
    mov #-0x2, r3
    and r3, r4
    rts
    mov.l r4, @r5
