/* init_text: CCE's 0600683C-06006851
 * Loads the 8 x 8 font and sets the text's palette. */
    .global init_text
init_text:
    sts.l pr, @-r15
    bsr load_font
    nop
    mov.l .L_pool_06006958, r2
    mov.l .L_pool_0600695C, r3
    mov.w r2, @r3
    mov.l .L_pool_06006960, r1
    mov.l .L_pool_06006964, r0
    lds.l @r15+, pr
    rts
    mov.w r1, @r0
