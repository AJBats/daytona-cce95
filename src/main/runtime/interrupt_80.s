/* interrupt_80: CCE's 06009298-0600929D
 * The small routine for interrupt 80h: r0 = its number, then on in interrupt_ff. */
    .global interrupt_80
interrupt_80:
    mov #-0x80, r0
    bra .L_06009598
    shll2 r0
