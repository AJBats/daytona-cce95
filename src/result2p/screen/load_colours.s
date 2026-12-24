/* load_colours: CCE's 06029B08-06029B2B
 * Copies r6 colours from r4 to colour RAM, from colour r5 on. */
    .global load_colours
load_colours:
    mov.l .L_pool_06029B28, r0
    mov r4, r7
    shll r5
    or r5, r0
    extu.w r6, r5
    cmp/pl r5
    bf/s .L_06029B24
    mov #0x0, r4
.L_06029B18:
    mov.w @r7+, r3
    add #0x1, r4
    mov.w r3, @r0
    cmp/ge r5, r4
    bf/s .L_06029B18
    add #0x2, r0
.L_06029B24:
    rts
    nop
    .balign 4
.L_pool_06029B28:
    .4byte 0x25F00000
