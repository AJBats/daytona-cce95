/* draw_first_record: CCE's 06029604-06029661
 * Draws the time of the first record. It is lit when the last race took that place. */
    .global draw_first_record
draw_first_record:
    mov.l r14, @-r15
    mov #0x60, r3
    mov.l .L_pool_060296C0, r2
    mov #0x3, r1
    mov.l .L_pool_060296CC, r4
    mov #0xF, r7
    mov.l r13, @-r15
    mov #0x36, r6
    sts.l pr, @-r15
    mov.l .L_pool_060296B4, r13
    mov.l r3, @-r15
    mov #0x13, r3
    mov.l r2, @-r15
    mov.l r1, @-r15
    mov.l r3, @-r15
    mov.l .L_draw_picture_060296C8, r2
    jsr @r2
    mov r13, r5
    mov.l .L_pool_060296D0, r14
    mov.l .L_pool_060296D4, r2
    mov.b @r2, r3
    tst r3, r3
    bf/s .L_06029648
    add #0x10, r15
    mov.l .L_draw_time_060296BC, r3
    mov #0x20, r1
    mov.l r1, @-r15
    mov r13, r7
    mov #0x13, r6
    mov #0x34, r5
    jsr @r3
    mov.l @(8, r14), r4
    bra .L_06029658
    nop
.L_06029648:
    mov.l .L_draw_time_060296BC, r1
    mov #0x10, r3
    mov.l r3, @-r15
    mov r13, r7
    mov #0x13, r6
    mov #0x34, r5
    jsr @r1
    mov.l @(8, r14), r4
.L_06029658:
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
