/* FUN_0600F238: CCE's 0600F238-0600F24D
 * Nothing in the program leads here. */
    .global FUN_0600F238
FUN_0600F238:
    mov.l .L_DAT_060136EC_0600F2D0, r2
    mov.l @r2, r3
    mov.w .L_wpool_0600F2C6, r0
    mov.l @(r0, r3), r0
    tst r0, r0
    bt .L_0600F248
    rts
    mov #0x0, r0
.L_0600F248:
    mov #0x1, r0
    rts
    nop
