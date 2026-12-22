/* screen_on: CCE's 0602D03A-0602D045
 * Turns the picture on. */
    .global screen_on
screen_on:
    mov.l .L_pool_0602D0C8, r4
    mov.l .L_pool_0602D0CC, r3
    mov.w @r4, r2
    or r3, r2
    rts
    mov.w r2, @r4
