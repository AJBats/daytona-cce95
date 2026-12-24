/* FUN_0600EDAA: CCE's 0600EDAA-0600EDC7 */
    .global FUN_0600EDAA
FUN_0600EDAA:
    mov.l .L_DAT_060136EC_0600EDF8, r3
    mov.l @r3, r5
    mov.l @(48, r5), r0
    tst r0, r0
    bf .L_0600EDB8
    rts
    mov #0x0, r0
.L_0600EDB8:
    mov.l @(56, r5), r3
    cmp/eq r4, r3
    bf .L_0600EDC2
    rts
    mov #0x1, r0
.L_0600EDC2:
    mov #0x0, r0
    rts
    nop
