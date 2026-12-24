/* link_error_interrupt: CCE's 060083FE-0600841D
 * On the slave CPU: clears the serial port's errors. */
    .global link_error_interrupt
link_error_interrupt:
    mov.l r4, @-r15
    mov.l r1, @-r15
    mov.l r0, @-r15
    mov.w .L_wpool_060084D4, r4
    add #-0x4, r15
    mov.b @(4, r4), r0
    extu.b r0, r0
    mov.l r0, @r15
    mov.w .L_wpool_060084D6, r0
    mov.b r0, @(4, r4)
    add #0x4, r15
    mov.l @r15+, r0
    mov.l @r15+, r1
    mov.l @r15+, r4
    rte
    nop
