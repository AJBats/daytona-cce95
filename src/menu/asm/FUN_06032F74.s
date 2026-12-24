/* FUN_06032F74: CCE's 06032F74-06032F97 */
    .global FUN_06032F74
FUN_06032F74:
    extu.b r4, r0
    cmp/eq #0x2, r0
    bt .L_06032F8A
    cmp/eq #0x13, r0
    bt .L_06032F8E
    cmp/eq #0x15, r0
    bt .L_06032F8E
    cmp/eq #0x16, r0
    bt .L_06032F92
    bra .L_06032F94
    nop
.L_06032F8A:
    rts
    mov #0x0, r0
.L_06032F8E:
    rts
    mov #0x1, r0
.L_06032F92:
    mov #0x2, r0
.L_06032F94:
    rts
    nop
