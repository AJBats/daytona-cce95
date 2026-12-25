/* unused_run_on_slave: CCE's 0603F4B0-0603F4BD
 * Has the slave CPU run r4. Nothing calls it. */
    .global unused_run_on_slave
unused_run_on_slave:
    sts.l pr, @-r15
    mov.l .L_pool_0603F71C, r0
    jsr @r0
    nop
    lds.l @r15+, pr
    rts
    mov r2, r0
