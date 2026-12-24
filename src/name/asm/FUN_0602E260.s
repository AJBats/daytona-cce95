/* FUN_0602E260: CCE's 0602E260-0602E267
 * Nothing in the program leads here. */
    .global FUN_0602E260
FUN_0602E260:
    mov.l .L_DAT_06040016_0602E29C, r0
    mov #0x2, r1
    rts
    mov.b r1, @r0
