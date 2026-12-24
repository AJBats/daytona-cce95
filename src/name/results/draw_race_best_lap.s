/* draw_race_best_lap: CCE's 06029E14-06029E93
 * Draws the best lap of this race, the sum of its section times, or dashes if no lap was finished. */
    .global draw_race_best_lap
draw_race_best_lap:
    mov.l r13, @-r15
    mov #0x0, r7
    mov.l .L_pool_06029FE0, r0
    mov.l r12, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_06029FDC, r13
    mov.w @(r0, r7), r3
    extu.w r3, r3
    cmp/pl r3
    bf/s .L_06029E5E
    mov r7, r4
    mov r7, r6
    mov.l .L_pool_06029FE4, r12
    mov #0x4, r1
    mov r7, r5
.L_06029E32:
    mov r12, r7
    add #0x8, r7
    mov r5, r0
    mov.l @(r0, r7), r3
    add #0x4, r5
    add r3, r4
    add r5, r7
    mov.l @r7, r2
    add #0x2, r6
    add r2, r4
    cmp/ge r1, r6
    bf/s .L_06029E32
    add #0x4, r5
    mov.l .L_draw_time_06029FE8, r3
    mov #0x10, r2
    mov.l r2, @-r15
    mov r13, r7
    mov #0x13, r6
    jsr @r3
    mov #0x12, r5
    bra .L_06029E6E
    nop
.L_06029E5E:
    mov #0x10, r3
    mov.l .L_no_time_text_06029FEC, r4
    mov r13, r7
    mov.l .L_draw_text_06029FF0, r2
    mov #0x13, r6
    mov.l r3, @-r15
    jsr @r2
    mov #0x12, r5
.L_06029E6E:
    mov #0x60, r3
    mov.l .L_pool_06029FF4, r2
    mov #0x3, r1
    mov.l .L_pool_06029FF8, r4
    mov #0xF, r7
    mov.l r3, @-r15
    mov #0x14, r6
    mov.l r2, @-r15
    mov #0xB, r3
    mov.l r1, @-r15
    mov.l r3, @-r15
    mov.l .L_draw_picture_06029FFC, r2
    jsr @r2
    mov r13, r5
    add #0x14, r15
    lds.l @r15+, pr
    mov.l @r15+, r12
    rts
    mov.l @r15+, r13
