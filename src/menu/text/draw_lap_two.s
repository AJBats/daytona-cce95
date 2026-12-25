/* draw_lap_two: CCE's 06029A34-06029A7F
 * Draws r4 as two digits with draw_lap_text. */
    .global draw_lap_two
draw_lap_two:
    mov.l r14, @-r15
    extu.b r4, r1
    mov.l .L_pool_06029A7C, r3
    sts.l pr, @-r15
    add #-0x8, r15
    mov r15, r14
    mov.l r1, @r15
    add #0x4, r14
    jsr @r3
    mov #0xA, r0
    mov.l .L_divide_long_06029A78, r2
    add #0x30, r0
    mov.b r0, @r14
    mov.l @r15, r1
    jsr @r2
    mov #0xA, r0
    add #0x30, r0
    mov.b r0, @(1, r14)
    mov #0x0, r0
    mov.b r0, @(2, r14)
    mov.l @(16, r15), r3
    mov.l r3, @-r15
    bsr draw_lap_text
    mov r14, r4
    add #0xC, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
    .balign 4
.L_pool_06029A6C:
    .4byte COLOUR_RAM
.L_pool_06029A70:
    .4byte CHARS_TEXT
.L_pool_06029A74:
    .4byte REC_DIGITS_MAP
.L_divide_long_06029A78:
    .4byte divide_long
.L_pool_06029A7C:
    .4byte main_divide_long
