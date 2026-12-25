/* draw_best_lap: CCE's 0602E5D8-0602E60F
 * Shows the best lap's time. */
    .global draw_best_lap
draw_best_lap:
    mov.l r14, @-r15
    extu.b r5, r5
    tst r5, r5
    bt .L_0602E5E6
    mov.l .L_pool_0602E5FC, r14
    bra .L_0602E5E8
    nop
.L_0602E5E6:
    mov.l .L_pool_0602E600, r14
.L_0602E5E8:
    mov.l .L_pool_0602E60C, r6
    mov r14, r5
    bra draw_medium_time
    mov.l @r15+, r14
    .balign 4
.L_pool_0602E5F0:
    .4byte main_divide_long
.L_pool_0602E5F4:
    .4byte SIGN_BIG_DIGITS
.L_put_tiles_0602E5F8:
    .4byte put_tiles
.L_pool_0602E5FC:
    .4byte SIGN_MEDIUM_DIGITS_RED
.L_pool_0602E600:
    .4byte SIGN_MEDIUM_DIGITS_YELLOW
.L_pool_0602E604:
    .4byte HUD_SCREEN + 2*0x80 + 33*2
.L_pool_0602E608:
    .4byte HUD_SCREEN + 6*0x80 + 33*2
.L_pool_0602E60C:
    .4byte HUD_SCREEN + 10*0x80 + 33*2
