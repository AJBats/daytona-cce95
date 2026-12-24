/* FUN_06010342: CCE's 06010342-06010353
 * Nothing in the program leads here. */
    .global FUN_06010342
FUN_06010342:
    mov #-0x50, r3
    mov.l @r3, r5
    mov #0x4, r2
    and r5, r2
    mov #0x2, r1
    mov.l r2, @r4
    and r1, r5
    rts
    mov.l r5, @(4, r4)
