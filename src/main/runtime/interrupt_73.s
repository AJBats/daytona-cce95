/* interrupt_73: CCE's 0600924A-0600924F
 * The small routine for interrupt 73h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_73
interrupt_73:
    mov #0x73, r0
    bra .L_06009598
    shll2 r0
