/* interrupt_53: CCE's 0600918A-0600918F
 * The small routine for interrupt 53h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_53
interrupt_53:
    mov #0x53, r0
    bra .L_06009598
    shll2 r0
