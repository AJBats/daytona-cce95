/* FUN_0600E24E: CCE's 0600E24E-0600E28D */
    .global FUN_0600E24E
FUN_0600E24E:
    mov #0x40, r3
    tst r4, r3
    bt .L_0600E26C
    mov.w .L_wpool_0600E25A, r4
    bra .L_0600E28A
    nop
.L_wpool_0600E25A:
    .2byte 0x0930
    .balign 4
.L_FUN_06008E60_0600E25C:
    .4byte FUN_06008E60
.L_FUN_060096B4_0600E260:
    .4byte FUN_060096B4
.L_FUN_0600F0E6_0600E264:
    .4byte FUN_0600F0E6
.L_DAT_060136E8_0600E268:
    .4byte DAT_060136E8
.L_0600E26C:
    mov #0x8, r5
    mov #0x10, r2
    tst r4, r2
    bt/s .L_0600E284
    and r4, r5
    tst r5, r5
    bt .L_0600E27E
    bra .L_0600E28A
    mov #0x0, r4
.L_0600E27E:
    mov.w .L_wpool_0600E336, r4
    bra .L_0600E28A
    nop
.L_0600E284:
    mov.w .L_wpool_0600E338, r6
    tst r5, r5
    mov r6, r4
.L_0600E28A:
    rts
    mov r4, r0
