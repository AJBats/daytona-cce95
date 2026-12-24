/* set_stack: CCE's 060072DC-060072E3
 * Puts the stack at 06002000. */
    .global set_stack
set_stack:
    mov.l .L_pool_060072F8, r0
    mov r0, r15
    rts
    nop
