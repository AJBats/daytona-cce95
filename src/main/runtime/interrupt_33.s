/* interrupt_33: CCE's 060090CA-060090CF
 * The small routine for interrupt 33h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_33
interrupt_33:
    mov #0x33, r0
    bra .L_06009598
    shll2 r0
