/* draw_record_time: CCE's 0602E5C0-0602E5D7
 * Shows the time to beat under the race's time. The name is a guess. */
    .global draw_record_time
draw_record_time:
    mov.l r14, @-r15
    extu.b r5, r5
    tst r5, r5
    bt .L_0602E5CE
    mov.l .L_pool_0602E5FC, r14
    bra .L_0602E5D0
    nop
.L_0602E5CE:
    mov.l .L_pool_0602E600, r14
.L_0602E5D0:
    mov.l .L_pool_0602E608, r6
    mov r14, r5
    bra draw_medium_time
    mov.l @r15+, r14
