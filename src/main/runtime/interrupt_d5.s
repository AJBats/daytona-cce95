/* interrupt_d5: CCE's 06009496-0600949B
 * The small routine for interrupt D5h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_d5
interrupt_d5:
    mov #-0x2B, r0
    bra .L_06009598
    shll2 r0
