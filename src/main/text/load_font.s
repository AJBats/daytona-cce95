/* load_font: CCE's 06006852-06006887
 * Makes the font's characters from one bit a pixel (06010DB4). */
    .global load_font
load_font:
    tst r4, r4
    bf .L_06006858
    mov.l .L_pool_06006968, r4
.L_06006858:
    mov.l .L_font_bits_0600696C, r6
    mov #0x0, r5
    mov.w .L_wpool_06006956, r7
    mov.l .L_pool_06006970, r3
    mov.l .L_text_palette_06006974, r2
    and r4, r3
    mov.w .L_wpool_06006954, r1
    shlr2 r3
    shlr2 r3
    shlr r3
    mov.w r3, @r2
    add r1, r4
.L_06006870:
    mov.b @r6+, r2
    add #0x2, r5
    mov.b r2, @r4
    extu.w r5, r3
    mov.b @r6+, r2
    add #0x1, r4
    mov.b r2, @r4
    cmp/ge r7, r3
    bf/s .L_06006870
    add #0x1, r4
    rts
    nop
