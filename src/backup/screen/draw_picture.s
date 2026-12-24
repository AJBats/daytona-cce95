/* draw_picture: CCE's 0602C874-0602C8A9
 * put_box for a whole picture: map r4, layer r5, column r6, row r7; on the stack its width, height,
 * character base and palette. */
    .global draw_picture
draw_picture:
    sts.l pr, @-r15
    add #-0xC, r15
    mov.l r5, @r15
    mov.l r6, @(4, r15)
    mov.l r7, @(8, r15)
    mov #0x0, r6
    mov.l @(28, r15), r3
    mov.l r3, @-r15
    mov.l @(28, r15), r2
    mov.l r2, @-r15
    mov.l @(28, r15), r3
    mov.l r3, @-r15
    mov.l @(28, r15), r2
    mov.l r2, @-r15
    mov.l @(24, r15), r3
    mov.l r3, @-r15
    mov.l @(24, r15), r2
    mov.l r2, @-r15
    mov.l @(24, r15), r3
    mov.l r3, @-r15
    mov.l @(44, r15), r7
    bsr put_box
    mov r6, r5
    add #0x28, r15
    lds.l @r15+, pr
    rts
    nop
