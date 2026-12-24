/* draw_text: CCE's 06029718-06029753
 * Draws a string with draw_letter. */
    .global draw_text
draw_text:
    mov.l r14, @-r15
    mov r6, r0
    sts.l pr, @-r15
    add #-0xC, r15
    mov.l r4, @r15
    mov.b r0, @(4, r15)
    mov.l r7, @(8, r15)
    bra .L_0602973C
    extu.b r5, r14
.L_0602972A:
    mov.l @(20, r15), r2
    mov.l r2, @-r15
    mov.l @(12, r15), r7
    mov.b @(8, r15), r0
    mov r0, r6
    bsr draw_letter
    mov r14, r5
    add #0x4, r15
    add #0x2, r14
.L_0602973C:
    mov.l @r15, r4
    add #0x1, r4
    mov.l r4, @r15
    add #-0x1, r4
    mov.b @r4, r4
    extu.b r4, r1
    tst r1, r1
    bf .L_0602972A
    add #0xC, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
