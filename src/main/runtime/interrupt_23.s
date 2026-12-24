/* interrupt_23: CCE's 0600906A-0600906F
 * The small routine for interrupt 23h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_23
interrupt_23:
    mov #0x23, r0
    bra .L_06009598
    shll2 r0
