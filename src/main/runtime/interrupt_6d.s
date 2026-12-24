/* interrupt_6d: CCE's 06009226-0600922B
 * The small routine for interrupt 6Dh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_6d
interrupt_6d:
    mov #0x6D, r0
    bra .L_06009598
    shll2 r0
