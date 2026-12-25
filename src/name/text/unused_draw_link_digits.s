/* unused_draw_link_digits: CCE's 0602DE68-0602DEDF
 * Draws a string with draw_link_digit. */
    .global unused_draw_link_digits
unused_draw_link_digits:
    mov.l r14, @-r15
    mov r5, r0
    mov.l r13, @-r15
    mov r4, r13
    mov.l r12, @-r15
    sts.l pr, @-r15
    add #-0x8, r15
    mov.b r0, @(4, r15)
    mov.b r6, @r15
    bra .L_0602DE98
    mov #0x0, r14
.L_0602DE7E:
    mov r14, r12
    mov.b @(4, r15), r0
    mov r14, r3
    mov.b @r15, r6
    shll2 r12
    add r3, r12
    extu.b r0, r0
    add r0, r12
    mov r12, r5
    mov r13, r0
    bsr FUN_0602DE02
    mov.b @(r0, r14), r4
    add #0x1, r14
.L_0602DE98:
    mov r13, r0
    mov.b @(r0, r14), r2
    extu.b r2, r2
    tst r2, r2
    bf .L_0602DE7E
    add #0x8, r15
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
    .2byte 0xFFFF
    .balign 4
.L_pool_0602DEB0:
    .4byte COLOUR_RAM
.L_pool_0602DEB4:
    .4byte CHARS_TEXT
.L_pool_0602DEB8:
    .4byte 0x00000000
.L_pool_0602DEBC:
    .4byte main_divide_long
.L_divide_long_0602DEC0:
    .4byte divide_long
.L_pool_0602DEC4:
    .4byte COLOUR_RAM + 0xF0
.L_pool_0602DEC8:
    .4byte CHARS_DIGITS
.L_pool_0602DECC:
    .4byte MAP_NBG2
.L_pool_0602DED0:
    .4byte 0x00000000
.L_pool_0602DED4:
    .4byte COLOUR_RAM + 0x20
.L_pool_0602DED8:
    .4byte CHARS_LINK_DIGITS
.L_pool_0602DEDC:
    .4byte 0x00000000
