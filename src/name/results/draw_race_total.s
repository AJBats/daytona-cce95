/* draw_race_total: CCE's 06029384-06029445
 * Draws the race's total time, or dashes if it wasn't finished, and its place among the records. */
    .global draw_race_total
draw_race_total:
    mov.l r14, @-r15
    mov #0x60, r3
    mov.l .L_pool_0602953C, r2
    mov #0xD, r1
    mov.l .L_pool_06029540, r4
    mov #0xF, r7
    mov.l r13, @-r15
    mov #0x14, r6
    mov.l .L_pool_06029538, r14
    mov.l r12, @-r15
    sts.l pr, @-r15
    mov #0x3, r12
    mov.l r3, @-r15
    mov.l r2, @-r15
    mov.l r12, @-r15
    mov.l r1, @-r15
    mov.l .L_draw_picture_06029544, r3
    jsr @r3
    mov r14, r5
    add #0x10, r15
    mov.l .L_pool_06029548, r2
    mov.w @r2, r3
    mov.l .L_pool_0602954C, r0
    mov.w @r0, r1
    cmp/hi r1, r3
    bt/s .L_060293C2
    mov #0x10, r13
    mov.l .L_pool_06029550, r3
    mov.b @r3, r0
    cmp/eq #0x1, r0
    bf .L_060293D6
.L_060293C2:
    mov r14, r7
    mov.l .L_pool_06029554, r4
    mov #0x13, r6
    mov.l .L_draw_time_06029558, r3
    mov #0x16, r5
    mov.l r13, @-r15
    jsr @r3
    mov.l @r4, r4
    bra .L_060293E4
    nop
.L_060293D6:
    mov r14, r7
    mov.l .L_no_time_text_0602955C, r4
    mov #0x13, r6
    mov.l .L_draw_text_06029560, r3
    mov.l r13, @-r15
    jsr @r3
    mov #0x16, r5
.L_060293E4:
    mov.l .L_pool_06029564, r2
    mov #0x14, r3
    mov.b @r2, r4
    cmp/ge r3, r4
    bt/s .L_0602943C
    add #0x4, r15
    tst r4, r4
    bf .L_060293FA
    mov.l .L_pool_06029568, r4
    bra .L_06029414
    nop
.L_060293FA:
    mov r4, r0
    cmp/eq #0x1, r0
    bf .L_06029406
    mov.l .L_pool_0602956C, r4
    bra .L_06029414
    nop
.L_06029406:
    mov r4, r0
    cmp/eq #0x2, r0
    bf .L_06029412
    mov.l .L_pool_06029570, r4
    bra .L_06029414
    nop
.L_06029412:
    mov.l .L_pool_06029574, r4
.L_06029414:
    mov.l r13, @-r15
    mov #0x13, r7
    mov.l .L_draw_picture_06029544, r2
    mov r13, r6
    mov.l .L_pool_0602953C, r3
    mov.l r3, @-r15
    mov.l r12, @-r15
    mov.l r12, @-r15
    jsr @r2
    mov r14, r5
    mov.l r13, @-r15
    mov r14, r7
    mov.l .L_pool_06029564, r3
    mov #0x13, r6
    mov.l .L_draw_two_digits_spaced_06029578, r2
    mov #0xC, r5
    mov.b @r3, r4
    jsr @r2
    add #0x1, r4
    add #0x14, r15
.L_0602943C:
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
