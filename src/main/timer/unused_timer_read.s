/* unused_timer_read: CCE's 06007324-0600735B
 * r0 = the timer, with its overflow as bit 16. */
    .global unused_timer_read
unused_timer_read:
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
