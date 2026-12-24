/* link_clear_pads: CCE's 0603758A-060375C3
 * Fills the link's tables of pads and what is on r5 with their own numbers. The name is a guess. */
    .global link_clear_pads
link_clear_pads:
    mov #0x0, r4
    mov.l .L_pool_06037618, r7
    mov #0xD, r1
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r11, @-r15
    mov r4, r13
    mov.l .L_pool_06037614, r14
    mov #0x2, r11
.L_0603759C:
    mov r4, r0
    mov r0, r6
    mov.w r0, @(6, r7)
    mov r14, r5
.L_060375A4:
    mov.b r4, @r5
    add #0x1, r6
    extu.w r6, r3
    cmp/ge r1, r3
    bf/s .L_060375A4
    add #0x1, r5
    add #0x1, r13
    add #0xD, r14
    extu.w r13, r3
    cmp/ge r11, r3
    bf/s .L_0603759C
    add #0x14, r7
    mov.l @r15+, r11
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
