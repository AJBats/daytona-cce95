/* draw_choices: CCE's 0602A76A-0602A817
 * Draws yes and no, yes lit if r4 is 1, else no. */
    .global draw_choices
draw_choices:
    exts.b r4, r0
    mov.l r14, @-r15
    cmp/eq #0x1, r0
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_0602A804, r11
    mov.l .L_put_box_256_0602A80C, r12
    mov.l .L_pool_0602A800, r13
    mov.l .L_pool_0602A810, r10
    bf/s .L_0602A7AA
    mov #0x3, r14
    mov #0x7, r3
    mov.w .L_wpool_0602A7EC, r2
    mov #0x28, r7
    mov.l r2, @-r15
    mov #0x23, r6
    mov.l r13, @-r15
    mov r11, r5
    mov.l r14, @-r15
    mov.l r3, @-r15
    jsr @r12
    mov r10, r4
    mov #0x0, r2
    mov #0xA, r3
    mov.l r2, @-r15
    mov.l r13, @-r15
    mov.l r14, @-r15
    bra .L_0602A7CC
    mov.l r3, @-r15
.L_0602A7AA:
    mov #0x0, r3
    mov.l r3, @-r15
    mov #0x7, r2
    mov.l r13, @-r15
    mov #0x28, r7
    mov.l r14, @-r15
    mov #0x23, r6
    mov.l r2, @-r15
    mov r11, r5
    jsr @r12
    mov r10, r4
    mov.w .L_wpool_0602A7EC, r3
    mov #0xA, r2
    mov.l r3, @-r15
    mov.l r13, @-r15
    mov.l r14, @-r15
    mov.l r2, @-r15
.L_0602A7CC:
    mov.l .L_pool_0602A814, r4
    mov #0x28, r7
    mov #0x2F, r6
    jsr @r12
    mov r11, r5
    add #0x20, r15
    lds.l @r15+, pr
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_0602A7E6:
    .2byte 0x4000
.L_wpool_0602A7E8:
    .2byte 0x0400
.L_wpool_0602A7EA:
    .2byte 0x0200
.L_wpool_0602A7EC:
    .2byte 0x0300
    .2byte 0xFFFF
    .balign 4
.L_is_question_0602A7F0:
    .4byte is_question
.L_answer_yes_0602A7F4:
    .4byte answer_yes
.L_pool_0602A7F8:
    .4byte 0x00008000
.L_colour_cycle_speed_0602A7FC:
    .4byte colour_cycle_speed
.L_pool_0602A800:
    .4byte CHARS_MESSAGE
.L_pool_0602A804:
    .4byte MAP_NBG0
.L_clear_box_256_0602A808:
    .4byte clear_box_256
.L_put_box_256_0602A80C:
    .4byte put_box_256
.L_pool_0602A810:
    .4byte MES_BG_YES_MAP
.L_pool_0602A814:
    .4byte MES_BG_NO_MAP
