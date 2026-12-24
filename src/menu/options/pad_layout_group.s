/* pad_layout_group: CCE's 06032F74-06032F97
 * Which set of button layouts a pad type r4 uses: 0 for 02, 1 for 13 and 15, 2 for 16. */
    .global pad_layout_group
pad_layout_group:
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
