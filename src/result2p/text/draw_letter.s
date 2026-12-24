/* draw_letter: CCE's 060296A6-06029717
 * Draws one letter, 2 x 3 cells. */
    .global draw_letter
draw_letter:
    mov r5, r0
    mov.l r14, @-r15
    sts.l pr, @-r15
    add #-0x10, r15
    mov.b r4, @r15
    mov.b r0, @(4, r15)
    mov r6, r0
    mov.b r0, @(12, r15)
    mov.l r7, @(8, r15)
    mov.b @r15, r4
    bsr letter_index
    nop
    extu.b r0, r0
    mov #0x28, r2
    cmp/ge r2, r0
    bt .L_06029710
    mov #0x0, r14
    mov.l @(24, r15), r1
    mov #0x3, r3
    mov.l .L_pool_06029770, r2
    mov #0x1C, r0
    mov.l r1, @-r15
    mov r14, r6
    mov.l r14, @-r15
    mov #0x2, r1
    mov.l r3, @-r15
    mov.l r1, @-r15
    mov.b @(r0, r15), r0
    extu.b r0, r0
    mov.l r0, @-r15
    mov #0x18, r0
    mov.b @(r0, r15), r0
    extu.b r0, r0
    mov.l r0, @-r15
    mov.l @(32, r15), r0
    or r2, r0
    mov.l r0, @-r15
    mov.l r1, @-r15
    mov #0x28, r0
    mov.l r14, @-r15
    mov.l r6, @-r15
    mov.b @(r0, r15), r4
    bsr letter_index
    mov r6, r5
    extu.b r0, r0
    mov.l .L_letter_maps_06029774, r1
    shll2 r0
    mov.l @r15+, r5
    mov.l @(r0, r1), r4
    mov.l @r15+, r6
    bsr put_box
    mov.l @r15+, r7
    add #0x1C, r15
.L_06029710:
    add #0x10, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
