/* pause_menu_clear: CCE's 0602E372-0602E3F3
 * Takes the pause menu off the screen. */
    .global pause_menu_clear
pause_menu_clear:
    mov.l r14, @-r15
    sts.l macl, @-r15
    mov.l .L_TWO_PLAYER_0602E3E0, r2
    mov.b @r2, r3
    tst r3, r3
    bf .L_0602E382
    bra .L_0602E39E
    mov #0xC, r14
.L_0602E382:
    extu.b r4, r14
    mov.l .L_CAMERA_CAR_0602E3E4, r1
    mov #CAR_MODE, r2
    mov.l @r1, r0
    mov #0xE, r3
    mov.l @(r0, r2), r0
    muls.w r3, r14
    cmp/eq #0x2, r0
    sts macl, r14
    bf/s .L_0602E39E
    add #0x5, r14
    mov.w .L_wpool_0602E3B8, r0
    mov.l .L_pool_0602E3E8, r3
    mov.w r0, @r3
.L_0602E39E:
    mov #0x8, r6
    mov.l .L_pool_0602E3EC, r3
    mov #0xE, r5
    lds.l @r15+, macl
    exts.w r14, r4
    mov.l .L_clear_tiles_0602E3F0, r2
    shll2 r4
    shll2 r4
    shll2 r4
    shll r4
    add r3, r4
    jmp @r2
    mov.l @r15+, r14
.L_wpool_0602E3B8:
    .2byte 0x0706
.L_wpool_0602E3BA:
    .2byte 0xFFFF
    .balign 4
.L_pool_0602E3BC:
    .4byte HUD_SCREEN + 16*2
.L_pool_0602E3C0:
    .4byte SIGN_PAUSE_YES
.L_pool_0602E3C4:
    .4byte SIGN_PAUSE_NO
.L_pool_0602E3C8:
    .4byte SIGN_PAUSE_RESTART
.L_put_tiles_0602E3CC:
    .4byte put_tiles
.L_pool_0602E3D0:
    .4byte PAUSE_LINE
.L_pool_0602E3D4:
    .4byte SIGN_PAUSE_YES_LIT
.L_pool_0602E3D8:
    .4byte SIGN_PAUSE_NO_LIT
.L_pool_0602E3DC:
    .4byte SIGN_PAUSE_RESTART_LIT
.L_TWO_PLAYER_0602E3E0:
    .4byte TWO_PLAYER
.L_CAMERA_CAR_0602E3E4:
    .4byte CAMERA_CAR
.L_pool_0602E3E8:
    .4byte VDP2_PRINB
.L_pool_0602E3EC:
    .4byte HUD_SCREEN + 14*2
.L_clear_tiles_0602E3F0:
    .4byte clear_tiles
