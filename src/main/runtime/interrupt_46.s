/* interrupt_46: CCE's 0600913C-06009141
 * The small routine for interrupt 46h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_46
interrupt_46:
    mov #0x46, r0
    bra .L_06009598
    shll2 r0
