/* unused_fill_grey_gouraud: CCE's 0602D630-0602D64F
 * Writes 32 VDP1 gouraud tables at 0601BF00, each one grey at all four corners, darkest first: what
 * a flat-lit polygon picks its brightness from. */
    .global unused_fill_grey_gouraud
unused_fill_grey_gouraud:
    mov.l .L_pool_0602D648, r4
    mov.l .L_pool_0602D64C, r1
    mov #0x0, r0
    mov #0x20, r2
.L_0602D638:
    mov.l r0, @r4
    mov.l r0, @(4, r4)
    add r1, r0
    dt r2
    bf/s .L_0602D638
    add #0x8, r4
    rts
    nop
    .balign 4
.L_pool_0602D648:
    .4byte GREY_SHADES
.L_pool_0602D64C:
    .4byte 0x04210421
