/* draw_gas_sign_two_player: CCE's 0602EDDA-0602EE63
 * draw_gas_sign on one of two views. */
    .global draw_gas_sign_two_player
draw_gas_sign_two_player:
    mov r4, r0
    mov.l .L_pool_0602EE60, r3
    mov #0x3, r7
    mov.l .L_put_tiles_0602EE5C, r2
    mov #0x12, r6
    sts.l macl, @-r15
    add #-0x8, r15
    mov.b r0, @(4, r15)
    mov.b r5, @r15
    mov.b @(4, r15), r0
    mov #0xE, r5
    mov.b @r15, r4
    extu.b r0, r0
    mul.l r5, r0
    extu.b r4, r4
    mov.l .L_pool_0602EE58, r0
    sts macl, r5
    add #0x8, r5
    shll2 r5
    shll2 r5
    shll2 r5
    shll r5
    add r3, r5
    shll2 r4
    mov.l @(r0, r4), r4
    add #0x8, r15
    jmp @r2
    lds.l @r15+, macl
.L_wpool_0602EE12:
    .2byte 0x0100
.L_wpool_0602EE14:
    .2byte 0x1000
.L_wpool_0602EE16:
    .2byte 0x0706
    .balign 4
.L_pool_0602EE18:
    .4byte COLOR_OFFSET_A
.L_pool_0602EE1C:
    .4byte SHARED_LINK_PLAYER
.L_pool_0602EE20:
    .4byte 0x0000FF00
.L_pool_0602EE24:
    .4byte VDP2_COAR
.L_pool_0602EE28:
    .4byte VDP2_COAG
.L_pool_0602EE2C:
    .4byte VDP2_COAB
.L_pool_0602EE30:
    .4byte BOARD_SCREEN + 14*0x80
.L_pool_0602EE34:
    .4byte DAT_0604F684
.L_put_tiles_added_0602EE38:
    .4byte put_tiles_added
.L_pool_0602EE3C:
    .4byte BOARD_SCREEN + 14*0x80 + 5*2
.L_pool_0602EE40:
    .4byte DAT_0604F6A2
.L_pool_0602EE44:
    .4byte VDP2_PRINB
.L_pool_0602EE48:
    .4byte BOARD_SCREEN + 12*0x80
.L_pool_0602EE4C:
    .4byte BOARD_SCREEN + 12*0x80 + 5*2
.L_pool_0602EE50:
    .4byte HUD_HIDDEN
.L_pool_0602EE54:
    .4byte HUD_SCREEN + 11*0x80 + 13*2
.L_pool_0602EE58:
    .4byte DAT_0604D16C
.L_put_tiles_0602EE5C:
    .4byte put_tiles
.L_pool_0602EE60:
    .4byte HUD_SCREEN + 13*2
