/* interrupt_ef: CCE's 06009532-06009537
 * The small routine for interrupt EFh: r0 = its number, then on in interrupt_ff. */
    .global interrupt_ef
interrupt_ef:
    mov #-0x11, r0
    bra .L_06009598
    shll2 r0
