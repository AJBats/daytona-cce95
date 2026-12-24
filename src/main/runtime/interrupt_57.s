/* interrupt_57: CCE's 060091A2-060091A7
 * The small routine for interrupt 57h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_57
interrupt_57:
    mov #0x57, r0
    bra .L_06009598
    shll2 r0
