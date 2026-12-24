/* FUN_060062AC: CCE's 060062AC-060062BF */
    .global FUN_060062AC
FUN_060062AC:
    mov.l .L_DAT_060131C0_060062E4, r5
    extu.w r4, r0
    tst r0, r0
    bt .L_060062B8
    bra .L_060062BC
    mov.w r4, @r5
.L_060062B8:
    mov #0x6, r2
    mov.w r2, @r5
.L_060062BC:
    rts
    nop
