/* interrupt_be: CCE's 0600940C-06009411
 * The small routine for interrupt BEh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_be
interrupt_be:
    mov #-0x42, r0
    bra .L_06009598
    shll2 r0
