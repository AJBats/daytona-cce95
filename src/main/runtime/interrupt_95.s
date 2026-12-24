/* interrupt_95: CCE's 06009316-0600931B
 * The small routine for interrupt 95h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_95
interrupt_95:
    mov #-0x6B, r0
    bra .L_06009598
    shll2 r0
