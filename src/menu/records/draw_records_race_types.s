/* draw_records_race_types: CCE's 06033C70-06033D19
 * Draws the three race types, r4 lit. */
    .global draw_records_race_types
draw_records_race_types:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    sts.l pr, @-r15
    add #-0xC, r15
    mov r15, r13
    add #0x4, r13
    mov r13, r5
    mov.l r5, @r15
    mov r5, r7
    add #0x6, r7
    cmp/hs r7, r5
    bt .L_06033CA0
    mov #0x10, r6
.L_06033C90:
    mov.w r6, @r5
    add #0x2, r5
    mov.w r6, @r5
    add #0x2, r5
    mov.w r6, @r5
    add #0x2, r5
    cmp/hs r7, r5
    bf .L_06033C90
.L_06033CA0:
    mov.l .L_records_cursor_06033DF8, r3
    extu.b r4, r5
    mov.b @r3, r0
    shll r5
    cmp/eq #0xC, r0
    bf/s .L_06033CB4
    add r13, r5
    mov #0x20, r1
    bra .L_06033CB8
    mov.w r1, @r5
.L_06033CB4:
    mov #0x0, r0
    mov.w r0, @r5
.L_06033CB8:
    mov.l .L_pool_06033DFC, r11
    mov #0x4, r7
    mov.l .L_pool_06033E10, r4
    mov #0x3, r10
    mov.l .L_pool_06033E00, r12
    mov #0x3A, r6
    mov.l .L_draw_picture_06033E08, r14
    mov.l @r15, r3
    mov.w @r3, r2
    mov #0x18, r3
    extu.w r2, r2
    mov.l r2, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r3, @-r15
    jsr @r14
    mov r12, r5
    mov #0x18, r3
    mov.l .L_pool_06033E14, r4
    mov #0x7, r7
    mov.w @(2, r13), r0
    mov #0x3A, r6
    extu.w r0, r0
    mov.l r0, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r3, @-r15
    jsr @r14
    mov r12, r5
    mov #0x18, r3
    mov.l .L_pool_06033E18, r4
    mov #0xA, r7
    mov.w @(4, r13), r0
    mov #0x3A, r6
    extu.w r0, r0
    mov.l r0, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r3, @-r15
    jsr @r14
    mov r12, r5
    add #0x3C, r15
    lds.l @r15+, pr
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
