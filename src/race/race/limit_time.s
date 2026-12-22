/* limit_time: CCE's 0602CC74-0602CC83
 * r0 = r4, at most 99 minutes 59.99 seconds. */
    .global limit_time
limit_time:
    mov.l .L_pool_0602CC80, r5
    cmp/hi r5, r4
    bf .L_0602CC7C
    mov r5, r4
.L_0602CC7C:
    rts
    mov r4, r0
    .balign 4
.L_pool_0602CC80:
    .4byte 0x000927BF
