/* link_sent_interrupt: CCE's 0600841E-06008441
 * On the slave CPU: ends a sending. */
    .global link_sent_interrupt
link_sent_interrupt:
    mov.l r3, @-r15
    mov.l r2, @-r15
    mov #-0x78, r3
    mov.l r1, @-r15
    mov.l r0, @-r15
    mov.l @r3, r1
    tst r1, r1
    bf .L_06008436
    mov.w .L_wpool_060084D8, r2
    mov.b @r2, r0
    and #0x7F, r0
    mov.b r0, @r2
.L_06008436:
    mov.l @r15+, r0
    mov.l @r15+, r1
    mov.l @r15+, r2
    mov.l @r15+, r3
    rte
    nop
