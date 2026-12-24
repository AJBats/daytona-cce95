/* FUN_0600F0C8: CCE's 0600F0C8-0600F0E5 */
    .global FUN_0600F0C8
FUN_0600F0C8:
    mov.l .L_DAT_060136EC_0600F1A4, r3
    mov.l @r3, r5
    mov.w .L_wpool_0600F19E, r0
    mov.l @(r0, r5), r0
    tst r0, r0
    bt .L_0600F0E0
    mov.w .L_wpool_0600F1A0, r0
    mov.l @(r0, r5), r2
    cmp/eq r4, r2
    bf .L_0600F0E0
    rts
    mov #0x0, r0
.L_0600F0E0:
    mov #0x1, r0
    rts
    nop
