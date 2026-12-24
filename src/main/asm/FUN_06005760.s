/* FUN_06005760: CCE's 06005760-0600578F */
    .global FUN_06005760
FUN_06005760:
    mov.l .L_DAT_06011F9A_06005898, r4
    mov #0x0, r3
    mov #0x1, r5
    mov.b r5, @r4
    ldc r3, sr
.L_0600576A:
    mov.b @r4, r0
    tst r0, r0
    bf .L_0600576A
    mov.l .L_DAT_06011F9B_06005894, r4
    mov #0x0, r3
    mov.b r5, @r4
    ldc r3, sr
.L_06005778:
    mov.b @r4, r0
    tst r0, r0
    bf .L_06005778
    mov.l .L_DAT_06011FA6_0600589C, r5
    mov.l .L_DAT_06011FA4_060058A0, r4
.L_06005782:
    mov.w @r4, r2
    mov.w @r5, r3
    cmp/hs r3, r2
    bf .L_06005782
    mov #0x0, r3
    rts
    mov.w r3, @r4
