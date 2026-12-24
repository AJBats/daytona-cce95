/* timer_start: CCE's 0600730A-06007323
 * Starts the CPU's free-running timer from 0. The race measures time with it. */
    .global timer_start
timer_start:
    mov.l .L_pool_0600734C, r1
    mov #0x2, r0
    mov.b r0, @r1
    mov.l .L_pool_06007350, r1
    mov #0x0, r0
    mov.b r0, @r1
    mov.l .L_pool_06007354, r1
    mov #0x0, r0
    mov.b r0, @r1
    add #0x1, r1
    mov.b r0, @r1
    rts
    mov #0x0, r0
