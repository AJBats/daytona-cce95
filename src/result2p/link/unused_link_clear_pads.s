/* unused_link_clear_pads: CCE's 0602A09E-0602A0D7
 * Fills the link's tables of pads and what is on r5 with their own numbers. The name is a guess. */
    .global unused_link_clear_pads
unused_link_clear_pads:
    mov #0x0, r4
    mov.l .L_pool_0602A12C, r7
    mov #0xD, r1
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r11, @-r15
    mov r4, r13
    mov.l .L_pool_0602A128, r14
    mov #0x2, r11
.L_0602A0B0:
    mov r4, r0
    mov r0, r6
    mov.w r0, @(6, r7)
    mov r14, r5
.L_0602A0B8:
    mov.b r4, @r5
    add #0x1, r6
    extu.w r6, r3
    cmp/ge r1, r3
    bf/s .L_0602A0B8
    add #0x1, r5
    add #0x1, r13
    add #0xD, r14
    extu.w r13, r3
    cmp/ge r11, r3
    bf/s .L_0602A0B0
    add #0x14, r7
    mov.l @r15+, r11
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
