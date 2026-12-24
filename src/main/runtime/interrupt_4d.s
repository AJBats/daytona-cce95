/* interrupt_4d: CCE's 06009166-0600916B
 * The small routine for interrupt 4Dh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_4d
interrupt_4d:
    mov #0x4D, r0
    bra .L_06009598
    shll2 r0
