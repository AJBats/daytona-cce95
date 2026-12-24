/* FUN_0602D054: CCE's 0602D054-0602D05B
 * Nothing in the program leads here. */
    .global FUN_0602D054
FUN_0602D054:
    mov.l .L_DAT_0603E2FA_0602D098, r2
    mov #0x1, r3
    rts
    mov.b r3, @r2
