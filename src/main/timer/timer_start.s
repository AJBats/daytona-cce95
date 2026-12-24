/* timer_start: CCE's 0600730A-06007321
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
/* timer_read: CCE's 06007322-0600735B
 * r0 = the timer that timer_start started, with its overflow as bit 16. Its first instruction is
 * also timer_start's last. */
    .global timer_read
timer_read:
    mov #0x0, r0
    /* timer_read from its second instruction on. */
    .global timer_read_rest
timer_read_rest:
    mov #0x0, r1
    mov.l .L_pool_06007354, r2
    mov.b @r2+, r0
    mov.b @r2, r1
    shll8 r0
    mov.l .L_pool_06007358, r2
    and r2, r1
    or r1, r0
    mov.l .L_pool_06007350, r1
    mov.b @r1, r2
    mov #0x2, r1
    and r1, r2
    tst r2, r2
    bt .L_06007346
    mov #0x1, r1
    shll16 r1
    or r1, r0
.L_06007346:
    rts
    nop
    .2byte 0x0000
    .balign 4
.L_pool_0600734C:
    .4byte 0xFFFFFE16
.L_pool_06007350:
    .4byte 0xFFFFFE11
.L_pool_06007354:
    .4byte 0xFFFFFE12
.L_pool_06007358:
    .4byte 0x000000FF
