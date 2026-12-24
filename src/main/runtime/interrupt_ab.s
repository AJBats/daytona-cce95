/* interrupt_ab: CCE's 0600939A-0600939F
 * The small routine for interrupt ABh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_ab
interrupt_ab:
    mov #-0x55, r0
    bra .L_06009598
    shll2 r0
