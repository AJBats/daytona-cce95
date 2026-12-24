/* interrupt_4e: CCE's 0600916C-06009171
 * The small routine for interrupt 4Eh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_4e
interrupt_4e:
    mov #0x4E, r0
    bra .L_06009598
    shll2 r0
