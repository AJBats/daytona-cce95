/* unused_draw_lap_two: CCE's 0602C98C-0602C9D7
 * Draws r4 as two digits with draw_lap_text. */
    .global unused_draw_lap_two
unused_draw_lap_two:
    mov.l r14, @-r15
    extu.b r4, r1
    mov.l .L_pool_0602C9D4, r3
    sts.l pr, @-r15
    add #-0x8, r15
    mov r15, r14
    mov.l r1, @r15
    add #0x4, r14
    jsr @r3
    mov #0xA, r0
    mov.l .L_unused_divide_long_0602C9D0, r2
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
    bsr unused_draw_lap_text
    mov r14, r4
    add #0xC, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
    .balign 4
.L_pool_0602C9C4:
    .4byte 0x25F00000
.L_pool_0602C9C8:
    .4byte 0x25E00000
.L_pool_0602C9CC:
    .4byte 0x00000000
.L_unused_divide_long_0602C9D0:
    .4byte unused_divide_long
.L_pool_0602C9D4:
    .4byte main_divide_long
