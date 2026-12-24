/* draw_button_word: CCE's 06032E18-06032E49
 * Draws one 10 x 3 word on NBG3. */
    .global draw_button_word
draw_button_word:
    sts.l pr, @-r15
    mov r7, r0
    mov.w .L_wpool_06032F1C, r3
    mov #0x3, r1
    mov.l .L_pool_06032F24, r5
    add #-0x8, r15
    mov.l .L_pool_06032F20, r2
    mov.w r6, @r15
    mov.w r0, @(4, r15)
    mov.l r3, @-r15
    mov.l r2, @-r15
    mov #0xA, r3
    mov.l r1, @-r15
    mov.l r3, @-r15
    mov.w @(20, r15), r0
    mov r0, r7
    mov.w @(16, r15), r0
    mov r0, r6
    mov.l .L_draw_picture_06032F28, r2
    jsr @r2
    nop
    add #0x18, r15
    lds.l @r15+, pr
    rts
    nop
