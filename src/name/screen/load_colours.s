/* load_colours: CCE's 0602CD64-0602CD83
 * Copies r6 colours from r4 to colour RAM, from colour r5 on. */
    .global load_colours
load_colours:
    mov.l .L_pool_0602CFF8, r0
    mov r4, r7
    shll r5
    or r5, r0
    extu.w r6, r5
    cmp/pl r5
    bf/s .L_0602CD80
    mov #0x0, r4
.L_0602CD74:
    mov.w @r7+, r3
    add #0x1, r4
    mov.w r3, @r0
    cmp/ge r5, r4
    bf/s .L_0602CD74
    add #0x2, r0
.L_0602CD80:
    rts
    nop
