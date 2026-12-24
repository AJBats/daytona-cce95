/* interrupt_89: CCE's 060092CE-060092D3
 * The small routine for interrupt 89h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_89
interrupt_89:
    mov #-0x77, r0
    bra .L_06009598
    shll2 r0
