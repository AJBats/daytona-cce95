/* install_cce_exceptions: CCE's 0600735C-0600737B
 * Puts CCE's own three exception routines in the vector table. Our crash screen then replaces them. */
    .global install_cce_exceptions
install_cce_exceptions:
    stc vbr, r0
    mov.l .L_cce_illegal_command_06007370, r1
    mov.l r1, @(16, r0)
    mov.l .L_cce_illegal_slot_06007374, r1
    mov.l r1, @(20, r0)
    mov.l .L_cce_address_error_06007378, r1
    mov.l r1, @(36, r0)
    rts
    nop
    .2byte 0x0000
    .balign 4
.L_cce_illegal_command_06007370:
    .4byte cce_illegal_command
.L_cce_illegal_slot_06007374:
    .4byte cce_illegal_slot
.L_cce_address_error_06007378:
    .4byte cce_address_error
