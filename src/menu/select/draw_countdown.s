/* draw_countdown: CCE's 0602D4B8-0602D51F
 * Draws the seconds r4 left to choose in a link, between two marks that blink every 20 ticks. */
    .global draw_countdown
draw_countdown:
    mov.l r14, @-r15
    mov #0x28, r2
    sts.l pr, @-r15
    add #-0x4, r15
    mov.l .L_countdown_ticks_0602D584, r14
    mov.b r4, @r15
    mov.b @r14, r3
    extu.b r3, r3
    cmp/ge r2, r3
    bf .L_0602D4D0
    mov #0x0, r1
    mov.b r1, @r14
.L_0602D4D0:
    mov.b @r14, r3
    tst r3, r3
    bf .L_0602D4DE
    bsr draw_countdown_marks
    nop
    bra .L_0602D4EA
    nop
.L_0602D4DE:
    mov.b @r14, r0
    extu.b r0, r0
    cmp/eq #0x14, r0
    bf .L_0602D4EA
    bsr clear_countdown_marks
    nop
.L_0602D4EA:
    mov.b @r14, r3
    add #0x1, r3
    mov.b r3, @r14
    mov.b @r15, r14
    extu.b r14, r14
    mov r14, r0
    cmp/eq #0x9, r0
    bf .L_0602D510
    mov #0x10, r2
    mov.l .L_pool_0602D588, r3
    mov #0xB, r7
    mov.l .L_clear_box_0602D58C, r1
    mov #0x4A, r6
    mov.l r2, @-r15
    mov #0x4, r5
    mov.l r3, @-r15
    jsr @r1
    mov #0x47, r4
    add #0x8, r15
.L_0602D510:
    mov.l .L_draw_countdown_number_0602D590, r3
    mov #0x4, r6
    mov #0x47, r5
    mov r14, r4
    add #0x4, r15
    lds.l @r15+, pr
    jmp @r3
    mov.l @r15+, r14
