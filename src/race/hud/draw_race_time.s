/* draw_race_time: CCE's 0602E5A8-0602E5BF
 * Shows the race's time at the top left. */
    .global draw_race_time
draw_race_time:
    mov.l r14, @-r15
    extu.b r5, r5
    tst r5, r5
    bt .L_0602E5B6
    mov.l .L_pool_0602E5FC, r14
    bra .L_0602E5B8
    nop
.L_0602E5B6:
    mov.l .L_pool_0602E600, r14
.L_0602E5B8:
    mov.l .L_pool_0602E604, r6
    mov r14, r5
    bra draw_medium_time
    mov.l @r15+, r14
