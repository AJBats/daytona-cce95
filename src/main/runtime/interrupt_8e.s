/* interrupt_8e: CCE's 060092EC-060092F1
 * The small routine for interrupt 8Eh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_8e
interrupt_8e:
    mov #-0x72, r0
    bra .L_06009598
    shll2 r0
