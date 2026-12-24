/* swap_stack: CCE's 0600C860-0600C867
 * Makes r4 the stack; r0 = the old one. */
    .global swap_stack
swap_stack:
    mov r15, r0
    rts
    mov r4, r15
    .2byte 0x0000
