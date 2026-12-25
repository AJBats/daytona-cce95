/* draw_text: CCE's 0602D36E-0602D3CB
 * Draws a string with draw_letter. */
    .global draw_text
draw_text:
    mov r5, r0
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov r4, r13
    sts.l pr, @-r15
    add #-0xC, r15
    mov.b r0, @(8, r15)
    mov.b r6, @r15
    mov.l r7, @(4, r15)
    bra .L_0602D3A6
    mov #0x0, r14
.L_0602D386:
    mov r14, r12
    mov.b @(8, r15), r0
    shll r12
    mov.l @(28, r15), r3
    extu.b r0, r0
    mov.l r3, @-r15
    add r0, r12
    mov.l @(8, r15), r7
    mov r12, r5
    mov.b @(4, r15), r0
    mov r0, r6
    mov r13, r0
    bsr draw_letter
    mov.b @(r0, r14), r4
    add #0x4, r15
    add #0x1, r14
.L_0602D3A6:
    mov r13, r0
    mov.b @(r0, r14), r2
    extu.b r2, r2
    tst r2, r2
    bf .L_0602D386
    add #0xC, r15
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_0602D3BC:
    .2byte 0x2000
    .2byte 0xFFFF
    .balign 4
.L_pool_0602D3C0:
    .4byte COLOUR_RAM
.L_pool_0602D3C4:
    .4byte CHARS_TEXT
.L_pool_0602D3C8:
    .4byte NAMED_LETTERS_MAP
