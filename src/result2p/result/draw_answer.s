/* draw_answer: CCE's 06028BFA-06028D11
 * Draws player r4's two choices, the one in r5 lit; 2 is added to r5 once it is fixed. */
    .global draw_answer
draw_answer:
    mov #0x2, r2
    mov.l r14, @-r15
    mov r5, r14
    mov.l r13, @-r15
    extu.b r14, r3
    mov.l r12, @-r15
    cmp/ge r2, r3
    mov.l r11, @-r15
    sts.l pr, @-r15
    sts.l macl, @-r15
    add #-0x4, r15
    mov.l r4, @r15
    bf/s .L_06028C20
    mov #0xA, r11
    mov.w .L_wpool_06028C3A, r12
    mov r12, r13
    add #0x10, r13
    bra .L_06028C24
    sub r2, r14
.L_06028C20:
    mov.w .L_wpool_06028C3C, r13
    mov.w .L_wpool_06028C38, r12
.L_06028C24:
    extu.b r14, r0
    tst r0, r0
    bt .L_06028C98
    extu.w r13, r3
    mov.l r3, @-r15
    bra .L_06028C9C
    nop
.L_wpool_06028C32:
    .2byte 0x0170
.L_wpool_06028C34:
    .2byte 0x0150
.L_wpool_06028C36:
    .2byte 0x0180
.L_wpool_06028C38:
    .2byte 0x0160
.L_wpool_06028C3A:
    .2byte 0x01B0
.L_wpool_06028C3C:
    .2byte 0x0100
    .2byte 0xFFFF
    .balign 4
.L_DAT_06032926_06028C40:
    .4byte DAT_06032926
.L_pool_06028C44:
    .4byte 0x00015780
.L_DAT_06032BD6_06028C48:
    .4byte DAT_06032BD6
.L_pool_06028C4C:
    .4byte 0x000141E0
.L_DAT_06032A5E_06028C50:
    .4byte DAT_06032A5E
.L_pool_06028C54:
    .4byte 0x00017100
.L_DAT_06033178_06028C58:
    .4byte DAT_06033178
.L_copy_to_vram_06028C5C:
    .4byte copy_to_vram
.L_DAT_0608EFB8_06028C60:
    .4byte DAT_0608EFB8
.L_DAT_0608DF98_06028C64:
    .4byte DAT_0608DF98
.L_DAT_0608F57C_06028C68:
    .4byte DAT_0608F57C
.L_pool_06028C6C:
    .4byte 0x000151E0
.L_DAT_0608EFBC_06028C70:
    .4byte DAT_0608EFBC
.L_DAT_0608DF94_06028C74:
    .4byte DAT_0608DF94
.L_DAT_0608C5F4_06028C78:
    .4byte DAT_0608C5F4
.L_DAT_06093E00_06028C7C:
    .4byte DAT_06093E00
.L_DAT_0608F580_06028C80:
    .4byte DAT_0608F580
.L_load_colours_06028C84:
    .4byte load_colours
.L_DAT_0608EF98_06028C88:
    .4byte DAT_0608EF98
.L_DAT_0608DF74_06028C8C:
    .4byte DAT_0608DF74
.L_DAT_0608F55C_06028C90:
    .4byte DAT_0608F55C
.L_DAT_06093DE0_06028C94:
    .4byte DAT_06093DE0
.L_06028C98:
    extu.w r12, r2
    mov.l r2, @-r15
.L_06028C9C:
    mov.l .L_pool_06028DB4, r1
    mov #0x3, r3
    mov.l .L_DAT_06032B5E_06028DBC, r4
    mov #0x16, r2
    mov.l r1, @-r15
    mov r11, r7
    mov.l r3, @-r15
    mov #0x0, r6
    mov.l r11, @-r15
    mov #0x2F, r3
    mov.l r2, @-r15
    mov.l @(20, r15), r0
    mov.l .L_pool_06028DB8, r2
    mul.l r3, r0
    sts macl, r3
    add #0x10, r3
    mov.l r3, @-r15
    mov.l r2, @-r15
    mov.l .L_put_box_06028DC0, r3
    jsr @r3
    mov r6, r5
    extu.b r14, r14
    tst r14, r14
    bf/s .L_06028CD4
    add #0x1C, r15
    extu.w r13, r13
    bra .L_06028CD8
    mov.l r13, @-r15
.L_06028CD4:
    extu.w r12, r12
    mov.l r12, @-r15
.L_06028CD8:
    mov.l .L_pool_06028DB4, r2
    mov #0x3, r3
    mov.l .L_DAT_06032B9A_06028DC4, r4
    mov #0x1A, r1
    mov.l r2, @-r15
    mov r11, r7
    mov.l r3, @-r15
    mov #0x0, r6
    mov.l .L_pool_06028DB8, r2
    mov #0x2F, r3
    mov.l r11, @-r15
    mov.l r1, @-r15
    mov.l @(20, r15), r0
    mul.l r3, r0
    sts macl, r3
    add #0x10, r3
    mov.l r3, @-r15
    mov.l r2, @-r15
    mov.l .L_put_box_06028DC0, r3
    jsr @r3
    mov r6, r5
    add #0x20, r15
    lds.l @r15+, macl
    lds.l @r15+, pr
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
