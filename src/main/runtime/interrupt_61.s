/* interrupt_61: CCE's 060091DE-060091E3
 * The small routine for interrupt 61h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_61
interrupt_61:
    mov #0x61, r0
    bra .L_06009598
    shll2 r0
