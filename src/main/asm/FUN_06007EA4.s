/* FUN_06007EA4: CCE's 06007EA4-06007EBF */
    .global FUN_06007EA4
FUN_06007EA4:
    mov.l .L_DAT_0601336E_06007F54, r3
    mov #0x0, r4
    mov.l .L_DAT_060133F8_06007F58, r5
    mov.w r4, @r3
    mov.l .L_pool_06007F5C, r0
    mov.b @r0, r0
    cmp/eq #0x2, r0
    bf .L_06007EBA
    mov #0x1, r1
    bra .L_06007EBC
    mov.b r1, @r5
.L_06007EBA:
    mov.b r4, @r5
.L_06007EBC:
    rts
    nop
