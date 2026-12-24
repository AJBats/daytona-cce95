/* interrupt_87: CCE's 060092C2-060092C7
 * The small routine for interrupt 87h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_87
interrupt_87:
    mov #-0x79, r0
    bra .L_06009598
    shll2 r0
