/* interrupt_eb: CCE's 0600951A-0600951F
 * The small routine for interrupt EBh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_eb
interrupt_eb:
    mov #-0x15, r0
    bra .L_06009598
    shll2 r0
