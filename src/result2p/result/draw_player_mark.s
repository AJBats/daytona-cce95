/* draw_player_mark: CCE's 06028D12-06028DD7
 * Draws player r4's number and the word beside it, lit once the player has pressed (r5 = 1). */
    .global draw_player_mark
draw_player_mark:
    mov r5, r1
    sts.l pr, @-r15
    tst r1, r1
    sts.l macl, @-r15
    add #-0xC, r15
    mov.l r4, @r15
    mov.l r5, @(4, r15)
    bt .L_06028D2A
    mov.w .L_wpool_06028DAE, r3
    mov.l r3, @-r15
    bra .L_06028D2E
    nop
.L_06028D2A:
    mov.w .L_wpool_06028DB0, r2
    mov.l r2, @-r15
.L_06028D2E:
    mov #0x3, r3
    mov.l .L_pool_06028DC8, r1
    mov #0x4, r2
    mov.l r1, @-r15
    mov #0x4, r7
    mov.l r3, @-r15
    mov #0x0, r6
    mov.l r2, @-r15
    mov #0xE, r3
    mov.l r3, @-r15
    mov #0x2D, r2
    mov.l @(20, r15), r0
    mul.l r2, r0
    mov.l .L_pool_06028DB8, r3
    sts macl, r2
    mov.l r2, @(28, r15)
    add #0xF, r2
    mov.l r2, @-r15
    mov.l r3, @-r15
    mov.l @(28, r15), r0
    tst r0, r0
    bf/s .L_06028D62
    mov r6, r5
    mov.l .L_player_1_map_06028DCC, r4
    bra .L_06028D64
    nop
.L_06028D62:
    mov.l .L_player_2_map_06028DD0, r4
.L_06028D64:
    mov.l .L_put_box_06028DC0, r2
    jsr @r2
    nop
    add #0x1C, r15
    mov.l @(4, r15), r0
    tst r0, r0
    bt .L_06028D7A
    mov.w .L_wpool_06028DAE, r3
    mov.l r3, @-r15
    bra .L_06028D7E
    nop
.L_06028D7A:
    mov.w .L_wpool_06028DB0, r2
    mov.l r2, @-r15
.L_06028D7E:
    mov #0x3, r3
    mov.l .L_DAT_060327A6_06028DD4, r4
    mov #0xC, r2
    mov.l .L_pool_06028DC8, r1
    mov #0xC, r7
    mov.l r1, @-r15
    mov #0x0, r6
    mov.l r3, @-r15
    mov #0xE, r3
    mov.l r2, @-r15
    mov.l r3, @-r15
    mov.l @(28, r15), r2
    add #0x13, r2
    mov.l r2, @-r15
    mov.l .L_pool_06028DB8, r2
    mov.l .L_put_box_06028DC0, r3
    mov.l r2, @-r15
    jsr @r3
    mov r6, r5
    add #0x28, r15
    lds.l @r15+, macl
    lds.l @r15+, pr
    rts
    nop
.L_wpool_06028DAE:
    .2byte 0x01A0
.L_wpool_06028DB0:
    .2byte 0x0130
    .2byte 0xFFFF
    .balign 4
.L_pool_06028DB4:
    .4byte 0x000151E0
.L_pool_06028DB8:
    .4byte 0x25E24000
.L_DAT_06032B5E_06028DBC:
    .4byte DAT_06032B5E
.L_put_box_06028DC0:
    .4byte put_box
.L_DAT_06032B9A_06028DC4:
    .4byte DAT_06032B9A
.L_pool_06028DC8:
    .4byte 0x00013640
.L_player_1_map_06028DCC:
    .4byte player_1_map
.L_player_2_map_06028DD0:
    .4byte player_2_map
.L_DAT_060327A6_06028DD4:
    .4byte DAT_060327A6
