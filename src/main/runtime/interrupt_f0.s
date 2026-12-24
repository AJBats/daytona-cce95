/* interrupt_f0: CCE's 06009538-0600953D
 * The small routine for interrupt F0h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_f0
interrupt_f0:
    mov #-0x10, r0
    bra .L_06009598
    shll2 r0
