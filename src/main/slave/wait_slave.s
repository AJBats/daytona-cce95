/* wait_slave: CCE's 0600751C-0600753B
 * Waits until the slave CPU has finished its routine. */
    .global wait_slave
wait_slave:
    mov.l .L_pool_06007534, r1
    mov #0x0, r2
.L_06007520:
    mov.l @(0, r1), r0
    tst r0, r0
    bf .L_0600752A
    rts
    nop
.L_0600752A:
    mov #0x14, r0
.L_0600752C:
    dt r0
    bf .L_0600752C
    bra .L_06007520
    add #0x1, r2
    .balign 4
.L_pool_06007534:
    .4byte SLAVE_ROUTINE_THROUGH
.L_pool_06007538:
    .4byte 0x21000000
