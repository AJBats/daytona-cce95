/* FUN_0600574C: CCE's 0600574C-0600575F */
    .global FUN_0600574C
FUN_0600574C:
    mov.l .L_DAT_06011F9B_06005894, r4
    mov #0x1, r3
    mov.b r3, @r4
    mov #0x0, r2
    ldc r2, sr
.L_06005756:
    mov.b @r4, r0
    tst r0, r0
    bf .L_06005756
    rts
    nop
