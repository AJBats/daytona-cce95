/* draw_number_digit: CCE's 06029B98-06029C03
 * Draws one digit, 3 x 3 cells, from 00285C80. */
    .global draw_number_digit
draw_number_digit:
    mov.l r14, @-r15
    mov r5, r0
    sts.l pr, @-r15
    add #-0x10, r15
    mov.b r4, @r15
    mov.b r0, @(8, r15)
    mov r6, r0
    mov.b r0, @(12, r15)
    mov.l r7, @(4, r15)
    mov.b @r15, r4
    bsr letter_index
    nop
    extu.b r0, r0
    mov #0xA, r2
    cmp/ge r2, r0
    bt .L_06029BFC
    mov.l .L_pool_06029E38, r3
    mov #0x1C, r0
    mov.l @(24, r15), r1
    mov #0x3, r14
    or r3, r1
    mov.l r1, @-r15
    mov.l .L_pool_06029E3C, r1
    mov.l r1, @-r15
    mov.l r14, @-r15
    mov.l r14, @-r15
    mov.b @(r0, r15), r0
    extu.b r0, r0
    mov.l r0, @-r15
    mov #0x1C, r0
    mov.b @(r0, r15), r0
    extu.b r0, r0
    mov.l r0, @-r15
    mov #0x20, r0
    mov.l @(28, r15), r2
    mov.l r2, @-r15
    mov.l r14, @-r15
    mov.b @(r0, r15), r4
    bsr letter_index
    mov r14, r7
    mov.l .L_pool_06029E40, r4
    extu.b r0, r0
    mov r0, r3
    shll r0
    add r3, r0
    mov r0, r6
    mov #0x0, r5
    bsr put_box
    mov.l @r15+, r7
    add #0x1C, r15
.L_06029BFC:
    add #0x10, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
