/* interrupt_6c: CCE's 06009220-06009225
 * The small routine for interrupt 6Ch: r0 = its number, then on in interrupt_ff. */
    .global interrupt_6c
interrupt_6c:
    mov #0x6C, r0
    bra .L_06009598
    shll2 r0
