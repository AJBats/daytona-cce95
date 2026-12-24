/* interrupt_a3: CCE's 0600936A-0600936F
 * The small routine for interrupt A3h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_a3
interrupt_a3:
    mov #-0x5D, r0
    bra .L_06009598
    shll2 r0
