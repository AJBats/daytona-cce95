/* interrupt_81: CCE's 0600929E-060092A3
 * The small routine for interrupt 81h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_81
interrupt_81:
    mov #-0x7F, r0
    bra .L_06009598
    shll2 r0
