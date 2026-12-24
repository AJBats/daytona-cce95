/* run_on_slave: CCE's 06007500-0600751B
 * Gives the slave CPU the routine r4, once it is done with the last one. */
    .global run_on_slave
run_on_slave:
    mov.l .L_pool_06007534, r1
    mov #0x0, r2
.L_06007504:
    mov.l @(0, r1), r0
    tst r0, r0
    bf .L_06007512
    mov.l r4, @(0, r1)
    mov.l .L_pool_06007538, r1
    rts
    mov.w r0, @r1
.L_06007512:
    mov #0x14, r0
.L_06007514:
    dt r0
    bf .L_06007514
    bra .L_06007504
    add #0x1, r2
