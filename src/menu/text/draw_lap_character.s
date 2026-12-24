/* draw_lap_character: CCE's 06029952-060299BD
 * Draws one character, 2 x 3 cells, from 002707A4 (digits, ' and "). */
    .global draw_lap_character
draw_lap_character:
    mov r5, r0
    sts.l pr, @-r15
    add #-0x10, r15
    mov.b r4, @r15
    mov.b r0, @(12, r15)
    mov r6, r0
    mov.b r0, @(4, r15)
    mov.l r7, @(8, r15)
    mov.b @r15, r4
    bsr letter_index
    nop
    extu.b r0, r0
    mov #0xC, r2
    cmp/ge r2, r0
    bt .L_060299B6
    mov.l .L_pool_06029A6C, r3
    mov #0x3, r2
    mov.l @(20, r15), r1
    mov #0x14, r0
    or r3, r1
    mov #0x2, r3
    mov.l r1, @-r15
    mov.l .L_pool_06029A70, r1
    mov.l r1, @-r15
    mov.l r2, @-r15
    mov.l r3, @-r15
    mov.b @(r0, r15), r0
    extu.b r0, r0
    mov.l r0, @-r15
    mov #0x20, r0
    mov.b @(r0, r15), r0
    extu.b r0, r0
    mov.l r0, @-r15
    mov.l @(32, r15), r2
    mov #0x20, r0
    mov.l r2, @-r15
    mov.l r3, @-r15
    mov.b @(r0, r15), r4
    bsr lap_character_index
    nop
    extu.b r0, r0
    mov.l .L_pool_06029A74, r4
    mov #0x0, r5
    mov r0, r3
    shll r0
    add r3, r0
    mov r0, r6
    bsr put_box
    mov.l @r15+, r7
    add #0x1C, r15
.L_060299B6:
    add #0x10, r15
    lds.l @r15+, pr
    rts
    nop
